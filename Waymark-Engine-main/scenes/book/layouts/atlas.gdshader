shader_type canvas_item;
render_mode unshaded;

uniform sampler2D flow_map : filter_linear, repeat_disable;
uniform float clock = 0.0;
uniform bool mill_running = false;

float hash(vec2 p) {
	vec3 v = fract(p.xyx * vec3(0.1031,0.1030,0.0973));
	v += dot(v,v.yzx + 33.33);
	return fract((v.x+v.y)*v.z);
}

float wash(vec2 p) {
	vec2 i = floor(p);
	vec2 f = smoothstep(vec2(0.),vec2(1.),fract(p));
	return mix(mix(hash(i),hash(i+vec2(1,0)),f.x),
		mix(hash(i+vec2(0,1)),hash(i+vec2(1,1)),f.x),f.y);
}

// Blend two downstream passes so eddies don't stretch at the bends.
float stream(vec2 p, vec2 flow, float t, float fall) {
	vec2 q = p - flow*(t-.5);
	q.x += q.y * .26 * fall;
	q *= mix(vec2(.115,.55),vec2(.65,.12),fall);
	return wash(q)*.72 + wash(q*1.76+23.)*.28;
}

vec3 current(vec3 col, vec2 p) {
	vec3 data = texture(flow_map,p/vec2(460.,695.)).rgb;
	if (data.b > .01) {
		vec2 flow = data.rg - .5;
		float fall = smoothstep(.29,.44,length(flow));
		float t = fract(clock*(.54+.32*fall));
		float ripple = mix(stream(p,flow*86.,t,fall),stream(p,flow*86.,fract(t+.5),fall),
			abs(t*2.-1.));
		float light = smoothstep(.59,.82,ripple);
		float shade = 1.-smoothstep(.20,.49,ripple);
		col += data.b*(light*vec3(.36,.34,.30)-shade*vec3(.15,.13,.11));
	}
	return col;
}

// Centre lines follow the two painted curls, measured upwards from each chimney lip.
vec3 smoke(vec3 col,vec2 p,bool right_stack,inout float paper) {
	float h = (right_stack ? 542. : 555.) - p.y;
	float t = clock*(right_stack ? 10.1 : 12.7) + (right_stack ? 37. : 0.);
	float x = right_stack ?
		340.-5.*smoothstep(0.,13.,h)+24.*smoothstep(13.,24.,h)+16.*smoothstep(24.,38.,h) :
		255.-2.*smoothstep(0.,7.,h)+14.*smoothstep(7.,17.,h)-10.*smoothstep(17.,31.,h)
		+23.*smoothstep(31.,48.,h)+25.*smoothstep(48.,70.,h);
	float width = 3.4+.23*h;
	float fade = smoothstep(0.,4.,h)*(1.-smoothstep(.42,1.,h/(right_stack ? 53. : 84.)));
	float u = (p.x-x)/width;
	float lift = h-t;
	float curl = wash(vec2(p.x*.081,lift*.084));
	float drift = (curl-.5)*1.24 + .24*sin(lift*.23);
	float v = u - drift*smoothstep(0.,18.,h);
	float grain = wash(vec2(v*2.,lift*.16+curl));
	float density = (1.-smoothstep(.05,1.22,abs(v)+.42*(grain-.5)))*(.23+.77*curl);
	float wisp = (1.-smoothstep(.0,.32,abs(v-.96+grain*.48)))*grain;
	// Thin the original pale pigment where a curl dissipates. Never move the underlying ink.
	float pale = smoothstep(.48,.79,col.b)*(1.-smoothstep(.72,1.63,abs(u)));
	paper *= 1.-fade*pale;
	col *= 1.-.51*pale*fade;
	return mix(col,vec3(.99,.95,.89),fade*(.79*density+.25*wisp));
}

// Local coordinates on the 1681 x 936 plate. The wheel projects to a tilted
// ellipse. The axle, diagonal brace, upright and parapet are in front of it.
float mill_visibility(vec2 p) {
	float post = abs(p.x-(62.5-.06*(p.y-64.)))-3.8;
	float brace = abs(p.y-70.5-.19*(p.x-70.))-4.;
	float prop = abs(p.x-75.)-3.1;
	float clear = min(max(post,62.-p.y),max(brace,64.-p.x));
	clear = min(clear,max(prop,71.-p.y));
	clear = min(clear,max(80.-p.x,69.-p.y));
	clear = min(clear,max(65.-p.x,110.-.60*(p.x-65.)-p.y));
	return smoothstep(0.,1.,min(clear,110.-p.y));
}

float mill_turn() {
	// Water flows left under the wheel. The near paddles descend on the left.
	return -.37*clock-.026*sin(clock*1.12);
}

