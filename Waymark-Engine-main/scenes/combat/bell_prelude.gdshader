shader_type canvas_item;
render_mode unshaded, blend_premul_alpha;

// The Ringer's entrance. Nothing lights the nave but the sound itself: each
// toll sends out a shell of light that shows the place, then lets it go.
uniform vec2 play_area = vec2(1.0);
uniform sampler2D nave : source_color, filter_linear, repeat_disable;
uniform sampler2D figure : source_color, filter_linear, repeat_disable;
uniform float clock = 0.0;
// Point of the portrait held at `placed`, then portrait height in frames.
uniform vec3 shot = vec3(0.3,0.1,3.0);
uniform vec2 placed = vec2(0.0);
// Point of the nave held at the centre, then its magnification.
uniform vec3 place = vec3(0.7,0.35,1.5);
uniform float blur = 0.0;
// Downward travel of the four arms, upper hand first.
uniform vec4 pulls = vec4(0.0);
uniform float lurch = 0.0;
uniform float breath = 0.0;
// Origin of the sound in frame heights, then its age. Negative before it rings.
uniform vec3 toll = vec3(0.0,0.0,-1.0);
uniform float power = 1.0;
uniform float speed = 1.5;
uniform float ambient = 0.03;
uniform float warmth = 0.0;
uniform float dust = 1.0;
uniform float drift = 0.0;
uniform vec2 tremor = vec2(0.0);
// Seconds on the fire timeline of vignette.gdshader. Negative before it starts.
uniform float burn = -1.0;

float coal(vec2 p) {
	vec3 a = fract(p.xyx*vec3(0.1031,0.1030,0.0973));
	a += dot(a,a.yzx+33.33);
	return fract((a.x+a.y)*a.z);
}

float smoke(vec2 p) {
	vec2 i = floor(p);
	vec2 u = smoothstep(vec2(0.0),vec2(1.0),fract(p));
	return mix(mix(coal(i),coal(i+vec2(1,0)),u.x),
		mix(coal(i+vec2(0,1)),coal(i+1.0),u.x),u.y);
}

float haze(vec2 p) {
	float sum = 0.0;
	float gain = 0.53;
	for (int i = 0; i < 4; i++) {
		sum += smoke(p)*gain;
		p = mat2(vec2(1.6,1.2),vec2(-1.2,1.6))*p+7.3;
		gain *= 0.5;
	}
	return sum;
}

// Distance to a forearm. Coordinates have the portrait's width as unit.
float limb(vec2 p, vec2 a, vec2 b) {
	vec2 d = b-a;
	return length(p-a-d*clamp(dot(p-a,d)/dot(d,d),0.0,1.0));
}

vec2 body(vec2 q, float gust) {
	vec2 p = shot.xy*vec2(1.0,1.5)+(q-placed)*1.5/shot.z;
	vec4 near = 1.0-smoothstep(vec4(0.055),vec4(0.20),vec4(
		limb(p,vec2(0.276,0.083),vec2(0.42,0.32)),
		limb(p,vec2(0.576,0.190),vec2(0.70,0.41)),
		limb(p,vec2(0.835,0.375),vec2(0.72,0.63)),
		limb(p,vec2(0.900,0.610),vec2(0.73,0.85))));
	float total = max(1.0,near.x+near.y+near.z+near.w);
	float drop = dot(near,pulls)/total;
	float cloth = 1.0-clamp(near.x+near.y+near.z+near.w,0.0,1.0);
	p.y -= drop+lurch*cloth*smoothstep(1.5,0.4,p.y);
	// Folds hang from the shoulders, so they swing more towards the hems.
	float hem = cloth*smoothstep(0.35,1.35,p.y);
	float sway = smoke(vec2(p.x*5.0+drift*0.7,p.y*3.2-drift*1.1))-0.5;
	float flap = smoke(vec2(p.x*13.0-drift*2.0,p.y*7.0-drift*5.0))-0.5;
	p.x -= hem*(sway*0.028+flap*gust*0.075+gust*0.03);
	p.y -= hem*flap*gust*0.03;
	// Someone is calling under the veil.
	vec2 mouth = (p-vec2(0.075,0.735))/vec2(0.085,0.11);
	p.x -= breath*0.030*exp(-dot(mouth,mouth));
	return p/vec2(1.0,1.5);
}

vec4 cut(vec2 uv) {
	if (any(lessThan(uv,vec2(0.0))) || any(greaterThan(uv,vec2(1.0)))) return vec4(0.0);
	return textureLod(figure,uv,0.0);
}

