shader_type canvas_item;
render_mode unshaded;

uniform float stroke = 0.0;
uniform bool still = false;

void fragment() {
	// Rotate the drum inside its toothed housing. The axle stays fixed.
	vec2 hub = vec2(.443, .346);
	vec2 radius = UV - hub;
	float r = length(radius);
	float motion = still ? floor(stroke) : stroke;
	float angle = motion * .63;
	vec2 rotated = mat2(vec2(cos(angle),-sin(angle)),vec2(sin(angle),cos(angle))) * radius;
	float drum = smoothstep(.068,.074,r) * (1.-smoothstep(.228,.234,r));
	vec3 art = texture(TEXTURE,UV).rgb;
	vec3 iron = texture(TEXTURE,hub+rotated).rgb;
	// Countershade the original highlights as the rivets cross the light.
	iron *= exp2(dot(radius-rotated,vec2(.94,-.84)));
	art = mix(art,iron,drum);

	// Feed one pair of links through the guide per stroke, keeping the
	// attachment and the edges of the original wash stationary.
	float t = fract(motion);
	float chain = (1.-smoothstep(.039,.052,abs(UV.x-.752))) *
		smoothstep(.372,.452,UV.y) * (1.-smoothstep(.91,.97,UV.y));
	if (chain>0.) {
		float y = UV.y - .192*t;
		float wrap = 1.-smoothstep(.443,.489,y);
		vec3 links = mix(texture(TEXTURE,vec2(UV.x,y)).rgb,
			texture(TEXTURE,vec2(UV.x,y+.192)).rgb,wrap);
		art = mix(art,links,chain*smoothstep(0.,.09,1.-t));
		float glint = 1.-smoothstep(.0,.11,abs(UV.y-.44-.48*t));
		art += vec3(.24,.15,.06)*chain*glint*sin(PI*t)*art.r;
	}
	float edge = max(abs(UV.x-.5),abs(UV.y-.5));
	float paper = smoothstep(.72,.94,dot(art,vec3(.30,.59,.11))) * smoothstep(.39,.46,edge);
	float wash = 1.-smoothstep(.42,.5,edge + .012*sin(UV.x*91.)*sin(UV.y*74.));
	COLOR = vec4(art, wash*(1.-paper));
}
