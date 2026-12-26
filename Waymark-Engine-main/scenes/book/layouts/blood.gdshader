shader_type canvas_item;
render_mode unshaded;

float hash(vec2 p) {
	vec3 v = fract(p.xyx * vec3(0.1031,0.1030,0.0973));
	v += dot(v,v.yzx + 33.33);
	return fract((v.x+v.y)*v.z);
}

float grain(vec2 p) {
	vec2 u = smoothstep(vec2(0.0),vec2(1.0),fract(p));
	vec2 i = floor(p);
	return mix(mix(hash(i),hash(i+vec2(1,0)),u.x),
		mix(hash(i+vec2(0,1)),hash(i+1.0),u.x),u.y);
}

void fragment() {
	vec2 p = UV*2.0-1.0;
	vec2 paper = FRAGCOORD.xy;
	float fiber = grain(paper*vec2(0.34,0.77));
	float pool = grain(paper*0.058);
	float r = length(p);
	float edge = r + (grain(p*4.4+floor(paper/4096.0))-0.5)*0.115
		+ (pool-0.5)*0.18 + (fiber-0.5)*0.086;
	float aa = clamp(fwidth(r),0.015,0.36);
	float wet = 1.0-smoothstep(0.65-aa,0.69+aa,edge);
	float wick = 1.0-smoothstep(0.5,0.91,edge);
	float darkness = smoothstep(0.42,0.69,edge)*0.55 + pool*0.45;
	vec3 red = mix(vec3(0.47,0.045,0.018),vec3(0.16,0.008,0.012),darkness);
	red += (fiber-0.5)*vec3(0.095,0.024,0.013);
	float alpha = wet*(0.68+0.22*fiber) + wick*0.16;
	if (COLOR.g < 0.5) {
		vec2 q = p+vec2(0.13,0.07);
		q.y += sin(q.x*3.1)*0.1;
		float loop = length(q*vec2(0.79,1.0));
		float phase = 84.0*loop + atan(q.y,q.x)*2.0 + fiber*0.6;
		float ridge = smoothstep(-0.28,0.64,sin(phase));
		float pressure = smoothstep(0.14,0.65,pool+fiber*0.23);
		alpha *= (0.18+0.82*ridge)*pressure;
	}
	COLOR = vec4(red,min(0.97,alpha));
}