vec3 walls(vec2 q) {
	vec2 uv = place.xy+q/(place.z*vec2(1.7778,1.0));
	vec3 sum = vec3(0.0);
	if (blur <= 0.0) return textureLod(nave,clamp(uv,vec2(0.002),vec2(0.998)),0.0).rgb;
	float spin = coal(q*913.0)*6.2832;
	for (int i = 0; i < 22; i++) {
		float a = float(i)*2.39996+spin;
		vec2 o = vec2(cos(a),sin(a))*sqrt((float(i)+0.5)/22.0)*blur;
		sum += textureLod(nave,clamp(uv+o*vec2(0.5625,1.0),vec2(0.002),vec2(0.998)),0.0).rgb;
	}
	return sum/22.0;
}

float ridge(float r, float front, float width) {
	float d = (r-front)/width;
	return exp(-d*d);
}

// Motes hanging in the nave. They are carried by the same refraction as the air.
float motes(vec2 q, float scale, float seed) {
	vec2 p = q*scale+vec2(seed+drift*0.10,seed*1.7-drift*0.16);
	vec2 cell = floor(p);
	vec2 at = vec2(coal(cell+seed),coal(cell+seed+19.7))*0.7+0.15;
	float size = mix(0.025,0.085,pow(coal(cell+8.8),3.0));
	float d = length(fract(p)-at)/size;
	return exp(-d*d*1.6)*step(0.66,coal(cell+seed*3.1))*coal(cell+4.4)*mix(1.0,0.45,size/0.085);
}

