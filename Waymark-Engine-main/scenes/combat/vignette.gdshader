shader_type canvas_item;
render_mode unshaded;

// Fade to ink outside the artwork on narrow or ultra-wide windows.
uniform vec2 play_area = vec2(1.0);
uniform bool illustrated = false;
// Signed portrait travel in stage space. z is the attacker's forward lean.
uniform vec2 tremor = vec2(0.0);
uniform vec3 motion = vec3(0.0);
uniform float impact = 0.0;
uniform float defeated = 0.0;
uniform int standing = 1;
uniform float ghost = 0.;
uniform float poised = 0.0;
uniform float fourth_hand = 0.0;
// Seconds on the entrance timeline. Negative during ordinary play.
uniform float entrance = -1.0;
uniform sampler2D player_portrait : source_color, filter_linear, repeat_disable;
uniform sampler2D wounded_portrait : source_color, filter_linear, repeat_disable;
uniform bool wounded = false;
uniform sampler2D enemy_portrait : source_color, filter_linear, repeat_disable;
uniform vec2 player_extent;
uniform vec2 enemy_extent;

vec3 composite(vec3 base, sampler2D portrait, vec2 uv) {
	if (any(lessThan(uv,vec2(0.0))) || any(greaterThan(uv,vec2(1.0)))) {
		return base;
	}
	vec4 pixel = texture(portrait, uv);
	return mix(base, pixel.rgb, pixel.a * (1.0 - smoothstep(0.86,1.0,uv.y)));
}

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

// Two converging fronts. The same turbulent edge reveals the portraits
// and lights the smoke, so the reveal follows individual tongues of flame.
vec3 ignition(vec3 scene, vec3 backdrop, vec2 p, float t) {
	float front = (t-0.135)*0.89;
	vec2 wind = vec2(p.x*11.0,p.y*5.5+t*6.8);
	float swirl = smoke(wind);
	// One continuous field for both fronts. Tilt the axis itself, then
	// round the meeting point so neither the flames nor their glow split.
	float axis = p.x-0.5-(p.y-0.5)*0.12;
	float along = 0.5-sqrt(axis*axis+0.0009);
	vec2 flow = wind+vec2(swirl*0.72,swirl*0.5);
	float detail = smoke(flow*2.7)*0.52+smoke(flow*6.8)*0.30+smoke(flow*16.0)*0.18;
	float gap = front-along+(swirl-0.5)*0.14+(detail-0.5)*0.19;
	float mask = smoothstep(-0.02,0.018,gap);
	float edge = abs(gap);
	float hot = 1.0-smoothstep(0.001,0.022+0.052*detail,edge);
	float aura = exp(-12.0*abs(front-along));
	float mist = smoothstep(0.1,0.9,detail)*exp(-9.0*edge);
	vec3 flame = vec3(1.0,0.22,0.015)*aura*(0.25+mist)
		+vec3(1.55,0.26,0.01)*hot+vec3(0.9,0.87,0.39)*hot*hot*hot;
	float energy = smoothstep(0.0,0.13,t)*(1.0-smoothstep(0.76,1.04,t));
	vec3 color = mix(backdrop,scene,mask);
	color += flame*energy;
	// Brief flare where the two sides meet.
	vec2 delta = (p-vec2(0.5,0.47))*vec2(1.78,1.0);
	float burst = smoothstep(0.645,0.71,t)*(1.0-smoothstep(0.71,1.03,t));
	color += vec3(1.0,0.48,0.13)*burst*(exp(-6.0*length(delta))+exp(-110.0*abs(delta.y)-3.5*abs(delta.x)));
	return color;
}

