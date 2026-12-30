shader_type canvas_item;
render_mode unshaded;
// Dessin au crayon a papier. Memes parametres que engraving.gdshader.
uniform sampler2D landscape : source_color, filter_linear_mipmap, repeat_disable;
uniform sampler2D enemy : source_color, filter_linear_mipmap, repeat_disable;
uniform sampler2D hunter : source_color, filter_linear_mipmap, repeat_disable;
uniform vec2 enemy_size;
uniform vec2 hero_size;
uniform bool moving = false;
uniform vec4 view_rect = vec4(0.,0.,1.,1.);
uniform float edge = 1.;
uniform float ink = 1.;
uniform float strength = 1.;
const vec2 grid = vec2(1280.,720.);
const vec2 origin = vec2(600.,0.)/grid;
const vec2 span = vec2(680.,668.)/grid;
float h1(vec2 p){ vec3 a=fract(p.xyx*vec3(.1031,.103,.0973)); a+=dot(a,a.yzx+33.33); return fract((a.x+a.y)*a.z); }
float nz(vec2 p){ vec2 i=floor(p),u=smoothstep(vec2(0.),vec2(1.),fract(p)); return mix(mix(h1(i),h1(i+vec2(1,0)),u.x),mix(h1(i+vec2(0,1)),h1(i+1.),u.x),u.y); }

