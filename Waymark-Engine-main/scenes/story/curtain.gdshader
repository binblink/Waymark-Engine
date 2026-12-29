shader_type canvas_item;
render_mode unshaded;

uniform float amount : hint_range(0,1) = 0.;
uniform vec2 source = vec2(.5,.5);

void fragment(){
	vec2 d = (UV-source)*vec2(1.4,1.);
	float edge = clamp(length(d)*.7,0.,1.);
	float a = smoothstep(.0,1.,amount*1.65-(1.-edge)*.65);
	COLOR = vec4(.024,.017,.014,a);
}