void fragment() {
	vec2 screen = (UV-0.5)/play_area;
	vec2 q = (screen+tremor)*vec2(1.7778,1.0);
	float age = max(toll.z,0.0);
	float ringing = step(0.0,toll.z)*power;
	vec2 away = q-toll.xy;
	float r = length(away);
	vec2 dir = away/max(r,0.001);
	float front = speed*age*(1.0+0.25*exp(-age*3.0));
	float fade = exp(-age*0.9);
	float width = 0.045+0.05*age;
	// One stroke, then the metal keeps humming behind it.
	float swell = ridge(r,front,width)+0.55*ridge(r,front-0.19-0.05*age,width)
		+0.32*ridge(r,front-0.38-0.10*age,width)+0.18*ridge(r,front-0.57-0.15*age,width);
	float slope = (r-front)/width*ridge(r,front,width)
		+0.55*(r-front+0.19+0.05*age)/width*ridge(r,front-0.19-0.05*age,width)
		+0.32*(r-front+0.38+0.10*age)/width*ridge(r,front-0.38-0.10*age,width);
	float bend = ringing*fade*smoothstep(0.08,0.42,r);
	vec2 air = q+dir*slope*0.030*bend-dir*swell*0.012*bend;

	float behind = max(front-r,0.0);
	float lit = ringing*smoothstep(front+0.03,front-0.09,r)*exp(-behind*0.55)*exp(-age*1.55);
	float source = ringing*exp(-r*2.6)*exp(-age*2.6);
	float gust = clamp(ringing*(swell*0.9+0.6*smoothstep(0.0,0.2,behind)*exp(-behind*1.3))*exp(-age*1.3),0.0,1.3);

	vec3 cold = vec3(0.74,0.85,0.98);
	vec3 gold = vec3(1.06,0.84,0.62);
	vec3 tint = mix(cold,gold,warmth);

	float cloud = haze(air*1.7+vec2(drift*0.05,-drift*0.03));
	float veil = haze(air*3.1-vec2(drift*0.09,drift*0.05)+cloud);

	// The stones.
	vec3 wall = walls(air);
	float grey = dot(wall,vec3(0.30,0.59,0.11));
	wall = mix(vec3(grey),wall,0.38+0.62*warmth);
	vec3 color = wall*tint*(ambient*0.9+lit*1.25+source*0.6);
	// Light held by the dust, behind the figure, so that its outline reads.
	color += tint*(cloud*cloud*1.2)*(ambient*0.85+lit*0.40+source*0.45);

	// What falls from the vaults.
	float column = smoothstep(0.40,0.92,smoke(vec2(air.x*4.3+3.0+air.y*0.25,1.7))*0.80+smoke(vec2(air.x*9.0-air.y*0.4,8.0))*0.32);
	float fallen = age*0.55+age*age*0.85;
	float grit = smoke(vec2(air.x*150.0,air.y*16.0-drift*13.0))*0.55+smoke(vec2(air.x*46.0,air.y*4.0-drift*4.6))*0.65;
	float curtain = ringing*dust*column*smoothstep(fallen,fallen-0.45,air.y+0.5)*smoothstep(0.03,0.18,age)*exp(-age*0.7);
	color += mix(vec3(0.62,0.63,0.62),vec3(0.80,0.63,0.42),warmth)*curtain*grit*grit*0.95*(0.25+cloud);

	// The Ringer, dark against it.
	vec2 uv = body(air,gust);
	vec4 man = cut(uv);
	float px = 0.0065/shot.z;
	float cover = 0.0;
	vec2 lamp = normalize(vec2(-0.55,-0.85));
	for (int i = 1; i <= 4; i++) {
		cover += cut(uv+(lamp+dir*vec2(0.5,0.5)*ringing)*px*float(i)*vec2(1.0,0.667)).a;
	}
	float rim = clamp(man.a-cover*0.25,0.0,1.0);
	float tone = dot(man.rgb,vec3(0.30,0.59,0.11));
	vec3 cloak = mix(vec3(tone),man.rgb,0.55+0.65*warmth);
	// Hold the hands out of the dark before the rest.
	float skin = smoothstep(0.30,0.62,tone);
	vec3 lighted = cloak*tint*(ambient*(0.55+1.7*skin)+lit*1.55+source*mix(1.5,0.55,skin));
	lighted += tint*rim*(0.25+2.2*tone)*(ambient*2.6+lit*0.8+source*0.4);
	lighted += tint*tone*tone*lit*0.45;
	color = mix(color,lighted,man.a);

	// Air in front of him, then the front of the sound itself.
	color += tint*veil*veil*(lit*0.20+ambient*0.22);
	float grain = 0.30+1.5*veil*haze(away*4.5/(0.6+front)+3.0);
	color += tint*swell*grain*ringing*exp(-age*1.55)*0.34;
	float specks = motes(air,15.0,1.3)*0.8+motes(air,25.0,5.1)*0.6+motes(air,6.0,9.7)*0.55;
	color += mix(tint,vec3(1.0,0.86,0.62),0.4)*specks*(ambient*2.2+lit*1.3+swell*ringing*fade*0.9);

	color *= 1.0-0.62*smoothstep(0.42,1.05,length(screen*vec2(1.25,1.05)));
	color *= 1.0-smoothstep(0.40,0.5,abs(screen.x))*step(play_area.x,0.999);
	color = color/(1.0+max(color.r,max(color.g,color.b))*0.22);
	color += (coal(UV*vec2(1913.0,1087.0)+fract(clock*7.31)*91.0)-0.5)*0.014;
	color = max(color,vec3(0.0));

	float keep = 1.0;
	if (burn >= 0.0) {
		// Same field as ignition() in vignette.gdshader: this image is what burns.
		vec2 p = screen+0.5+tremor;
		float t = burn;
		float edge_front = (t-0.135)*0.89;
		vec2 wind = vec2(p.x*11.0,p.y*5.5+t*6.8);
		float swirl = smoke(wind);
		float axis = p.x-0.5-(p.y-0.5)*0.12;
		float along = 0.5-sqrt(axis*axis+0.0009);
		vec2 flow = wind+vec2(swirl*0.72,swirl*0.5);
		float detail = smoke(flow*2.7)*0.52+smoke(flow*6.8)*0.30+smoke(flow*16.0)*0.18;
		float gap = edge_front-along+(swirl-0.5)*0.14+(detail-0.5)*0.19;
		keep = 1.0-smoothstep(-0.02,0.018,gap);
		float hot = 1.0-smoothstep(0.001,0.022+0.052*detail,abs(gap));
		float aura = exp(-12.0*abs(edge_front-along));
		float mist = smoothstep(0.1,0.9,detail)*exp(-9.0*abs(gap));
		float energy = smoothstep(0.0,0.13,t)*(1.0-smoothstep(0.76,1.04,t));
		vec3 flame = vec3(1.0,0.22,0.015)*aura*(0.25+mist)
			+vec3(1.55,0.26,0.01)*hot+vec3(0.9,0.87,0.39)*hot*hot*hot;
		// The cloth chars before the fire reaches it.
		float scorch = smoothstep(-0.16,-0.01,gap);
		color = mix(color,color*vec3(0.42,0.22,0.14),scorch*0.8)+flame*energy;
		vec2 delta = (p-vec2(0.5,0.47))*vec2(1.78,1.0);
		float burst = smoothstep(0.645,0.71,t)*(1.0-smoothstep(0.71,1.03,t));
		color += vec3(1.0,0.48,0.13)*burst*(exp(-6.0*length(delta))+exp(-110.0*abs(delta.y)-3.5*abs(delta.x)));
	}
	vec2 rim_out = abs(screen);
	float inside = 1.0-max(step(0.5,rim_out.x)*step(play_area.x,0.999),step(0.5,rim_out.y)*step(play_area.y,0.999));
	COLOR = vec4(color*keep*inside,mix(1.0,keep,inside)*COLOR.a);
	COLOR.rgb *= COLOR.a > 0.0 ? 1.0 : 0.0;
}
