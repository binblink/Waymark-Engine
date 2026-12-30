shader_type canvas_item;
render_mode unshaded;
// Extend the worktop beyond the paper in tall and ultrawide windows.
float grain(vec2 p) {
	vec3 v=fract(p.xyx*vec3(.1031,.103,.0973));
	v+=dot(v,v.yzx+33.33);
	return fract((v.x+v.y)*v.z);
}
float noise_at(vec2 p) {
	vec2 i=floor(p),u=smoothstep(vec2(0.),vec2(1.),fract(p));
	return mix(mix(grain(i),grain(i+vec2(1.,0.)),u.x),mix(grain(i+vec2(0.,1.)),grain(i+1.),u.x),u.y);
}
void fragment(){
	vec2 p=UV*vec2(16.,26.);
	float curl=noise_at(p*.43);
	float fibres=noise_at(vec2(p.x*24.+curl*9.,p.y*.65))*.38+noise_at(vec2(p.x*7.+curl*2.,p.y*.45))*.62;
	float light=exp(-length((UV-vec2(.09,.15))*vec2(2.,2.8)));
	vec3 wood=mix(vec3(.108,.047,.027),vec3(.3,.15,.082),fibres);
	COLOR=vec4(wood*(.77+.34*curl+light*vec3(1.9,1.4,.9)),1.);
}
