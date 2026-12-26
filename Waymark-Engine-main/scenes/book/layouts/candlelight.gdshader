shader_type canvas_item;
render_mode unshaded;
void fragment() {
	vec3 base = texture(TEXTURE,UV).rgb;
	vec2 d = (UV - vec2(0.017,0.078)) * vec2(1.778,1.0);
	float light = sin(TIME*3.1) + sin(TIME*6.4+1.2)*0.52 + sin(TIME*11.3)*0.24;
	float glow = exp(-length(d)*6.7);
	COLOR = vec4(base + vec3(1.0,0.61,0.18)*glow*(0.092+light*0.072),1.0);
}
