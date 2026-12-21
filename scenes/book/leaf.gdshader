shader_type canvas_item;
render_mode unshaded;

uniform sampler2D verso : hint_screen_texture, filter_linear, repeat_disable;
uniform vec4 page_rect;
uniform float progress : hint_range(0, 1);
varying float angle;
varying float height;
varying vec2 paper_uv;

void vertex() {
	// Integrate a unit tangent along a circular arc. Varying the tangent
	// slightly across the height lets the bottom corner lead the sheet.
	float lift = sin(PI * progress);
	float curvature = 1.86 * lift;
	float root = PI * progress - 0.48 * curvature + lift * (UV.y - 0.5) * 0.49;
	angle = root + curvature * UV.x;
	float half_arc = 0.5 * curvature * UV.x;
	float radius = UV.x * (half_arc < 0.001 ? 1.0 : sin(half_arc) / half_arc);
	float x = radius * cos(root + half_arc);
	height = radius * sin(root + half_arc);
	float y = (UV.y - 0.5) * 782.0;
	y -= height * (20.0 + 14.0 * UV.x);
	float perspective = 1.0 / (1.0 - 0.144 * height);
	VERTEX = vec2(800.0,418.0) + vec2(612.0*x,y) * perspective;
	paper_uv = vec2(UV.x * 0.3825, (27.0 + 782.0 * UV.y) / 900.0);
}

void fragment() {
	vec2 dx = dFdx(UV);
	vec2 dy = dFdy(UV);
	bool back = dx.x * dy.y - dy.x * dx.y < 0.0;
	vec3 ink = back ? texture(verso, (page_rect.xy + page_rect.zw * vec2(0.5-paper_uv.x,paper_uv.y)) * SCREEN_PIXEL_SIZE).rgb
	                : texture(TEXTURE, vec2(0.5+paper_uv.x,paper_uv.y)).rgb;
	float light = cos(angle) * (back ? -1.0 : 1.0);
	float sheen = pow(max(0.0, sin(angle + 0.45)), 9.0);
	float diffuse = 0.52 + 0.48 * max(light,0.0);
	vec3 paper = ink * diffuse + vec3(1.0,0.86,0.55) * (0.25 * sheen + 0.07 * height);
	float rim = smoothstep(0.996,1.0,UV.x) * sin(progress * PI);
	COLOR = vec4(mix(paper,vec3(1.0,0.89,0.66),rim*0.8),1.0);
}
