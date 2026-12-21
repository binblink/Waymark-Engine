shader_type canvas_item;
render_mode unshaded;

uniform float progress : hint_range(0, 1);

void fragment() {
	// Keep the previous left page on the desk until the verso covers it.
	float lift = sin(PI*progress);
	float x = (UV.x-0.5)/0.3825;
	float free_edge = cos(PI*progress + (UV.y-0.4)*0.43*lift);
	float shade = 0.0;
	if (UV.y > 0.025 && UV.y < 0.91 && abs(x) < 1.03) {
		float offset = 0.21 * lift;
		float dist = max(x - max(0.0,free_edge+offset),min(0.0,free_edge+offset)-x);
		shade = (1.0 - smoothstep(-0.02,0.025+lift*0.26,dist)) * lift * 0.40;
		shade += lift * 0.20 * exp(-abs(x)*9.0);
	}
	if (UV.x < 0.5) {
		COLOR = vec4(texture(TEXTURE,UV).rgb * (1.0-shade),1.0);
	} else {
		COLOR = vec4(0.07,0.025,0.0,shade);
	}
}
