shader_type canvas_item;
render_mode unshaded;

uniform sampler2D portrait : source_color, filter_linear, repeat_disable;
uniform bool has_landscape;
uniform bool ink_on_paper;
uniform vec4 landscape_region = vec4(0.,0.,1.,1.);
uniform bool has_portrait;
uniform vec2 landscape_scale = vec2(1.0);
uniform vec2 portrait_scale = vec2(1.0);

// A torn wash of pigment around the plate, printed directly on the vellum.
float hash(vec2 p) {
	return fract(sin(dot(p,vec2(41.13,78.87))) * 17945.41);
}

float grain(vec2 p) {
	vec2 f = smoothstep(vec2(0.0),vec2(1.0),fract(p));
	vec2 i = floor(p);
	return mix(mix(hash(i),hash(i+vec2(1,0)),f.x),
	           mix(hash(i+vec2(0,1)),hash(i+vec2(1,1)),f.x), f.y);
}

void fragment() {
	vec2 p = UV - 0.5;
	vec2 scene_uv = p * landscape_scale + 0.5;
	vec4 art = has_landscape ? texture(TEXTURE,landscape_region.xy + scene_uv * landscape_region.zw) : vec4(0.0);
	if (has_portrait) {
		vec2 uv = p * portrait_scale + vec2(0.50,0.327);
		vec4 actor = texture(portrait,uv);
		actor.a *= smoothstep(0.0,0.095,uv.x);
		if (all(greaterThanEqual(uv,vec2(0.0))) && all(lessThanEqual(uv,vec2(1.0)))) {
			art = vec4(mix(art.rgb,actor.rgb,actor.a),max(art.a,actor.a));
		}
	}
	float rough = grain(UV*19.0)*0.051 + grain(UV*68.0)*0.023 + grain(UV*290.0)*0.022;
	float r = length(p);
	float edge = mix(r, max(abs(p.x),abs(p.y)),0.58);
	float wash = 1.0-smoothstep(0.390,0.506,edge + rough - 0.03);
	float dust = hash(floor(UV*600.0));
	if (ink_on_paper) {
		// Let the page show through the unpainted paper around the brushwork.
		float light = dot(art.rgb, vec3(0.299,0.587,0.114));
		float margin = max(abs(p.x),abs(p.y));
		float paper = smoothstep(0.70,0.92,light) * smoothstep(0.23,0.42,margin);
		float fade = smoothstep(0.445,0.5,margin + rough * 0.30);
		COLOR = vec4(art.rgb, art.a * (1.0-paper) * (1.0-fade));
	} else {
		COLOR = vec4(art.rgb * vec3(1.0,0.978,0.915) + (dust-0.45)*0.044, art.a * wash);
	}
}
