shader_type spatial;
render_mode unshaded, cull_disabled;

uniform sampler2D glyphs : filter_linear, repeat_disable;
uniform bool obsidian;
uniform bool waiting;
varying vec3 face_normal;

void vertex() {
	face_normal = MODELVIEW_NORMAL_MATRIX * NORMAL;
}

float hash(vec2 p) {
	vec3 q = fract(vec3(p.xyx)*0.1031);
	q += dot(q,q.yzx+33.33);
	return fract((q.x+q.y)*q.z);
}
float noise(vec2 p) {
	vec2 f = fract(p);
	f = f*f*(3.0-2.0*f);
	vec2 i = floor(p);
	return mix(mix(hash(i),hash(i+vec2(1,0)),f.x),mix(hash(i+vec2(0,1)),hash(i+1.0),f.x),f.y);
}

float mark(vec2 p, float id) {
	vec2 local = (p-vec2(0.0,0.008))*vec2(1.40,-1.40)+0.5;
	vec2 tile = vec2(mod(id,5.0),floor(id/5.0));
	return texture(glyphs,(tile+clamp(local,vec2(0.005),vec2(0.995)))/5.0).a;
}

void fragment() {
	vec2 p = UV;
	float id = round(UV2.x);
	vec3 n = normalize(face_normal);
	float light = max(0.0,dot(n,normalize(vec3(-0.5,0.7,0.86))));
	float rim = pow(1.0-max(n.z,0.0),2.0);
	float edge = min(0.288675+p.y,0.288675-0.5*p.y-0.866025*abs(p.x));
	float aa = clamp(fwidth(edge),0.001,0.012);
	vec2 seed = p+id*13.0;
	float layers = noise(seed*5.0)*0.45+noise(seed*13.0)*0.28+noise(seed*36.0)*0.17+noise(seed*120.0)*0.1;
	float vein = pow(abs(sin(seed.y*15.0+layers*18.0)),16.0);
	vec3 ivory = mix(vec3(0.62,0.38,0.16),vec3(1.0,0.97,0.81),layers+0.29-vein*0.08);
	vec3 stone = mix(vec3(0.003,0.004,0.008),vec3(0.052,0.061,0.074),layers*layers+vein*0.16);
	vec3 body = (obsidian ? stone : ivory)*(0.31+light*0.95)+rim*vec3(0.18,0.12,0.08);
	float gleam = pow(max(0.0,dot(n,normalize(vec3(-0.26,0.36,1.0)))),20.0);
	body += gleam*vec3(0.22,0.18,0.12);
	float shine = 0.5+0.5*sin(p.x*11.0+p.y*7.0+n.x*5.0+layers*2.0);
	vec3 gold = mix(vec3(0.26,0.085,0.011),vec3(1.0,0.72,0.29),shine*0.75+light*0.25);
	if (obsidian) gold = mix(vec3(0.19,0.012,0.005),vec3(0.92,0.13,0.018),shine);
	float seam = 1.0-smoothstep(0.022-aa,0.022+aa,edge);
	float inset = 1.0-smoothstep(0.004,0.005+aa,abs(edge-0.052));
	body *= 0.7+0.3*smoothstep(0.018,0.052,edge);
	body = mix(body,gold,max(inset,seam));
	body += vec3(0.52,0.36,0.12)*(1.0-smoothstep(0.0,0.008+aa,abs(edge-0.015)));
	body *= 0.44+0.56*smoothstep(0.0,0.009,edge);
	float glyph = waiting && id == 19.0 ? 20.0 : id;
	float ink = mark(p,glyph);
	float shadow = mark(p+vec2(0.003,-0.009),glyph);
	float glint = mark(p+vec2(-0.003,0.009),glyph);
	body = mix(body,vec3(1.0,0.79,0.45),glint);
	body = mix(body,vec3(0.06,0.012,0.003),shadow);
	vec3 engraving = obsidian ? vec3(1.0,0.07+0.11*shine,0.015) : gold*vec3(0.34,0.28,0.21);
	body = mix(body,engraving,ink);
	if (obsidian) body += vec3(0.65,0.045,0.008)*max(ink,0.22*seam);
	ALBEDO = OUTPUT_IS_SRGB ? pow(max(body,vec3(0.0)),vec3(0.4545)) : body;
}