void fragment() {
	vec2 p = (UV - 0.5) / play_area + 0.5 + tremor;
	vec2 d = abs(p - 0.5);
	float veil = mix(0.0, 0.96, smoothstep(0.38, 0.86, p.y));
	veil = max(veil, 0.22 * (1.0 - smoothstep(0.0, 0.18, p.y)));
	float center = 1.0 - smoothstep(0.04, 0.21, d.x);
	veil = mix(veil, 0.83, center * 0.64);
	vec3 ink = vec3(0.019, 0.033, 0.039);
	float push = entrance < 0.0 ? 0.0 : 1.0-smoothstep(0.2,1.54,entrance);
	vec2 bg_uv = (p-0.5)/(1.0+push*0.09)+0.5;
	vec3 scene = texture(TEXTURE, clamp(bg_uv,vec2(0.001),vec2(0.999))).rgb;
	if (!illustrated) {
		scene = mix(vec3(0.06,0.29,0.28),vec3(0.36,0.12,0.06),UV.x);
	}
	vec3 backdrop = scene;
	vec2 actor = (p-vec2(0.5,0.35))/(1.0+push*0.075)+vec2(0.5,0.35);
	if (player_extent.x > 0.0) {
		vec2 origin = vec2(0.0,0.28*(1.0-player_extent.y));
		origin.x += motion.x * (1.32 - actor.y * 0.8);
		origin.y += abs(motion.x) * 0.13 - max(motion.z,0.0)*0.024;
		if (ghost>0.) {
			for(int i=1;i<=5;i++){
				vec2 trail = origin - vec2(motion.x*.17*float(i),0.);
				scene=mix(scene,composite(scene,player_portrait,(actor-trail)/player_extent),ghost*.25);
			}
		}
		vec2 hero_uv = (actor-origin)/player_extent;
		vec3 behind_hero = scene;
		scene = composite(scene,player_portrait,hero_uv);
		if (wounded && all(greaterThanEqual(hero_uv,vec2(0.0))) && all(lessThanEqual(hero_uv,vec2(1.0)))) {
			// Keep the travel portrait's silhouette, including fine hair.
			float mask = smoothstep(.7,1.,texture(player_portrait,hero_uv).a);
			scene = mix(scene,composite(scene,wounded_portrait,hero_uv),mask);
		}
		scene = mix(behind_hero,scene,smoothstep(0.,.065,hero_uv.x));
	}
	if (enemy_extent.x > 0.0) {
		vec2 origin = vec2(1.0-enemy_extent.x,0.28*(1.0-enemy_extent.y));
		origin.x += motion.y * (1.32 - actor.y * 0.8);
		origin.y += abs(motion.y) * 0.13 - max(-motion.z,0.0)*0.024;
		origin.x += poised * (sin(TIME*3.0)*0.004-0.007);
		if (standing >= 3) scene = composite(scene,enemy_portrait,(actor-origin-vec2(0.13,0.05))/enemy_extent);
		if (standing >= 2) scene = composite(scene,enemy_portrait,(actor-origin+vec2(0.11,0.04))/enemy_extent);
		vec2 uv = (actor-origin)/enemy_extent;
		if (fourth_hand > 0.0) {
			// Pivot the open forearm at the sleeve, below the third fist.
			vec2 joint = vec2(.677,.576);
			vec2 arm = (uv-joint)*vec2(.6667,1.);
			float mask = smoothstep(.66,.80,uv.x)*smoothstep(.0,.053,uv.y+.53*uv.x-.765);
			float a = .245*fourth_hand*mask;
			uv = joint + mat2(vec2(cos(a),sin(a)),vec2(-sin(a),cos(a)))*arm/vec2(.6667,1.);
		}
		// Feather the exposed back edge into the mist during a lunge.
		float reach = smoothstep(.01,.12,-motion.y);
		float fringe = .06 + reach * (.10 + .14 * smoke(uv*16.));
		if (standing >= 1) scene = mix(scene,composite(scene,enemy_portrait,uv),1.-smoothstep(1.-fringe,1.,uv.x));
		if (fourth_hand > 0.0) {
			float light = 1.0-smoothstep(.03,.16,length((uv-vec2(.924,.424))*vec2(.6667,1.)));
			scene += vec3(.38,.23,.08)*light*fourth_hand;
		}
	}
	float loser = smoothstep(0.04, 0.24, (p.x-0.5)*defeated);
	scene = mix(scene,vec3(dot(scene,vec3(0.21,0.72,0.07)))*0.46,loser);
	float strike = smoothstep(0.03,0.35,(p.x-0.5)*sign(impact))*abs(impact);
	scene += vec3(0.66,0.15,0.045)*strike;
	float side = mix(1.0,0.48,step(0.999,play_area.x));
	float top = mix(1.0,0.48,step(0.999,play_area.y));
	float falloff = max(side*smoothstep(0.40,0.5,d.x),top*smoothstep(0.41,0.5,d.y));
	if (entrance >= 0.0) {
		veil *= mix(0.35,1.0,smoothstep(0.54,1.48,entrance));
		if (entrance < 1.05) {
			scene = ignition(scene,backdrop,p,entrance);
		}
	}
	COLOR = vec4(mix(mix(scene,ink,veil),ink,falloff),1.0);
}
