shader_type canvas_item;
render_mode unshaded;

// Work in the original painting's coordinates, independent of the window crop.
const vec2 SIZE = vec2(1672.,941.);

float hash(vec2 p) {
	vec3 v = fract(p.xyx*vec3(.1031,.1030,.0973));
	v += dot(v,v.yzx+33.33);
	return fract((v.x+v.y)*v.z);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f*f*(3.-2.*f);
	return mix(mix(hash(i),hash(i+vec2(1,0)),f.x),
	           mix(hash(i+vec2(0,1)),hash(i+1.),f.x),f.y);
}

const float RIGHT_OFFSET = 7.82;

float intensity(float t) {
	return noise(vec2(t*6.,8.))+.38*noise(vec2(t*13.,41.));
}

// Keep the iron basket still. The hot core and the outer tongue rise at
// different speeds, with separate gusts at the two ends of the arch.
vec3 torch(vec3 paint, vec2 p, float t) {
	float h = -p.y;
	float flicker = intensity(t);
	float light = .12+.27*flicker;
	paint += vec3(1.,.51,.105)*light*exp(-length(p+vec2(0,10))*.044);
	if (h>4. && h<44. && abs(p.x)<16.) {
		float rise = h*.106-t*5.;
		float wind = -.06+.12*sin(2.4*t);
		float sway = sin(rise)+.47*sin(1.6*rise+2.*t);
		float x = p.x-h*(wind+.18*sway);
		float y = h/(23.+13.*flicker);
		float width = max(.0,1.-y)*6.3;
		float turbulence = noise(vec2(x*.49,rise*1.7))-.5;
		float d = abs(x)+turbulence*3.1-width;
		float mask = smoothstep(4.,10.,h)*(1.-smoothstep(11.,16.,abs(p.x)));
		// Lower the painted highlight where a tongue has receded.
		paint = mix(paint,min(paint,vec3(1.,.55,.09)+light*.25),mask);
		float fire = (1.-smoothstep(-.7,1.3,d))*(1.-smoothstep(.76,1.07,y));
		vec3 flame = mix(vec3(1.,.60,.07),vec3(1.,1.,.88),1.-smoothstep(-2.,.8,d+y));
		paint = mix(paint,flame,fire);
	}
	return paint;
}

// Advect density along the individual chimney's painted plume. Fade into
// the mountain mist before the upper roofs, without displacing any masonry.
vec3 smoke(vec3 paint, vec2 p, float t, float drift) {
	float h = -p.y;
	float u = h/104.;
	float center = h*drift*smoothstep(.04,1.05,u) + h*.092*sin(1.38*t-h*.071);
	float radius = 4.+16.*u;
	float x = p.x-center;
	if (h<=0. || h>=104. || abs(x)>2.1*radius) return paint;
	vec2 q = vec2(x,h-t*20.)*.064;
	float swirl = noise(q*.65+vec2(.12*t,0.))-.5;
	q.x += swirl*1.8;
	float cloud = .59*noise(q)+.29*noise(q*2.35+9.)+.12*noise(q*4.8);
	float taper = smoothstep(0.,6.,h)*(1.-smoothstep(.38,1.,u));
	float profile = abs(x/radius+swirl*.96);
	float density = taper*(1.-smoothstep(.22,1.55,profile+.75-1.6*cloud));
	vec3 hue = mix(vec3(.39,.412,.45),vec3(.87,.86,.84),cloud);
	// Thin out the painted backlit edges between rising billows.
	float haze = taper*(1.-smoothstep(.72,1.85,profile));
	paint -= max(paint-vec3(.32,.33,.36),vec3(0.))*haze*.55;
	return mix(paint,hue,density*.91);
}

// A falling cell owns one tapered streak. Horizontal drift matches the
// existing brushstrokes. Soft edges keep distant rain stable on small screens.
float shower(vec2 p, float t, vec2 cell_size, float speed, float width, float pixels) {
	p.x += .193*p.y + 6.*sin(.57*t+.0015*p.y);
	p.y -= t*speed;
	vec2 grid = p/cell_size;
	vec2 cell = floor(grid);
	float seed = hash(cell);
	vec2 local = (fract(grid)-vec2(.12+.76*seed,.5))*cell_size;
	float trail = abs(local.y)/(cell_size.y*(.08+.16*fract(seed*37.)));
	float soft = max(width,pixels*.8);
	float streak = 1.-smoothstep(.0,soft,abs(local.x));
	return streak*(width/soft)*(1.-smoothstep(.0,1.,trail))*smoothstep(.44,.94,fract(seed*17.));
}

float ripple(vec2 p, float t) {
	vec2 grid = p/vec2(49.,16.);
	float seed = hash(floor(grid));
	float phase = fract(t*(.67+.34*seed)+seed);
	vec2 pos = fract(grid)-.36-vec2(seed,fract(seed*53.))*.28;
	float edge = abs(length(pos)-.29*sqrt(phase));
	return (1.-smoothstep(.0,.084,edge))*(1.-phase*phase)*step(.62,seed);
}

void fragment() {
	vec2 p = UV*SIZE;
	vec3 paint = texture(TEXTURE,UV).rgb;
	float pixels = fwidth(p.x);
	float t = TIME;
	if (p.x>1250. && p.y>450. && p.y<670.) {
		paint = torch(paint,p-vec2(1350.2,568.),t);
		paint = torch(paint,p-vec2(1461.3,565.),t+RIGHT_OFFSET);
	}
	if (p.y<490. && p.y>260. && p.x>930.) {
		paint = smoke(paint,p-vec2(983.5,486.),t,.47);
		paint = smoke(paint,p-vec2(1231.,375.),t+4.5,.51);
	}
	// Painted amber streaks in the two wheel tracks. Preserve their average
	// brightness and use each torch's own clock, even on the white highlights.
	if (p.y>689. && p.x>1110. && p.x<1400.) {
		float gold = smoothstep(.44,.8,paint.r)*smoothstep(.3,.55,paint.g);
		float a = length((p-vec2(1181.,810.))/vec2(49.,68.));
		float b = length((p-vec2(1350.,797.))/vec2(39.,108.));
		float left = (1.-smoothstep(.48,1.,a))*(intensity(t)-.69);
		float right = (1.-smoothstep(.62,1.,b))*(intensity(t+RIGHT_OFFSET)-.69);
		paint *= 1.+gold*(left+right)*vec3(.22,.31,.36);
	}
	float wet = smoothstep(710.,845.,p.y)*smoothstep(930.,1100.,p.x)*(1.-smoothstep(1330.,1410.,p.x));
	if (wet>0.) {
		// The dark raised ruts between the reflective pools stay dry.
		float pool = smoothstep(.16,.38,paint.g);
		paint += wet*pool*ripple(p,t)*vec3(.34,.30,.24);
	}
	float rain = .14*shower(p,t,vec2(9.,52.),365.,.68,pixels)
	           + .21*shower(p,t,vec2(19.,94.),602.,1.,pixels)
	           + .125*shower(p,t,vec2(51.,164.),890.,1.65,pixels);
	float lit = smoothstep(.1,.55,UV.x);
	paint += mix(vec3(.69,.8,.93),vec3(1.,.83,.57),max(.0,paint.r-paint.b))*rain*mix(.24,1.,lit);
	float edge = smoothstep(.28,.78,length(UV-.5));
	paint *= (.66+.34*smoothstep(.22,.57,UV.x))*(1.-.55*edge);
	COLOR = vec4(paint,1.) * COLOR.a;
}
