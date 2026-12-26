shader_type canvas_item;
render_mode unshaded;

void fragment() {
	vec2 uv = UV;
	// Restrict motion to the mill stream and the smoke above the inn.
	float water = (1.0-smoothstep(0.01,0.055,abs(uv.x-0.894+0.025*sin(uv.y*23.0)))) * smoothstep(0.68,0.76,uv.y);
	float smoke = 1.0-smoothstep(0.2,1.0,length((uv-vec2(0.178,0.541))*vec2(16.0,17.0)));
	uv.x += sin(TIME*1.6+uv.y*37.0)*0.004*smoke;
	uv.y += sin(uv.x*111.0+uv.y*98.0+TIME*2.7)*0.0016*water;
	vec3 col = texture(TEXTURE,uv).rgb;
	float margin = max(abs(UV.x-0.5),abs(UV.y-0.5));
	float paper = smoothstep(0.72,0.92,dot(col,vec3(0.299,0.587,0.114)));
	float cloud = 0.5+0.5*sin(uv.x*9.0+uv.y*6.0+TIME*0.24+sin(uv.y*8.0-TIME*0.1));
	float fold = exp(-abs(uv.x-0.5)*82.0);
	float edge = smoothstep(0.438,0.50,margin+0.006*sin(uv.y*81.0+uv.x*59.0));
	vec2 window = (uv - vec2(.212,.708))*vec2(1.95,1.);
	float fire = exp(-length(window)*42.)*(0.78+0.12*sin(3.2*TIME)+0.1*sin(6.7*TIME));
	col += fire*vec3(.39,.19,.018);
	COLOR = vec4(col*vec3(1.,0.975,0.918)*(1.-0.05*cloud-0.33*fold), (1.0-paper*0.92)*(1.0-edge)*(1.0-0.36*fold));
}