// x : valeur, y : presence d'un personnage (le decor reste plus leger que lui)
vec2 tone(vec2 uv) {
	vec3 base = textureLod(landscape,uv,0.).rgb;
	float who = 0.;
	if(uv.x>1.-enemy_size.x) {
		vec2 local=(uv-vec2(1.-enemy_size.x,.28*(1.-enemy_size.y)))/enemy_size;
		vec4 actor=textureLod(enemy,local,0.);
		who=actor.a*(1.-smoothstep(.86,1.,local.y))*mix(1.,smoothstep(0.,.09,local.x),smoothstep(.50,.72,local.y));
		base=mix(base,actor.rgb,who);
	} else if(moving && uv.x<hero_size.x) {
		vec2 local=(uv-vec2(0.,.28*(1.-hero_size.y)))/hero_size;
		vec4 actor=textureLod(hunter,local,0.);
		who=actor.a*(1.-smoothstep(.86,1.,local.y))*(1.-smoothstep(.90,1.,local.x));
		base=mix(base,actor.rgb,who);
	}
	return vec2(pow(max(0.,dot(base,vec3(.25,.65,.1))),.55),who);
}
// Une couche de hachures : traits paralleles de longueur finie, pression variable.
float hatch(vec2 q,float angle,float gap,float seed) {
	float c=cos(angle),s=sin(angle);
	vec2 p=vec2(c*q.x+s*q.y,-s*q.x+c*q.y);
	p.y+=2.6*nz(vec2(p.x*.018,p.y*.03)+seed)+.7*nz(p*.09+seed);
	float row=floor(p.y/gap), y=fract(p.y/gap)-.5;
	float len=34.+46.*h1(vec2(row,seed));
	float x=p.x/len+h1(vec2(row,seed+7.));
	float id=h1(vec2(floor(x),row+seed*13.));
	float u=fract(x);
	float press=(.55+.45*id)*smoothstep(0.,.10,u)*(1.-smoothstep(.62,1.,u)*.85);
	float off=(id-.5)*.35;
	return press*(1.-smoothstep(.12,.46,abs(y-off)));
}
void fragment(){
	vec2 uv = moving ? (UV-view_rect.xy)/view_rect.zw : origin+UV*span;
	vec2 q=uv*grid;
	vec2 d=min(uv-origin,origin+span-uv)*grid;
	float rough=(nz(q*.016)*.6+nz(q*.05)*.3+nz(q*.16)*.1)*74.;
	float f=smoothstep(0.,40.,min(d.x,d.y)-rough+10.);
	float av=length((uv-vec2(.62,.4))*vec2(1.5,1.))+.32*nz(uv*5.)+.10*nz(uv*24.);
	float front=ink*1.75-av;
	float mask=ink>=1.?1.:smoothstep(-.02,.02,front);

	// La main tremble un peu : le contour n'est jamais parfaitement droit.
	vec2 w=uv+(vec2(nz(q*.021),nz(q*.021+40.))-.5)*3./grid;
	vec2 c0=tone(w);
	// Deux moyennes autour du point : ce qui est plus sombre que son voisinage devient un trait.
	float near=0.,far=0.;
	vec2 g=vec2(0.);
	for(int i=0;i<8;i++){
		float an=float(i)*.7854;
		vec2 o=vec2(cos(an),sin(an));
		near+=tone(w+o*2.6/grid).x;
		float v=tone(w+o*9./grid).x;
		far+=v;
		g+=o*v;
	}
	near=(near+c0.x)/9.;
	far=(far+near*2.)/10.;
	float fine=smoothstep(.02,.20,1.-c0.x/max(near,.02));
	float form=smoothstep(.05,.42,1.-near/max(far,.02));
	float rim=smoothstep(.30,1.35,length(g));
	// Poils, cheveux, plis : le crayon suit la matiere.
	vec2 along=normalize(vec2(-g.y,g.x)+vec2(.10,-.16));
	float fur=0.;
	for(int i=-4;i<=4;i++) fur+=nz((q+along*float(i)*2.2)*.68)*(1.-abs(float(i))/5.);
	fur=smoothstep(.38,.64,fur/5.);

	float dark=1.-mix(far,near,.4);
	float body=c0.y;
	float slant=-.95+.25*(nz(q*.006)-.5);
	float shade=smoothstep(.28,.80,dark);
	float strokes=hatch(q,slant,4.4,1.)*smoothstep(.28,.50,dark)*.60;
	strokes=max(strokes,hatch(q,slant+.45,4.,5.)*smoothstep(.46,.68,dark)*.78);
	strokes=max(strokes,hatch(q,slant-.60,3.6,9.)*smoothstep(.60,.82,dark)*.95);
	float stump=.10*smoothstep(.22,.40,dark)+.34*shade*shade;
	// Pendant l'apparition, les contours arrivent d'abord, les ombres ensuite.
	float late=ink>=1.?1.:smoothstep(.02,.34,front);
	float tr=(1.-(1.-stump)*(1.-strokes*mix(.72,.95,body)))*mix(.74,1.,body)*late;
	float line=max(max(fine*.95,form*.85),rim*.62)*(.55+.45*fur);
	tr=1.-(1.-tr)*(1.-line*mix(.72,1.,body));
	tr*=mix(1.,.72+.45*fur,body*shade);
	// Un coup de gomme sur ce qui accroche la lumiere : yeux, crocs, meches.
	tr*=1.-.62*smoothstep(.09,.36,c0.x/max(far,.02)-1.)*mix(.5,1.,body);

	float vig=smoothstep(.55,.86,length((uv-.5)*vec2(1.12,1.16))+.16*nz(uv*7.)+.05*nz(uv*31.));
	tr=clamp(tr*(1.-vig),0.,1.);
	// Le grain du papier accroche la mine : un trait leger laisse des points blancs.
	float tooth=nz(q*1.35)*.55+nz(q*2.7+9.)*.45;
	float lead=smoothstep(tooth*.50-.12,tooth*.50+.42,tr)*mix(.45,1.,tr)*.94;
	// Reduit sur la page du carnet, le dessin a besoin d'une mine plus appuyee.
	lead=mix(lead,1.-pow(1.-lead,1.75),edge);
	vec3 paper=vec3(.878,.80,.655)*(.965+.045*nz(q*.012)*.6+.035*nz(q*.6))*(.985+.03*tooth);
	vec3 pigment=vec3(.175,.165,.17);
	vec3 print_color=mix(paper,pigment,lead);
	print_color=mix(print_color,vec3(.12,.11,.11),exp(-front*front*400.)*.75*(.4+.6*tooth)*(1.-smoothstep(.85,1.,ink)));
	float a=mix(1.,lead*f,edge);
	vec3 color=mix(print_color,pigment*lead*f,edge)/max(.001,a);
	COLOR=vec4(color,a*mask*strength*COLOR.a);
}
