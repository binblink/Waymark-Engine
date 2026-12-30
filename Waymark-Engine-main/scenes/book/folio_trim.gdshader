shader_type canvas_item;
render_mode unshaded;

// Coordinates are in the book's design units, including a margin for the shadow.
uniform vec2 extent = vec2(200.,60.);
uniform int kind = 0; // 0 stamped, 1 leather, 2 spine, 3 paper, 4 shortcut, 5 index row
uniform int variant = 0;
uniform bool chosen;
uniform bool focused;
uniform bool hover;
uniform bool down;
uniform bool inactive;
uniform sampler2D folio : source_color, filter_linear_mipmap;

float grain(vec2 p) {
	vec3 v = fract(vec3(p.xyx)*vec3(.1031,.1030,.0973));
	v += dot(v,v.yzx+33.33);
	return fract((v.x+v.y)*v.z);
}
float noise_at(vec2 p) {
	vec2 i=floor(p), f=fract(p);
	f=f*f*(3.-2.*f);
	return mix(mix(grain(i),grain(i+vec2(1.,0.)),f.x),
	           mix(grain(i+vec2(0.,1.)),grain(i+1.),f.x),f.y);
}
float stroke(float d,float w) {
	return 1.-smoothstep(w-.65,w+.65,abs(d));
}
float shape(vec2 p,vec2 s,float wear) {
	vec2 b = min(p,s-p);
	if (kind==3) {
		// Irregular, clipped outer corners and a small tear in the cut edge.
		float cut = max(11.-p.y,15.-(s.y-p.y));
		float nick = 3.2*max(0.,1.-abs(p.y-s.y*(.32+.17*float(variant)))*.32);
		return min(min(b.x,b.y),s.x-p.x-max(cut,nick))+wear;
	}
	if (kind==2) return min(min(b.x,b.y),.707*(p.x+b.y-12.))+wear*.3;
	float corner = min(9.,s.y*.17);
	return min(min(b.x,b.y),length(max(vec2(0.),b))-corner)+wear*.15;
}