vec3 mill(vec3 col, vec2 p) {
	float turn = mill_turn();
	vec2 d = p-vec2(60.5,65.8);
	vec2 q = vec2(d.x,(d.y+.212*d.x)*.748);
	float r = length(q);
	float face = smoothstep(6.6,8.4,r)*(1.-smoothstep(25.1,26.35,r));
	float angle = atan(q.y,q.x+.0001)-turn;
	float visibility = mill_visibility(p);
	float grain = wash(vec2(r*.42,cos(angle)*19.));
	// Twelve carved spokes with dark side faces and a narrow sunlit bevel.
	float across = (fract(angle*12./TAU+.5)-.5)*r*TAU/12.;
	vec3 wood = mix(vec3(.58,.33,.16),vec3(.99,.78,.47),grain*.52+.32);
	wood += .14*(1.-smoothstep(.0,.88,abs(across+.93)));
	vec3 inner = vec3(.16,.103,.08)+.12*wash(p*.38);
	vec2 rear = q+vec2(12.,3.);
	float rear_angle = atan(rear.y,rear.x+.0001)-turn;
	inner += vec3(.24,.15,.07)*smoothstep(.41,.94,cos(12.*rear_angle));
	inner = mix(inner,vec3(.09,.052,.045),1.-smoothstep(2.,3.2,abs(across-.6)));
	inner = mix(inner,wood,1.-smoothstep(1.05,2.1,abs(across)));
	vec3 result = mix(col,inner,face);
	// Rotate the pegs, retaining the painted outer contour and stationary illumination.
	float rim = smoothstep(26.,28.,r)*(1.-smoothstep(30.,31.5,r));
	float peg = length(vec2(across,r-28.75));
	result = mix(result,mix(col,wood,.52)-.32*(1.-smoothstep(.45,1.42,peg)),rim);
	// Unroll the side along the projected axle, so boards keep their depth
	// and naturally disappear behind the front rim at the top and bottom.
	float y = d.y-.13*d.x;
	float u = clamp(y/44.45,-1.,1.);
	float edge = -31.6*sqrt(max(0.,1.-u*u))-.173*y;
	float depth = edge-d.x;
	float side = smoothstep(.7,1.9,depth)*(1.-smoothstep(10.,11.7,depth))
		*(1.-smoothstep(41.,43.1,abs(y)));
	float step_angle = PI-asin(u)-turn;
	float blade = (fract(step_angle*20./TAU+.5)-.5)*TAU/20.*44.45;
	vec3 paddle = vec3(.24,.135,.086)+.12*wash(vec2(depth*.36,blade*.25));
	paddle += vec3(.19,.095,.04)*(1.-smoothstep(1.,4.,abs(blade+2.)));
	paddle *= .52+.48*smoothstep(0.,3.5,blade);
	paddle = mix(paddle,vec3(.94,.73,.44)-.014*depth,1.-smoothstep(.8,1.84,abs(blade)));
	result = mix(result,paddle,side);
	return mix(col,result,visibility);
}

// Each board sends a broken crest through the narrow outlet between the stones.
vec3 tailrace(vec3 col, vec2 p) {
	float wet = smoothstep(.015,.092,col.b-col.r);
	float phase = fract(-mill_turn()*20./TAU-.07);
	float x = p.x-20.+phase*7.;
	float y = p.y-24.-phase*10.+.036*x*x;
	float pulse = sin(PI*phase)*(1.-smoothstep(4.,12.,abs(x)));
	float foam = 1.-smoothstep(.2,1.8,abs(y+wash(p*.49)*1.8));
	float droplets = smoothstep(.58,.85,wash(vec2(x,y)*.76))*(1.-smoothstep(1.,5.,abs(y+3.)));
	return mix(col,vec3(1.,.98,.93),wet*pulse*(.84*foam+.65*droplets));
}

void fragment() {
	vec2 p = UV*vec2(1681.,936.);
	vec3 col = texture(TEXTURE,UV).rgb;
	float paper = smoothstep(.72,.92,dot(col,vec3(.299,.587,.114)));
	if (clock>0.) {
		vec2 river = p-vec2(1180.,230.);
		if (river.x>0. && river.x<460. && river.y>0. && river.y<695.) {
			col = current(col,river);
			if (mill_running && p.x>1503. && p.x<1585. && p.y>509. && p.y<600.) {
				col = mill(col,p-vec2(1490.,490.));
				paper = smoothstep(.72,.92,dot(col,vec3(.299,.587,.114)));
			}
			if (mill_running && p.x>1490. && p.x<1523. && p.y>595. && p.y<617.) {
				col = tailrace(col,p-vec2(1490.,580.));
			}
		}
		if (p.x>222. && p.x<354. && p.y>471. && p.y<555.) {
			col = smoke(col,p,false,paper);
		}
		if (p.x>310. && p.x<414. && p.y>489. && p.y<542.) {
			col = smoke(col,p,true,paper);
		}
	}
	float margin = max(abs(UV.x-.5),abs(UV.y-.5));
	float cloud = .5+.5*sin(UV.x*9.+UV.y*6.+sin(UV.y*8.));
	float fold = exp(-abs(UV.x-.5)*82.);
	float edge = smoothstep(.438,.50,margin+.006*sin(UV.y*81.+UV.x*59.));
	vec2 window = (UV-vec2(.212,.708))*vec2(1.95,1.);
	col += exp(-length(window)*42.)*.78*vec3(.39,.19,.018);
	COLOR = vec4(col*vec3(1.,.975,.918)*(1.-.05*cloud-.33*fold),(1.-paper*.92)*(1.-edge)*(1.-.36*fold));
}
