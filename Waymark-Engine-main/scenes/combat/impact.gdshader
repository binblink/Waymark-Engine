shader_type canvas_item;
render_mode unshaded;
uniform sampler2D ecran : hint_screen_texture, filter_linear, repeat_disable;
uniform float elapsed;
uniform float menace = 0.0;
uniform vec2 foyer = vec2(0.5);
uniform float zoom = 1.0;
uniform float trait = -1.0;      // 0..1 passage, 1..2 disparition
uniform vec2 trait_a = vec2(0.2,0.1);
uniform vec2 trait_b = vec2(0.95,0.75);
uniform float trait_creux = 0.12;
uniform float trait_largeur = 1.0;
uniform vec3 trait_teinte : source_color = vec3(1.0,0.72,0.3);
uniform float onde = -1.0;
uniform vec2 onde_centre = vec2(0.8,0.3);
uniform float onde_mur = -1.0;   // arretee par la garde a cette abscisse
uniform float gerbe = -1.0;
uniform vec2 gerbe_lieu = vec2(0.363,0.354);
uniform float acier = 0.0;
uniform float lent = 0.0;
uniform float negatif = 0.0;
uniform vec2 area = vec2(1.0);
uniform bool claws;
uniform float mud = -1.;
uniform sampler2D shield : source_color, filter_linear_mipmap, repeat_disable;
const float R = 1.7778;
float h1(vec2 p){ vec3 a=fract(p.xyx*vec3(.1031,.103,.0973)); a+=dot(a,a.yzx+33.33); return fract((a.x+a.y)*a.z); }
float nz(vec2 p){ vec2 i=floor(p),u=smoothstep(vec2(0.),vec2(1.),fract(p)); return mix(mix(h1(i),h1(i+vec2(1,0)),u.x),mix(h1(i+vec2(0,1)),h1(i+1.),u.x),u.y); }
float seg(vec2 p, vec2 a, vec2 b){ vec2 d=b-a; float k=clamp(dot(p-a,d)/max(dot(d,d),1e-6),0.,1.); return length(p-a-d*k); }
void fragment(){
 vec2 stage=(UV-.5)/area+.5;
	vec2 uv = (stage-foyer)/zoom+foyer;
	float eclat = 0.0;
	if (onde >= 0.0) {
		vec2 d = (uv-onde_centre)*vec2(R,1.);
		float r = length(d);
		float bloc = onde_mur < 0. ? 1. : smoothstep(onde_mur-.01,onde_mur+.03,uv.x);
		for (int i=0;i<4;i++) {
			float rr = r-(onde*1.9-float(i)*.13);
			if (onde*1.9-float(i)*.13 < 0.) continue;
			float g = exp(-rr*rr*900.)*exp(-onde*.9)*bloc;
			uv -= normalize(d+1e-4)*g*.055*vec2(1./R,1.)*(1.-.18*float(i));
			eclat += g*(1.-.2*float(i));
		}
	}
	vec3 c = texture(ecran,(uv-.5)*area+.5).rgb;
	c += vec3(.95,.78,.5)*eclat*.55;
	vec2 p = stage*vec2(R,1.);
	if (menace > 0.) {
		vec2 e = (stage-vec2(.80,.32))*vec2(1.25,1.);
		float halo = exp(-dot(e,e)*7.5);
		float bat = .75+.25*sin(elapsed*6.);
		c *= mix(1.,mix(.30,1.12,halo),menace);
		float bord = smoothstep(.62,1.0,stage.x+.10*nz(vec2(stage.y*6.,elapsed*1.5)));
		c += vec3(.95,.13,.02)*bord*menace*.21*bat*(1.-smoothstep(.55,.95,stage.y));
		for(int i=0;i<34;i++){ float f=float(i); float s=fract(elapsed*(.35+.3*h1(vec2(f,3.)))+h1(vec2(f,1.)));
			float an=h1(vec2(f,2.))*6.283; vec2 q=vec2(.80*R,.34)+vec2(cos(an),sin(an))*(1.-s)*(.35+.3*h1(vec2(f,5.)));
			float g=length(p-q); c+=vec3(1.,.38,.08)*menace*s*(.0000055/(g*g+.0000035)); }
	}
	if (lent > 0.) { float l=dot(c,vec3(.25,.65,.1)); c=mix(c,vec3(.62,.86,1.05)*l*1.05,lent*.8); }
	if (trait >= 0.) {
		for(int j=0;j<3;j++){
			if(j>0 && !claws) break;
			vec2 a=trait_a*vec2(R,1.), b=trait_b*vec2(R,1.);
			if(claws){
				a.y+=float(j-1)*.067;
				b.y+=float(j-1)*.1;
			}
			vec2 n=normalize(vec2(a.y-b.y,b.x-a.x));
		vec2 m=(a+b)*.5+n*trait_creux*2.; float tete=clamp(trait,0.,1.); float queue=clamp((trait-.55)*.75,0.,1.);
		float best=9.; float bu=0.; vec2 prev=a;
		for(int i=1;i<=16;i++){ float u=float(i)/16.; vec2 q=mix(mix(a,m,u),mix(m,b,u),u); vec2 dd=q-prev; float k=clamp(dot(p-prev,dd)/dot(dd,dd),0.,1.); float dist=length(p-prev-dd*k); if(dist<best){best=dist;bu=u-(1.-k)/16.;} prev=q; }
		float tenue=smoothstep(queue-.001,queue+.16,bu)*(1.-smoothstep(tete-.03,tete+.001,bu));
		if (tenue>0.) {
			float prof=sin(3.1416*pow(bu,.8)); float reste=1.-smoothstep(1.,2.,trait);
			float crin=nz(vec2(bu*9.,best*520.))*.55+nz(vec2(bu*40.,best*1400.))*.45;
			float w=max(.0012,.046*trait_largeur*prof*(.55+.45*reste)); float large=1.-smoothstep(0.,.33,best);
			float corps=1.-smoothstep(w*.55,w,best+crin*w*.55);
			float ame=1.-smoothstep(0.,w*.34,best);
			float aura=exp(-best*17./trait_largeur)*prof*large*tenue; corps*=tenue*smoothstep(0.,.12,prof); ame*=tenue*smoothstep(0.,.12,prof);
			c=mix(c,vec3(.03,.012,.012),corps*.55*reste);
			c+=trait_teinte*(aura*.55+corps*(.9+crin*.6))*reste*reste;
			c+=vec3(1.,.97,.86)*ame*1.6*reste*reste*reste;
		}
	}
	}
	if (mud>=0.0) {
		for(int j=0;j<36;j++){
			float k=float(j);
			vec2 origin=vec2(.54*R,.73);
			float age=mud*(.7+h1(vec2(k,1.))*.65);
			vec2 v=vec2(-.92+1.4*h1(vec2(k,3.)),-.25-h1(vec2(k,4.)));
			vec2 q=origin+v*age+vec2(0.,1.65*age*age);
			float dirt=length((p-q)*vec2(.82,1.));
			float size=.004+.016*h1(vec2(k,6.));
			c=mix(c,mix(vec3(.11,.055,.028),vec3(.55,.35,.18),h1(vec2(k,9.))), (1.-smoothstep(size*.65,size,dirt))*(1.-smoothstep(.38,.65,age)));
		}
	}
	if (acier > 0.) {
		vec2 q=(stage-vec2(.288,.344)-vec2(-.032,.13)*(1.-acier))*vec2(R,1.)/.49+.5;
		vec4 wood=texture(shield,q);
		c=mix(c,wood.rgb,wood.a*acier);
	}
	if (gerbe >= 0.) {
		vec2 o=gerbe_lieu*vec2(R,1.); float f0=exp(-gerbe*7.);
		c+=vec3(1.,.86,.6)*f0*(.012/(length(p-o)+.012))*1.8;
		c+=vec3(1.,.8,.5)*f0*exp(-90.*abs(p.y-o.y)-2.*abs(p.x-o.x))*.9;
		for(int i=0;i<64;i++){ float f=float(i); float an=mix(-1.9,1.5,h1(vec2(f,7.))); float v=mix(.25,1.25,pow(h1(vec2(f,9.)),1.6));
			vec2 dir=vec2(cos(an),sin(an))*v; float t1=gerbe, t0=max(0.,gerbe-.045);
			vec2 q1=o+dir*(1.-exp(-3.2*t1))/2.4+vec2(0.,.75*t1*t1), q0=o+dir*(1.-exp(-3.2*t0))/2.4+vec2(0.,.75*t0*t0);
			float d=seg(p,q0,q1); float vie=clamp(1.-t1/mix(.3,.95,h1(vec2(f,4.))),0.,1.);
			if (i%3==0) c=mix(c,mix(vec3(.16,.09,.05),vec3(.55,.36,.21),h1(vec2(f,13.))),(1.-smoothstep(.0022,.0050,d))*step(.05,vie)); else c+=mix(vec3(1.,.35,.05),vec3(1.,.92,.7),vie)*vie*(1.-smoothstep(.0006,.0032,d))*1.7; }
	}
	if (negatif > 0.) { float l=smoothstep(.10,.42,dot(c,vec3(.25,.65,.1))); c=mix(c,vec3(1.-l)*vec3(1.,.95,.86),negatif); }
	COLOR=vec4(c,1.);
}