void fragment() {
	vec2 s=extent;
	vec2 p=UV*(s+24.)-12.;
	if (down) p.y-=1.5;
	vec2 q=p+vec2(73.,47.)*float(variant);
	float fiber=noise_at(q*vec2(.085,.51))-.5;
	float grit=grain(floor(q))-.5;
	float bloom=noise_at(q*.038)-.5;
	float wear=fiber*1.35+grit*.85+bloom*1.8;
	if(kind==3) p.y+=(p.x/s.x-.5)*(variant==1 ? 3.8 : -2.7)+sin(q.x*.033)*.65;
	float d=shape(p,s,wear);
	float inner=smoothstep(-.7,.7,d);
	float cast=shape(p-vec2(1.5,down ? 1. : 4.),s,wear*.25);
	float shadow=smoothstep(-7.,2.,cast)*.54+smoothstep(-2.,.5,cast)*.3;
	vec3 ink=vec3(.27,.105,.044);
	vec3 gold=mix(vec3(.48,.255,.087),vec3(1.,.844,.485),clamp(.65+.26*sin(q.x*.037+q.y*.105)+grit*.31+bloom*.4,0.,1.));
	vec3 col;
	float alpha=1.;
	bool lit=hover || focused;
	if (kind==5) {
		// A light wash and a pen stroke, with no rectangular focus frame.
		float x=smoothstep(0.,24.,p.x)*smoothstep(0.,24.,s.x-p.x);
		float y=min(p.y,s.y-p.y);
		float wash=x*smoothstep(0.,10.,y+wear*1.8);
		float rule=stroke(s.y-p.y-1.6+fiber*.55,focused ? 1.15 : .55);
		inner=1.;
		col=vec3(.39,.105,.032);
		alpha=x*rule*(focused ? .92 : .24) + wash*(chosen || lit ? .14+grit*.04 : 0.);
	} else if (kind==3 || kind==0) {
		// Sample only the flat paper inside the left page, clear of the spine.
		vec2 uv=vec2(.174+.004*float(variant),.24+.064*float(variant))+p*vec2(.00054,.00084);
		vec3 stock=texture(folio,uv).rgb;
		float texture_value=grit*.058+fiber*.092+bloom*.135;
		col=stock+texture_value;
		if (kind==3) {
			vec3 dye=variant==0 ? vec3(.91,.76,.53) : (variant==1 ? vec3(.55,.735,.81) : vec3(.76,.585,.605));
			float root=smoothstep(-4.,55.,p.x);
			float crease=exp(-abs(p.x-31.)*.46);
			float stain=clamp(.73+texture_value*1.5+.2*root,0.,1.);
			col*=mix(vec3(1.),dye,stain*(chosen ? .54 : .97));
			col*=mix(chosen ? 1. : .49,1.,smoothstep(4.,47.,p.x))-.11*crease;
			col*=1.-.18*exp(-max(0.,d)*.23);
			col=mix(col,ink,.68*stroke(d,.85));
			col+=vec3(.14,.11,.08)*stroke(d-1.9,.65);
			// Pooled pigment along the exposed tip.
			float rim = s.x-p.x-max(0.,max(11.-p.y,15.-s.y+p.y));
			vec3 pigment=variant==0 ? vec3(.55,.235,.047) : (variant==1 ? vec3(.115,.224,.205) : vec3(.415,.15,.105));
			col=mix(col,pigment+texture_value,.84*stroke(rim-6.+wear*.35,2.4));
			col=mix(col,ink,stroke(rim-11.,.43)*.67);
			float rule=min(p.y,s.y-p.y);
			col=mix(col,ink,stroke(rule-8.+fiber*.6,.48)*smoothstep(3.,48.,p.x)*.59);
			if(lit) col+=vec3(.075,.059,.034);
			if(focused) col=mix(col,pigment,stroke(d-3.,1.6));
		} else {
			// Ink pressed into the existing page. Leave the paper visible.
			col=mix(col,vec3(.64,.36,.15),.19+.23*float(lit));
			float key=stroke(d-1.6,.72);
			float twin=stroke(d-5.,.36)*.62;
			col=mix(col,ink,max(key,twin)*(.72+grit*.24));
			alpha=lit ? .99 : .78;
			shadow*=.19;
			if(focused) col=mix(col,vec3(.49,.12,.046),stroke(d-2.,1.65));
		}
	} else {
		vec3 hide=vec3(.095,.221,.191);
		if (kind==4) hide=vec3(.228,.117,.072);
		if (chosen || down) hide=vec3(.454,.119,.068);
		float leather=noise_at(q*.53)-.5;
		float light=.92+.22*cos(p.y/s.y*3.)+.15*sin(p.x*.022)+bloom*.35;
		col=hide*light+vec3(.97,.76,.55)*(.084*grit+.104*leather+.036*fiber);
		col+=vec3(.094,.057,.024)*float(lit);
		col*=.56+.44*smoothstep(0.,7.,d);
		col=mix(col,gold,stroke(d-1.55,.97)*.95);
		col=mix(col,gold,stroke(d-5.,.46)*.84);
		col+=gold*.21*stroke(d-7.,.85);
		if(kind==2) {
			float seam=abs(p.y-s.y*.5);
			float stitch=stroke(seam-s.y*.5+8.,.57)*smoothstep(.2,.34,fract(p.x/6.));
			col=mix(col,gold,.64*stitch*smoothstep(9.,15.,p.x));
			col*=1.-.32*smoothstep(s.x-23.,s.x,p.x);
		}
		if(focused) col=mix(col,vec3(1.,.85,.49),stroke(d-2.4,1.55));
	}
	if(inactive) {
		col=mix(col,vec3(.77,.64,.46),.76);
		alpha=.52;
		shadow*=.34;
	}
	float opacity=mix(shadow,alpha,inner);
	if(kind==3) {
		opacity*=chosen ? smoothstep(0.,27.,p.x) : smoothstep(9.,15.,p.x);
	}
	COLOR=vec4(mix(vec3(.105,.043,.009),col,inner),opacity);
}
