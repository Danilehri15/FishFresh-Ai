((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,C,D,A={
Fu(d){return new A.U9(d,null,null)},
U9:function U9(d,e,f){this.a=d
this.b=e
this.c=f},
qT(d,e,f,g){var x,w
if(y.ah.b(d))x=J.c6(J.b4M(d),d.byteOffset,d.byteLength)
else x=y.L.b(d)?d:C.hT(y.R.a(d),!0,y.p)
w=new A.aoz(x,g,g,e)
w.e=f==null?x.length:f
return w},
aoA:function aoA(){},
aoz:function aoz(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=$},
b14(d,e){var x=e==null?32768:e
return new A.aub(d,new Uint8Array(x))},
auc:function auc(){},
aub:function aub(d,e){this.a=0
this.b=d
this.c=e},
aWV:function aWV(){},
b5V(d,e,f,g){var x=d[e*2],w=d[f*2]
if(x>=w)x=x===w&&g[e]<=g[f]
else x=!0
return x},
b2j(){return new A.aNK()},
bqU(d,e,f){var x,w,v,u,t,s,r,q=new Uint16Array(16)
for(x=0,w=1;w<=15;++w){x=x+f[w-1]<<1>>>0
q[w]=x}for(v=d.$flags|0,u=0;u<=e;++u){t=u*2
s=d[t+1]
if(s===0)continue
r=q[s]
q[s]=r+1
r=A.bqV(r,s)
v&2&&C.h(d)
d[t]=r}},
bqV(d,e){var x,w=0
do{x=A.jj(d,1)
w=(w|d&1)<<1>>>0
if(--e,e>0){d=x
continue}else break}while(!0)
return A.jj(w,1)},
baw(d){return d<256?B.ws[d]:B.ws[256+A.jj(d,7)]},
b2x(d,e,f,g,h){return new A.aUI(d,e,f,g,h)},
jj(d,e){if(d>=0)return D.c.k0(d,e)
else return D.c.k0(d,e)+D.c.c4(2,(~e>>>0)+65536&65535)},
aim:function aim(d,e,f,g,h,i,j,k){var _=this
_.b=_.a=0
_.c=d
_.d=e
_.e=null
_.x=_.w=_.r=_.f=$
_.y=2
_.k1=_.id=_.go=_.fy=_.fx=_.fr=_.dy=_.dx=_.db=_.cy=_.cx=_.CW=_.ch=_.ay=_.ax=_.at=_.as=$
_.k2=0
_.p4=_.p3=_.p2=_.p1=_.ok=_.k4=_.k3=$
_.R8=f
_.RG=g
_.rx=h
_.ry=i
_.to=j
_.x2=_.x1=$
_.xr=k
_.af=_.a_=_.a8=_.T=_.S=_.u=_.b_=_.aS=_.y2=_.y1=$},
kX:function kX(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
aNK:function aNK(){this.c=this.b=this.a=$},
aUI:function aUI(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
Xp(d){var x=new A.anG()
x.alE(d)
return x},
anG:function anG(){this.a=$
this.b=0
this.c=2147483647},
aot:function aot(d,e,f,g){var _=this
_.a=d
_.b=!1
_.c=e
_.e=_.d=0
_.r=f
_.w=g},
aEZ:function aEZ(){},
aEY:function aEY(){},
aF_:function aF_(){},
aYC:function aYC(){},
Zu:function Zu(){},
Ye:function Ye(){},
AA:function AA(){},
bsU(d){var x
switch(d){case B.kR:x=A.bcU()
break
case B.kS:x=A.bcV()
break
case B.kQ:x=C.bvH()
break
case B.ik:x=A.aek()
break
default:x=A.aek()
break}return x},
bsT(d){var x
switch(d){case B.kR:x=A.bcU()
break
case B.kS:x=A.bcV()
break
case B.kQ:x=A.aek()
break
case B.ik:x=A.aek()
break
default:x=A.aek()
break}return x},
XQ:function XQ(){},
aYB:function aYB(){},
aYz:function aYz(){},
aYU:function aYU(){},
h4:function h4(d,e){this.a=d
this.b=e},
Iu:function Iu(){},
jF:function jF(d,e,f){this.a=d
this.b=e
this.c=f},
bsB(d,e){var x,w,v,u=null
try{x=null
switch(e){case B.kQ:x=new A.IB().d3(d)
break
case B.ik:x=new A.Kf(A.b0G()).i7(d,u)
break
case B.kR:x=new A.FI(!1).d3(d)
break
case B.kS:x=new A.XJ().i7(d,u)
break
case B.vZ:x=new A.a2P().i7(d,u)
break
default:w=A.bcS(d)
x=w==null?u:w.i7(d,u)
break}x=x
return x}catch(v){if(C.Z(v) instanceof C.If)throw C.f(new A.Iu())
else throw v}},
aYV:function aYV(){},
XS:function XS(d,e){this.a=d
this.b=e},
agn:function agn(){},
Xl:function Xl(){},
a2K:function a2K(){},
ahB:function ahB(){this.a=$},
ahC:function ahC(){this.c=this.a=$},
btU(d){var x=y._.a(d[0]),w=y.H.a(d[1])
return x.$2$inputFormat(y.D.a(d[2]),w)},
bsz(d){var x=y.z.a(d[0]),w=d[1],v=y.bT.a(d[2]),u=C.pR(d[3]),t=y.O.a(d[4]),s=u?B.V1:B.V0
return x.$5$bottomRight$original$outputFormat$shape$topLeft(new C.i(v.c,v.d),w,t,s,new C.i(v.a,v.b))},
uP:function uP(d,e){this.a=d
this.b=e},
Vr:function Vr(d,e,f,g,h,i,j,k,l,m,n,o){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.w=h
_.z=i
_.Q=j
_.as=k
_.ch=l
_.fr=m
_.fx=n
_.a=o},
ahD:function ahD(d){this.a=d},
Oe:function Oe(d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u,v,w,x,a0,a1,a2,a3,a4){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.x=j
_.y=k
_.z=l
_.Q=m
_.as=n
_.at=o
_.ax=p
_.ay=q
_.ch=r
_.CW=s
_.cx=t
_.cy=u
_.db=v
_.dx=w
_.dy=x
_.fr=a0
_.fx=a1
_.fy=a2
_.go=a3
_.a=a4},
Of:function Of(){var _=this
_.f=_.e=_.d=$
_.as=_.Q=_.z=_.y=_.x=_.w=_.r=null
_.at=1
_.c=_.a=_.ax=null},
aKf:function aKf(d){this.a=d},
aKe:function aKe(d){this.a=d},
aKd:function aKd(d,e){this.a=d
this.b=e},
aK2:function aK2(d,e){this.a=d
this.b=e},
aK1:function aK1(d){this.a=d},
aK0:function aK0(d,e,f){this.a=d
this.b=e
this.c=f},
aK3:function aK3(d){this.a=d},
aK4:function aK4(d){this.a=d},
aK5:function aK5(d){this.a=d},
aK6:function aK6(d){this.a=d},
aK7:function aK7(d){this.a=d},
aK8:function aK8(d){this.a=d},
aK9:function aK9(d){this.a=d},
aKa:function aKa(d){this.a=d},
aKb:function aKb(d){this.a=d},
aKc:function aKc(d){this.a=d},
b8O(d,e,f,g,h,i,j,k){return new A.KD(g,e,f,i,h,j,!1,d)},
zG:function zG(){},
BB:function BB(d,e,f){this.a=d
this.b=e
this.c=f},
KD:function KD(d,e,f,g,h,i,j,k){var _=this
_.e=d
_.f=e
_.r=f
_.w=g
_.x=h
_.ax=_.at=_.as=_.Q=_.z=$
_.a=i
_.b=j
_.c=k},
uO:function uO(){},
Gx:function Gx(d){this.a=d},
Gw:function Gw(d){this.a=d},
W4:function W4(d){this.a=d},
anv:function anv(d,e,f){this.a=d
this.b=e
this.c=f},
aEQ:function aEQ(d){this.a=d},
Vs:function Vs(d,e,f){this.b=d
this.c=e
this.a=f},
bve(d,e,f,g,h){return C.bN(d,!1).f0(C.fs(new A.aYv(e,h,f,g),!0,null,y.D))},
qm:function qm(d,e,f){this.a=d
this.b=e
this.c=f},
aYv:function aYv(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
uN:function uN(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.a=h},
Og:function Og(d,e){var _=this
_.d=d
_.e=$
_.f=e
_.c=_.a=null},
aKg:function aKg(d){this.a=d},
aKh:function aKh(d,e){this.a=d
this.b=e},
aKk:function aKk(d){this.a=d},
aKl:function aKl(d){this.a=d},
aKm:function aKm(d){this.a=d},
aKj:function aKj(d,e){this.a=d
this.b=e},
aKn:function aKn(d,e){this.a=d
this.b=e},
aKo:function aKo(){},
aKp:function aKp(d,e){this.a=d
this.b=e},
aKq:function aKq(d){this.a=d},
aKi:function aKi(d){this.a=d},
Ux:function Ux(d,e){this.a=d
this.b=e},
b5a(d){var x,w,v=new A.ag1()
if(!A.b_E(d))C.a0(C.aS("Not a bitmap file."))
d.d+=2
x=d.Y()
w=$.e8()
w.$flags&2&&C.h(w)
w[0]=x
x=$.hM()
d.d+=4
w[0]=d.Y()
v.b=x[0]
return v},
b_E(d){if(d.c-d.d<2)return!1
return A.aY(d,null,0).aQ()===19778},
bhK(d,e){var x,w,v,u,t=e==null?A.b5a(d):e,s=d.d,r=d.Y(),q=d.Y(),p=$.e8()
p.$flags&2&&C.h(p)
p[0]=q
q=$.hM()
x=q[0]
p[0]=d.Y()
q=q[0]
w=d.aQ()
v=d.aQ()
u=B.wX[d.Y()]
d.Y()
p[0]=d.Y()
p[0]=d.Y()
p=d.Y()
d.Y()
s=new A.ul(t,x,q,r,w,v,u,p,s)
s.Ye(d,e)
return s},
hj:function hj(d,e){this.a=d
this.b=e},
ag1:function ag1(){this.b=$},
ul:function ul(d,e,f,g,h,i,j,k,l){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.z=k
_.ay=_.ax=_.at=_.as=$
_.ch=null
_.fx=_.fr=_.dy=_.dx=_.db=_.cy=_.cx=_.CW=$
_.fy=l},
FI:function FI(d){this.a=$
this.b=null
this.c=d},
ag_:function ag_(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
ais:function ais(d){this.a=$
this.b=null
this.c=d},
ag0:function ag0(){},
ai8:function ai8(){},
ai9:function ai9(){},
Wy:function Wy(d){this.c=d},
Y2:function Y2(d,e,f,g){var _=this
_.r=d
_.w=e
_.x=f
_.b=_.a=0
_.c=g},
A6:function A6(d,e){this.a=d
this.b=e},
v5:function v5(d,e){this.a=d
this.b=e},
Wz:function Wz(){var _=this
_.w=_.r=_.f=_.d=_.c=_.b=_.a=$},
b6o(d,e,f,g){var x,w
switch(d.a){case 1:return new A.aoG(f,e)
case 2:return new A.Y4(f,g==null?1:g,e)
case 3:return new A.Y4(f,g==null?16:g,e)
case 4:x=g==null?32:g
w=new A.aoE(f,x,e)
w.alS(e,f,x)
return w
case 5:return new A.aoF(f,g==null?16:g,e)
case 6:return new A.Y2(f,g==null?32:g,!1,e)
case 7:return new A.Y2(f,g==null?32:g,!0,e)
default:throw C.f(C.aS("Invalid compression type: "+d.k(0)))}},
ll:function ll(d,e){this.a=d
this.b=e},
akV:function akV(){},
aoD:function aoD(){},
bk5(d,e,f,g){var x,w,v,u,t,s,r,q
if(e===0){if(g!==0)throw C.f(C.aS("Incomplete huffman data"))
return}x=d.d
w=d.Y()
v=d.Y()
d.d+=4
u=d.Y()
t=!0
if(w<65537)t=v>=65537
if(t)throw C.f(C.aS("Invalid huffman table size"))
d.d+=4
s=C.aT(65537,0,!1,y.p)
r=J.fJ(16384,y.X)
for(q=0;q<16384;++q)r[q]=new A.WA()
A.bk6(d,e-20,w,v,s)
if(u>8*(e-(d.d-x)))throw C.f(C.aS("Error in header for Huffman-encoded data (invalid number of bits)."))
A.bk2(s,w,v,r)
A.bk4(s,r,d,u,v,g,f)},
bk4(d,e,f,g,h,i,j){var x,w,v,u,t,s,r,q,p="Error in Huffman-encoded data (invalid code).",o=C.b([0,0],y.t),n=f.d+D.c.bc(g+7,8)
for(x=0;f.d<n;){A.b0j(o,f)
while(w=o[1],w>=14){v=e[D.c.k0(o[0],w-14)&16383]
u=v.a
if(u!==0){o[1]=w-u
x=A.b0k(v.b,h,o,f,j,x,i)}else{if(v.c==null)throw C.f(C.aS(p))
for(t=0;t<v.b;++t){s=d[v.c[t]]&63
for(;;){w=o[1]
if(!(w<s&&f.d<n))break
A.b0j(o,f)}if(w>=s){u=v.c
w-=s
if(d[u[t]]>>>6===(D.c.k0(o[0],w)&D.c.c4(1,s)-1)>>>0){o[1]=w
r=A.b0k(u[t],h,o,f,j,x,i)
x=r
break}}}if(t===v.b)throw C.f(C.aS(p))}}}q=8-g&7
o[0]=D.c.L(o[0],q)
o[1]=o[1]-q
while(w=o[1],w>0){v=e[D.c.cv(o[0],14-w)&16383]
u=v.a
if(u!==0){o[1]=w-u
x=A.b0k(v.b,h,o,f,j,x,i)}else throw C.f(C.aS(p))}if(x!==i)throw C.f(C.aS("Error in Huffman-encoded data (decoded data are shorter than expected)."))},
b0k(d,e,f,g,h,i,j){var x,w,v,u,t,s="Error in Huffman-encoded data (decoded data are longer than expected)."
if(d===e){if(f[1]<8)A.b0j(f,g)
x=f[1]-8
f[1]=x
w=D.c.k0(f[0],x)&255
if(i+w>j)throw C.f(C.aS(s))
v=h[i-1]
for(x=h.$flags|0;u=w-1,w>0;w=u,i=t){t=i+1
x&2&&C.h(h)
h[i]=v}}else{if(i<j){h.toString
t=i+1
h.$flags&2&&C.h(h)
h[i]=d}else throw C.f(C.aS(s))
i=t}return i},
bk2(d,e,f,g){var x,w,v,u,t,s,r,q,p,o,n="Error in Huffman-encoded data (invalid code table entry)."
for(x=y.t,w=y.p;e<=f;++e){v=d[e]
u=v>>>6
t=v&63
if(D.c.ev(u,t)!==0)throw C.f(C.aS(n))
if(t>14){s=g[D.c.dl(u,t-14)]
if(s.a!==0)throw C.f(C.aS(n))
v=++s.b
r=s.c
if(r!=null){v=C.aT(v,0,!1,w)
s.c=v
for(q=s.b-1,p=0;p<q;++p)v[p]=r[p]}else s.c=C.b([0],x)
s.c[s.b-1]=e}else if(t!==0){v=14-t
o=D.c.cv(u,v)
for(p=D.c.cv(1,v);p>0;--p,++o){s=g[o]
if(s.a!==0||s.c!=null)throw C.f(C.aS(n))
s.a=t
s.b=e}}}},
bk6(d,e,f,g,h){var x,w,v,u,t,s="Error in Huffman-encoded data (unexpected end of code table data).",r="Error in Huffman-encoded data (code table is longer than expected).",q=d.d,p=C.b([0,0],y.t)
for(x=g+1;f<=g;++f){if(d.d-q>e)throw C.f(C.aS(s))
w=A.b6p(6,p,d)
h[f]=w
if(w===63){if(d.d-q>e)throw C.f(C.aS(s))
v=A.b6p(8,p,d)+6
if(f+v>x)throw C.f(C.aS(r))
for(;u=v-1,v!==0;v=u,f=t){t=f+1
h[f]=0}--f}else if(w>=59){v=w-59+2
if(f+v>x)throw C.f(C.aS(r))
for(;u=v-1,v!==0;v=u,f=t){t=f+1
h[f]=0}--f}}A.bk3(h)},
bk3(d){var x,w,v,u,t,s=C.aT(59,0,!1,y.p)
for(x=0;x<65537;++x){w=d[x]
s[w]=s[w]+1}for(v=0,x=58;x>0;--x,v=u){u=v+s[x]>>>1
s[x]=v}for(x=0;x<65537;++x){t=d[x]
if(t>0){w=s[t]
s[t]=w+1
d[x]=(t|w<<6)>>>0}}},
b0j(d,e){d[0]=(d[0]<<8|e.bp())>>>0
d[1]=d[1]+8>>>0},
b6p(d,e,f){var x
while(x=e[1],x<d){e[0]=(e[0]<<8|J.q(f.a,f.d++))>>>0
e[1]=e[1]+8>>>0}x-=d
e[1]=x
return(D.c.k0(e[0],x)&D.c.c4(1,d)-1)>>>0},
WA:function WA(){this.b=this.a=0
this.c=null},
bk7(d){var x=A.bv(d,!1,null,0)
if(x.Y()!==20000630)return!1
if(x.bp()!==2)return!1
if((x.ma()&4294967289)>>>0!==0)return!1
return!0},
akX:function akX(d){var _=this
_.b=_.a=0
_.c=d
_.d=null
_.e=$},
b7k(d,e,f){var x=new A.Y3(d,C.b([],y.Q),C.r(y.N,y.n),B.uJ,e)
x.alB(d,e,f)
return x},
Hp:function Hp(){},
akY:function akY(d,e){this.a=d
this.b=e},
Y3:function Y3(d,e,f,g,h){var _=this
_.a=d
_.b=null
_.c=e
_.d=0
_.e=f
_.r=$
_.x=_.w=0
_.at=$
_.ax=g
_.ay=null
_.ch=$
_.CW=null
_.cx=0
_.cy=null
_.db=h
_.k1=_.id=_.go=_.fy=_.fx=_.fr=_.dy=_.dx=null
_.k2=$
_.k3=null},
aoE:function aoE(d,e,f){var _=this
_.r=null
_.w=d
_.x=e
_.y=$
_.z=null
_.b=_.a=0
_.c=f},
a85:function a85(){var _=this
_.f=_.e=_.d=_.c=_.b=_.a=$},
aoF:function aoF(d,e,f){var _=this
_.w=d
_.x=e
_.y=null
_.b=_.a=0
_.c=f},
aoG:function aoG(d,e){var _=this
_.r=null
_.w=d
_.b=_.a=0
_.c=e},
Y4:function Y4(d,e,f){var _=this
_.w=d
_.x=e
_.y=null
_.b=_.a=0
_.c=f},
akW:function akW(){this.a=null},
b6M(d){var x=new Uint8Array(d*3)
return new A.HS(A.bkF(d),d,null,new C.kC(x,d,3))},
bkE(d){return new A.HS(d.a,d.b,d.c,C.b8k(d.d))},
bkF(d){var x
for(x=1;x<=8;++x)if(D.c.c4(1,x)>=d)return x
return 0},
HS:function HS(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
HT:function HT(){},
Y5:function Y5(){var _=this
_.e=_.d=_.c=_.b=_.a=$
_.f=null
_.r=80
_.w=0
_.x=$},
X7:function X7(d){var _=this
_.b=_.a=0
_.e=_.c=null
_.r=d},
amN:function amN(){var _=this
_.a=null
_.e=_.d=_.c=_.b=0
_.f=null
_.r=0
_.w=null
_.y=_.x=$
_.z=null
_.Q=0
_.as=null
_.ay=_.ax=_.at=0
_.ch=null
_.dy=_.dx=_.db=_.cy=_.cx=_.CW=0},
b6X(d){var x,w,v,u,t
if(d.aQ()!==0)return null
x=d.aQ()
if(x>=3)return null
if(B.Wh[x]===B.ve)return null
w=d.aQ()
v=J.op(w,y.Y)
for(u=0;u<w;++u){J.q(d.a,d.d++)
t=J.q(d.a,d.d++)
J.q(d.a,d.d++);++d.d
d.aQ()
d.aQ()
v[u]=new A.XK(t,d.Y(),d.Y())}return new A.anQ(w,v)},
Ap:function Ap(d,e){this.a=d
this.b=e},
anQ:function anQ(d,e){this.d=d
this.e=e},
XK:function XK(d,e,f){this.b=d
this.d=e
this.e=f},
anO:function anO(d,e,f,g,h,i,j,k,l){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.z=k
_.ay=_.ax=_.at=_.as=$
_.ch=null
_.fx=_.fr=_.dy=_.dx=_.db=_.cy=_.cx=_.CW=$
_.fy=l},
XJ:function XJ(){this.b=this.a=null},
aEN:function aEN(){},
anP:function anP(){},
id:function id(d,e){this.a=d
this.b=e},
Vj:function Vj(d,e,f){this.e=d
this.f=e
this.r=f},
vr:function vr(){},
vs:function vs(d){this.a=d},
I5:function I5(d){this.a=d},
aoO:function aoO(){this.d=null},
r2:function r2(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.y=_.x=_.w=_.r=_.f=_.e=$},
b7u(){var x=C.aT(4,null,!1,y.r),w=C.b([],y.cB),v=y.l,u=J.vH(0,v)
v=J.vH(0,v)
return new A.aoP(new C.A5(C.r(y.N,y.d)),x,w,u,v,C.b([],y.h))},
aoP:function aoP(d,e,f,g,h,i){var _=this
_.b=_.a=$
_.e=_.d=_.c=null
_.r=d
_.w=e
_.x=f
_.y=g
_.z=h
_.Q=i},
aoQ:function aoQ(d,e){this.a=d
this.b=e},
DK:function DK(d){this.a=d
this.b=0},
Yh:function Yh(d,e){var _=this
_.e=_.d=_.c=_.b=null
_.r=_.f=0
_.x=_.w=$
_.y=d
_.z=e},
aoR:function aoR(){this.r=this.f=$},
Yi:function Yi(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.f=$
_.r=null
_.y=f
_.z=g
_.Q=h
_.as=i
_.at=j
_.ax=k
_.cx=_.CW=_.ch=_.ay=0
_.cy=$},
IB:function IB(){},
Bs:function Bs(d,e){this.a=d
this.b=e},
Ke:function Ke(d,e){this.a=d
this.b=e},
Kg:function Kg(){},
Y6:function Y6(d,e,f,g,h,i,j,k,l){var _=this
_.y=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k
_.x=l},
b0G(){var x=y.N
return new A.aoH(C.r(x,x),C.b([],y.af),C.b([],y.t))},
rr:function rr(d,e){this.a=d
this.b=e},
av4:function av4(){},
aoH:function aoH(d,e,f){var _=this
_.c=_.b=_.a=0
_.d=-1
_.r=_.f=0
_.z=_.x=_.w=null
_.Q=""
_.at=null
_.ax=d
_.ch=1
_.cx=e
_.cy=f},
Kf:function Kf(d){var _=this
_.a=d
_.c=_.b=0
_.d=$
_.e=0},
Bt:function Bt(d,e){this.a=d
this.b=e},
a_l:function a_l(d,e){var _=this
_.a=null
_.b=d
_.c=0
_.d=e
_.e=$
_.f=0
_.r=!1
_.w=null},
rs:function rs(d,e){this.a=d
this.b=e},
wD:function wD(d){this.b=this.a=0
this.e=d},
av5:function av5(d){this.b=this.a=null
this.c=d},
av6:function av6(){},
Kr:function Kr(d){this.a=d
this.c=$},
b8H(d){var x=new A.avy(C.r(y.p,y.a2))
x.alZ(d)
return x},
bn5(b6,b7,b8,b9,c0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4=null,b5=C.r(y.p,y.aG)
for(x=c0.length,w=0;v=c0.length,w<v;c0.length===x||(0,C.G)(c0),++w){u=c0[w]
b5.m(0,u.a,u)}if(b7===8)t=1
else t=b7===16?2:-1
s=C.dS(b4,b4,D.x,0,D.aq,b9,b4,0,v,b4,D.x,b8,!1)
if(t===-1)throw C.f(C.aS("PSD: unsupported bit depth: "+C.m(b7)))
r=b5.h(0,0)
q=b5.h(0,1)
p=b5.h(0,2)
o=b5.h(0,-1)
n=-t
for(x=s.a,x=x.gR(x),m=v>=5,l=t===1,k=v===4,j=v>=2,v=v>=4;x.q();){i=x.gK()
n+=t
switch(b6){case B.Gq:h=r.c
h===$&&C.a()
i.sa6(l?h[n]:(h[n]<<8|h[n+1])>>>8)
h=q.c
h===$&&C.a()
i.sak(l?h[n]:(h[n]<<8|h[n+1])>>>8)
h=p.c
h===$&&C.a()
i.sal(l?h[n]:(h[n]<<8|h[n+1])>>>8)
if(v){h=o.c
h===$&&C.a()
h=l?h[n]:(h[n]<<8|h[n+1])>>>8}else h=255
i.san(h)
if(i.gan()!==0){i.sa6((i.ga6()+i.gan()-255)*255/i.gan())
i.sak((i.gak()+i.gan()-255)*255/i.gan())
i.sal((i.gal()+i.gan()-255)*255/i.gan())}break
case B.Gs:h=r.c
h===$&&C.a()
h=l?h[n]:(h[n]<<8|h[n+1])>>>8
g=q.c
g===$&&C.a()
g=l?g[n]:(g[n]<<8|g[n+1])>>>8
f=p.c
f===$&&C.a()
f=l?f[n]:(f[n]<<8|f[n+1])>>>8
if(v){e=o.c
e===$&&C.a()
d=l?e[n]:(e[n]<<8|e[n+1])>>>8}else d=255
a0=((h*100>>>8)+16)/116
a1=(g-128)/500+a0
a2=a0-(f-128)/200
a3=Math.pow(a0,3)
a0=a3>0.008856?a3:(a0-0.13793103448275862)/7.787
a4=Math.pow(a1,3)
a1=a4>0.008856?a4:(a1-0.13793103448275862)/7.787
a5=Math.pow(a2,3)
a2=a5>0.008856?a5:(a2-0.13793103448275862)/7.787
a1=a1*95.047/100
a0=a0*100/100
a2=a2*108.883/100
a6=a1*3.2406+a0*-1.5372+a2*-0.4986
a7=a1*-0.9689+a0*1.8758+a2*0.0415
a8=a1*0.0557+a0*-0.204+a2*1.057
a6=a6>0.0031308?1.055*Math.pow(a6,0.4166666666666667)-0.055:12.92*a6
a7=a7>0.0031308?1.055*Math.pow(a7,0.4166666666666667)-0.055:12.92*a7
a8=a8>0.0031308?1.055*Math.pow(a8,0.4166666666666667)-0.055:12.92*a8
a9=[D.b.B(D.b.aw(a6*255,0,255)),D.b.B(D.b.aw(a7*255,0,255)),D.b.B(D.b.aw(a8*255,0,255))]
i.sa6(a9[0])
i.sak(a9[1])
i.sal(a9[2])
i.san(d)
break
case B.Gp:h=r.c
h===$&&C.a()
b0=l?h[n]:(h[n]<<8|h[n+1])>>>8
if(j){h=o.c
h===$&&C.a()
d=l?h[n]:(h[n]<<8|h[n+1])>>>8}else d=255
i.sa6(b0)
i.sak(b0)
i.sal(b0)
i.san(d)
break
case B.Gr:h=r.c
h===$&&C.a()
b1=l?h[n]:(h[n]<<8|h[n+1])>>>8
h=q.c
h===$&&C.a()
b2=l?h[n]:(h[n]<<8|h[n+1])>>>8
h=p.c
h===$&&C.a()
a0=l?h[n]:(h[n]<<8|h[n+1])>>>8
h=b5.h(0,k?-1:3).c
h===$&&C.a()
b3=l?h[n]:(h[n]<<8|h[n+1])>>>8
if(m){h=o.c
h===$&&C.a()
d=l?h[n]:(h[n]<<8|h[n+1])>>>8}else d=255
a9=A.bcA(255-b1,255-b2,255-a0,255-b3)
i.sa6(a9[0])
i.sak(a9[1])
i.sal(a9[2])
i.san(d)
break
default:throw C.f(C.aS("Unhandled color mode: "+C.m(b6)))}}return s},
lD:function lD(d,e){this.a=d
this.b=e},
avy:function avy(d){var _=this
_.b=_.a=0
_.d=_.c=null
_.e=$
_.r=_.f=null
_.x=$
_.y=null
_.z=d
_.at=_.as=$},
avx:function avx(){this.a=null},
a_B:function a_B(){},
oT:function oT(d,e,f){this.a=d
this.b=e
this.c=f},
hy:function hy(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
Ks:function Ks(){var _=this
_.Q=_.z=_.y=_.f=_.d=_.b=_.a=0},
BH:function BH(d){var _=this
_.b=0
_.c=d
_.Q=_.r=_.f=0},
a_A:function a_A(){this.y=this.b=this.a=0},
oU(d,e){return(B.l1[d>>>8]<<17|B.l1[e>>>8]<<16|B.l1[d&255]<<1|B.l1[e&255])>>>0},
kE:function kE(d){var _=this
_.a=d
_.b=0
_.c=!1
_.d=0
_.e=!1
_.f=0
_.r=!1},
avz:function avz(){this.b=this.a=null},
a2d:function a2d(d){var _=this
_.b=_.a=0
_.c=d
_.Q=_.z=_.y=_.x=_.f=_.e=0
_.as=null
_.ax=0},
it:function it(d,e){this.a=d
this.b=e},
aCW:function aCW(){this.a=null
this.b=$},
aD2:function aD2(d){this.a=d
this.c=this.b=0},
a2g:function a2g(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=null
_.f=h},
b1V(d,e,f){var x=new A.aD4(e,f,d),w=y.I
x.e=C.aT(e,null,!1,w)
x.f=C.aT(e,null,!1,w)
return x},
aD4:function aD4(d,e,f){var _=this
_.a=d
_.b=e
_.c=f
_.d=0
_.f=_.e=null
_.r=$
_.x=_.w=null
_.y=0
_.z=2
_.as=0
_.at=null},
a2h:function a2h(d,e,f,g){var _=this
_.a=d
_.c=_.b=0
_.d=e
_.r=_.f=_.e=1
_.w=f
_.x=g
_.y=!1
_.z=1
_.as=_.Q=$
_.ay=_.ax=0
_.CW=_.ch=null
_.cy=_.cx=$
_.dx=1
_.fr=_.dy=0
_.go=null
_.k2=_.k1=_.id=$},
xD:function xD(d,e){this.a=d
this.b=e},
fw:function fw(d,e){this.a=d
this.b=e},
kR:function kR(d,e){this.a=d
this.b=e},
aD5:function aD5(d){var _=this
_.b=_.a=0
_.d=null
_.f=d},
b7N(){return new A.apN(new Uint8Array(4096))},
apN:function apN(d){var _=this
_.a=9
_.d=_.c=_.b=0
_.w=_.r=_.f=_.e=$
_.x=d
_.z=_.y=$
_.Q=null
_.as=$},
aD3:function aD3(){this.a=null
this.c=$},
b2_(d,e){var x=new Int32Array(4),w=new Int32Array(4),v=new Int8Array(4),u=new Int8Array(4),t=C.aT(8,null,!1,y.ak),s=C.aT(4,null,!1,y.aZ)
return new A.aE5(d,e,new A.aEb(),new A.aEf(),new A.aE7(x,w),new A.aEh(v,u),t,s,new Uint8Array(4))},
ba5(d,e,f){if(f===0)if(d===0)return e===0?6:5
else return e===0?4:0
return f},
aE5:function aE5(d,e,f,g,h,i,j,k,l){var _=this
_.a=d
_.b=e
_.c=$
_.d=null
_.e=$
_.f=f
_.r=g
_.w=h
_.x=i
_.z=_.y=$
_.ax=_.at=_.as=_.Q=null
_.ch=_.ay=$
_.cx=_.CW=null
_.cy=$
_.db=j
_.dy=k
_.fr=null
_.fy=_.fx=$
_.go=null
_.id=l
_.p3=_.p2=_.p1=_.ok=_.k4=_.k3=_.k2=_.k1=$
_.R8=_.p4=null
_.x2=_.x1=_.to=_.ry=_.rx=_.RG=$
_.xr=null
_.y2=_.y1=0
_.aS=$
_.b_=null
_.S=_.u=$
_.T=null
_.a8=$},
aEi:function aEi(){},
ba2(d){var x=new A.Nk(d)
x.b=254
x.c=0
x.d=-8
return x},
Nk:function Nk(d){var _=this
_.a=d
_.d=_.c=_.b=$
_.e=!1},
cy(d,e,f){return D.c.hf(D.c.L(d+2*e+f+2,2),32)},
bpE(d){var x,w=C.b([A.cy(J.q(d.a,d.d+-33),J.q(d.a,d.d+-32),J.q(d.a,d.d+-31)),A.cy(J.q(d.a,d.d+-32),J.q(d.a,d.d+-31),J.q(d.a,d.d+-30)),A.cy(J.q(d.a,d.d+-31),J.q(d.a,d.d+-30),J.q(d.a,d.d+-29)),A.cy(J.q(d.a,d.d+-30),J.q(d.a,d.d+-29),J.q(d.a,d.d+-28))],y.t)
for(x=0;x<4;++x)d.rb(x*32,4,w)},
bpw(d){var x=J.q(d.a,d.d+-33),w=J.q(d.a,d.d+-1),v=J.q(d.a,d.d+31),u=J.q(d.a,d.d+63),t=J.q(d.a,d.d+95),s=A.aY(d,null,0),r=s.D5(),q=A.cy(x,w,v)
r.$flags&2&&C.h(r)
r[0]=16843009*q
s.d+=32
q=s.D5()
r=A.cy(w,v,u)
q.$flags&2&&C.h(q)
q[0]=16843009*r
s.d+=32
r=s.D5()
q=A.cy(v,u,t)
r.$flags&2&&C.h(r)
r[0]=16843009*q
s.d+=32
q=s.D5()
r=A.cy(u,t,t)
q.$flags&2&&C.h(q)
q[0]=16843009*r},
bpu(d){var x,w,v,u
for(x=4,w=0;w<4;++w)x+=J.q(d.a,d.d+(w-32))+J.q(d.a,d.d+(-1+w*32))
x=D.c.L(x,3)
for(w=0;w<4;++w){v=d.a
u=d.d+w*32
J.ma(v,u,u+4,x)}},
b20(d,e){var x,w,v,u,t,s=255-J.q(d.a,d.d+-33)
for(x=0,w=0;w<e;++w){v=s+J.q(d.a,d.d+(x-1))
for(u=0;u<e;++u){t=$.jp()[v+J.q(d.a,d.d+(-32+u))]
J.bD(d.a,d.d+(x+u),t)}x+=32}},
bpC(d){A.b20(d,4)},
bpD(d){A.b20(d,8)},
bpB(d){A.b20(d,16)},
bpA(d){var x,w=J.q(d.a,d.d+-1),v=J.q(d.a,d.d+31),u=J.q(d.a,d.d+63),t=J.q(d.a,d.d+95),s=J.q(d.a,d.d+-33),r=J.q(d.a,d.d+-32),q=J.q(d.a,d.d+-31),p=J.q(d.a,d.d+-30),o=J.q(d.a,d.d+-29)
d.m(0,96,A.cy(v,u,t))
x=A.cy(w,v,u)
d.m(0,97,x)
d.m(0,64,x)
x=A.cy(s,w,v)
d.m(0,98,x)
d.m(0,65,x)
d.m(0,32,x)
x=A.cy(r,s,w)
d.m(0,99,x)
d.m(0,66,x)
d.m(0,33,x)
d.m(0,0,x)
x=A.cy(q,r,s)
d.m(0,67,x)
d.m(0,34,x)
d.m(0,1,x)
x=A.cy(p,q,r)
d.m(0,35,x)
d.m(0,2,x)
d.m(0,3,A.cy(o,p,q))},
bpz(d){var x,w=J.q(d.a,d.d+-32),v=J.q(d.a,d.d+-31),u=J.q(d.a,d.d+-30),t=J.q(d.a,d.d+-29),s=J.q(d.a,d.d+-28),r=J.q(d.a,d.d+-27),q=J.q(d.a,d.d+-26),p=J.q(d.a,d.d+-25)
d.m(0,0,A.cy(w,v,u))
x=A.cy(v,u,t)
d.m(0,32,x)
d.m(0,1,x)
x=A.cy(u,t,s)
d.m(0,64,x)
d.m(0,33,x)
d.m(0,2,x)
x=A.cy(t,s,r)
d.m(0,96,x)
d.m(0,65,x)
d.m(0,34,x)
d.m(0,3,x)
x=A.cy(s,r,q)
d.m(0,97,x)
d.m(0,66,x)
d.m(0,35,x)
x=A.cy(r,q,p)
d.m(0,98,x)
d.m(0,67,x)
d.m(0,99,A.cy(q,p,p))},
bpG(d){var x=J.q(d.a,d.d+-1),w=J.q(d.a,d.d+31),v=J.q(d.a,d.d+63),u=J.q(d.a,d.d+-33),t=J.q(d.a,d.d+-32),s=J.q(d.a,d.d+-31),r=J.q(d.a,d.d+-30),q=J.q(d.a,d.d+-29),p=D.c.hf(D.c.L(u+t+1,1),32)
d.m(0,65,p)
d.m(0,0,p)
p=D.c.hf(D.c.L(t+s+1,1),32)
d.m(0,66,p)
d.m(0,1,p)
p=D.c.hf(D.c.L(s+r+1,1),32)
d.m(0,67,p)
d.m(0,2,p)
d.m(0,3,D.c.hf(D.c.L(r+q+1,1),32))
d.m(0,96,A.cy(v,w,x))
d.m(0,64,A.cy(w,x,u))
p=A.cy(x,u,t)
d.m(0,97,p)
d.m(0,32,p)
p=A.cy(u,t,s)
d.m(0,98,p)
d.m(0,33,p)
p=A.cy(t,s,r)
d.m(0,99,p)
d.m(0,34,p)
d.m(0,35,A.cy(s,r,q))},
bpF(d){var x,w=J.q(d.a,d.d+-32),v=J.q(d.a,d.d+-31),u=J.q(d.a,d.d+-30),t=J.q(d.a,d.d+-29),s=J.q(d.a,d.d+-28),r=J.q(d.a,d.d+-27),q=J.q(d.a,d.d+-26),p=J.q(d.a,d.d+-25)
d.m(0,0,D.c.hf(D.c.L(w+v+1,1),32))
x=D.c.hf(D.c.L(v+u+1,1),32)
d.m(0,64,x)
d.m(0,1,x)
x=D.c.hf(D.c.L(u+t+1,1),32)
d.m(0,65,x)
d.m(0,2,x)
x=D.c.hf(D.c.L(t+s+1,1),32)
d.m(0,66,x)
d.m(0,3,x)
d.m(0,32,A.cy(w,v,u))
x=A.cy(v,u,t)
d.m(0,96,x)
d.m(0,33,x)
x=A.cy(u,t,s)
d.m(0,97,x)
d.m(0,34,x)
x=A.cy(t,s,r)
d.m(0,98,x)
d.m(0,35,x)
d.m(0,67,A.cy(s,r,q))
d.m(0,99,A.cy(r,q,p))},
bpx(d){var x,w=J.q(d.a,d.d+-1),v=J.q(d.a,d.d+31),u=J.q(d.a,d.d+63),t=J.q(d.a,d.d+95)
d.m(0,0,D.c.hf(D.c.L(w+v+1,1),32))
x=D.c.hf(D.c.L(v+u+1,1),32)
d.m(0,32,x)
d.m(0,2,x)
x=D.c.hf(D.c.L(u+t+1,1),32)
d.m(0,64,x)
d.m(0,34,x)
d.m(0,1,A.cy(w,v,u))
x=A.cy(v,u,t)
d.m(0,33,x)
d.m(0,3,x)
x=A.cy(u,t,t)
d.m(0,65,x)
d.m(0,35,x)
d.m(0,99,t)
d.m(0,98,t)
d.m(0,97,t)
d.m(0,96,t)
d.m(0,66,t)
d.m(0,67,t)},
bpv(d){var x=J.q(d.a,d.d+-1),w=J.q(d.a,d.d+31),v=J.q(d.a,d.d+63),u=J.q(d.a,d.d+95),t=J.q(d.a,d.d+-33),s=J.q(d.a,d.d+-32),r=J.q(d.a,d.d+-31),q=J.q(d.a,d.d+-30),p=D.c.hf(D.c.L(x+t+1,1),32)
d.m(0,34,p)
d.m(0,0,p)
p=D.c.hf(D.c.L(w+x+1,1),32)
d.m(0,66,p)
d.m(0,32,p)
p=D.c.hf(D.c.L(v+w+1,1),32)
d.m(0,98,p)
d.m(0,64,p)
d.m(0,96,D.c.hf(D.c.L(u+v+1,1),32))
d.m(0,3,A.cy(s,r,q))
d.m(0,2,A.cy(t,s,r))
p=A.cy(x,t,s)
d.m(0,35,p)
d.m(0,1,p)
p=A.cy(w,x,t)
d.m(0,67,p)
d.m(0,33,p)
p=A.cy(v,w,x)
d.m(0,99,p)
d.m(0,65,p)
d.m(0,97,A.cy(u,v,w))},
bpR(d){var x
for(x=0;x<16;++x)d.m2(x*32,16,d,-32)},
bpP(d){var x,w,v,u,t
for(x=0,w=16;w>0;--w){v=J.q(d.a,d.d+(x-1))
u=d.a
t=d.d+x
J.ma(u,t,t+16,v)
x+=32}},
aE9(d,e){var x,w,v
for(x=0;x<16;++x){w=e.a
v=e.d+x*32
J.ma(w,v,v+16,d)}},
bpH(d){var x,w
for(x=16,w=0;w<16;++w)x+=J.q(d.a,d.d+(-1+w*32))+J.q(d.a,d.d+(w-32))
A.aE9(D.c.L(x,5),d)},
bpJ(d){var x,w
for(x=8,w=0;w<16;++w)x+=J.q(d.a,d.d+(-1+w*32))
A.aE9(D.c.L(x,4),d)},
bpI(d){var x,w
for(x=8,w=0;w<16;++w)x+=J.q(d.a,d.d+(w-32))
A.aE9(D.c.L(x,4),d)},
bpK(d){A.aE9(128,d)},
bpS(d){var x
for(x=0;x<8;++x)d.m2(x*32,8,d,-32)},
bpQ(d){var x,w,v,u,t
for(x=0,w=0;w<8;++w){v=J.q(d.a,d.d+(x-1))
u=d.a
t=d.d+x
J.ma(u,t,t+8,v)
x+=32}},
aEa(d,e){var x,w,v
for(x=0;x<8;++x){w=e.a
v=e.d+x*32
J.ma(w,v,v+8,d)}},
bpL(d){var x,w
for(x=8,w=0;w<8;++w)x+=J.q(d.a,d.d+(w-32))+J.q(d.a,d.d+(-1+w*32))
A.aEa(D.c.L(x,4),d)},
bpM(d){var x,w
for(x=4,w=0;w<8;++w)x+=J.q(d.a,d.d+(w-32))
A.aEa(D.c.L(x,3),d)},
bpN(d){var x,w
for(x=4,w=0;w<8;++w)x+=J.q(d.a,d.d+(-1+w*32))
A.aEa(D.c.L(x,3),d)},
bpO(d){A.aEa(128,d)},
tc(d,e,f,g,h){var x=e+f+g*32,w=J.q(d.a,d.d+x)+D.c.L(h,3)
if(!((w&-256)>>>0===0))w=w<0?0:255
d.m(0,x,w)},
aE8(d,e,f,g,h){A.tc(d,0,0,e,f+g)
A.tc(d,0,1,e,f+h)
A.tc(d,0,2,e,f-h)
A.tc(d,0,3,e,f-g)},
bpy(){var x,w,v,u
if(!$.ba3){for(x=-255;x<=255;++x){w=$.aez()
v=255+x
u=x<0?-x:x
w.$flags&2&&C.h(w)
w[v]=u
u=$.b_6()
w=D.c.L(w[v],1)
u.$flags&2&&C.h(u)
u[v]=w}for(x=-1020;x<=1020;++x){w=$.b_7()
if(x<-128)v=-128
else v=x>127?127:x
w.$flags&2&&C.h(w)
w[1020+x]=v}for(x=-112;x<=112;++x){w=$.b_8()
if(x<-16)v=-16
else v=x>15?15:x
w.$flags&2&&C.h(w)
w[112+x]=v}for(x=-255;x<=510;++x){w=$.jp()
if(x<0)v=0
else v=x>255?255:x
w.$flags&2&&C.h(w)
w[255+x]=v}$.ba3=!0}},
aE6:function aE6(){},
bpt(){var x,w=J.fJ(3,y.D)
for(x=0;x<3;++x)w[x]=new Uint8Array(11)
return new A.Nj(w)},
bq6(){var x,w,v,u,t=new Uint8Array(3),s=J.fJ(4,y.cm)
for(x=y.V,w=0;w<4;++w){v=J.fJ(8,x)
for(u=0;u<8;++u)v[u]=A.bpt()
s[w]=v}D.o.ic(t,0,3,255)
return new A.aEg(t,s)},
aEb:function aEb(){this.d=$},
aEf:function aEf(){this.b=null},
aEh:function aEh(d,e){var _=this
_.b=_.a=!1
_.c=!0
_.d=d
_.e=e},
Nj:function Nj(d){this.a=d},
aEg:function aEg(d,e){this.a=d
this.b=e},
aE7:function aE7(d,e){var _=this
_.a=$
_.b=null
_.d=_.c=$
_.e=d
_.f=e},
xI:function xI(){var _=this
_.b=_.a=0
_.c=!1
_.d=0},
a2G:function a2G(){this.b=this.a=0},
a2I:function a2I(d,e,f){this.a=d
this.b=e
this.c=f},
a2H:function a2H(d,e){var _=this
_.a=d
_.b=$
_.c=e
_.e=_.d=null
_.f=$},
a2J:function a2J(d,e,f){this.a=d
this.b=e
this.c=f},
b21(d,e){var x,w=C.b([],y.A),v=C.b([],y.F),u=new Uint32Array(2),t=new A.a2E(d,u)
u=t.d=J.c6(D.aU.ga1(u),0,null)
x=d.bp()
u.$flags&2&&C.h(u)
u[0]=x
x=d.bp()
u.$flags&2&&C.h(u)
u[1]=x
x=d.bp()
u.$flags&2&&C.h(u)
u[2]=x
x=d.bp()
u.$flags&2&&C.h(u)
u[3]=x
x=d.bp()
u.$flags&2&&C.h(u)
u[4]=x
x=d.bp()
u.$flags&2&&C.h(u)
u[5]=x
x=d.bp()
u.$flags&2&&C.h(u)
u[6]=x
x=d.bp()
u.$flags&2&&C.h(u)
u[7]=x
return new A.Nl(t,e,w,v)},
td(d,e){return D.c.L(d+D.c.c4(1,e)-1,e)},
Nl:function Nl(d,e,f,g){var _=this
_.b=d
_.c=e
_.d=null
_.r=_.f=_.e=0
_.w=null
_.z=_.y=_.x=0
_.Q=null
_.as=0
_.at=f
_.ax=g
_.ay=0
_.ch=null
_.CW=$
_.db=_.cy=_.cx=null},
Y7:function Y7(d,e,f,g){var _=this
_.b=d
_.c=e
_.d=null
_.r=_.f=_.e=0
_.w=null
_.z=_.y=_.x=0
_.Q=null
_.as=0
_.at=f
_.ax=g
_.ay=0
_.ch=null
_.CW=$
_.db=_.cy=_.cx=null},
a2E:function a2E(d,e){var _=this
_.a=0
_.b=d
_.c=e
_.d=$},
aEc:function aEc(d,e){this.a=d
this.b=e},
aEd(d,e,f){var x=d[e]
d.$flags&2&&C.h(d)
d[e]=(((x&4278255360)>>>0)+((f&4278255360)>>>0)&4278255360|(x&16711935)+(f&16711935)&16711935)>>>0},
ps(d,e){return((d^e)>>>1&2139062143)+((d&e)>>>0)},
xK(d){if(d<0)return 0
if(d>255)return 255
return d},
aEe(d,e,f){return Math.abs(e-f)-Math.abs(d-f)},
bpT(d,e,f){return 4278190080},
bpU(d,e,f){return e},
bpZ(d,e,f){return d[f]},
bq_(d,e,f){return d[f+1]},
bq0(d,e,f){return d[f-1]},
bq1(d,e,f){var x=d[f]
return A.ps(A.ps(e,d[f+1]),x)},
bq2(d,e,f){return A.ps(e,d[f-1])},
bq3(d,e,f){return A.ps(e,d[f])},
bq4(d,e,f){return A.ps(d[f-1],d[f])},
bq5(d,e,f){return A.ps(d[f],d[f+1])},
bpV(d,e,f){var x=d[f-1],w=d[f],v=d[f+1]
return A.ps(A.ps(e,x),A.ps(w,v))},
bpW(d,e,f){var x=d[f],w=d[f-1]
return A.aEe(x>>>24,e>>>24,w>>>24)+A.aEe(x>>>16&255,e>>>16&255,w>>>16&255)+A.aEe(x>>>8&255,e>>>8&255,w>>>8&255)+A.aEe(x&255,e&255,w&255)<=0?x:e},
bpX(d,e,f){var x=d[f],w=d[f-1]
return(A.xK((e>>>24)+(x>>>24)-(w>>>24))<<24|A.xK((e>>>16&255)+(x>>>16&255)-(w>>>16&255))<<16|A.xK((e>>>8&255)+(x>>>8&255)-(w>>>8&255))<<8|A.xK((e&255)+(x&255)-(w&255)))>>>0},
bpY(d,e,f){var x,w,v,u=d[f],t=d[f-1],s=A.ps(e,u)
u=s>>>24
x=s>>>16&255
w=s>>>8&255
v=s>>>0&255
return(A.xK(u+D.c.bc(u-(t>>>24),2))<<24|A.xK(x+D.c.bc(x-(t>>>16&255),2))<<16|A.xK(w+D.c.bc(w-(t>>>8&255),2))<<8|A.xK(v+D.c.bc(v-(t&255),2)))>>>0},
xJ:function xJ(d,e){this.a=d
this.b=e},
a2F:function a2F(d){var _=this
_.a=d
_.c=_.b=0
_.d=null
_.e=0},
aEF:function aEF(d,e,f){var _=this
_.a=d
_.b=e
_.c=f
_.f=_.e=_.d=0
_.r=1
_.w=!1
_.x=$
_.y=!1},
Nq:function Nq(){},
Y8:function Y8(d,e,f,g){var _=this
_.a=d
_.b=e
_.d=f
_.e=g
_.f=$
_.r=1
_.x=_.w=$},
b6W(){var x=new Uint8Array(128),w=new Int16Array(128)
x=new A.Xq(x,w,new Int16Array(128))
x.OQ(0)
return x},
bkK(){var x,w=J.fJ(5,y.x)
for(x=0;x<5;++x)w[x]=A.b6W()
return new A.HY(w)},
Xq:function Xq(d,e,f){var _=this
_.a=d
_.b=e
_.c=f
_.d=$
_.f=_.e=0},
HY:function HY(d){this.a=d},
D4:function D4(d,e){this.a=d
this.b=e},
a2Q:function a2Q(d,e){var _=this
_.b=_.a=0
_.e=_.d=!1
_.f=d
_.w=""
_.z=e
_.as=0
_.at=null
_.ch=_.ay=0},
Y9:function Y9(d,e){var _=this
_.b=_.a=0
_.e=_.d=!1
_.f=d
_.w=""
_.z=e
_.as=0
_.at=null
_.ch=_.ay=0},
a2P:function a2P(){this.b=this.a=null},
bkZ(d){return new A.I6(d.a,d.b,D.o.ir(d.c,0))},
anN:function anN(d,e){this.a=d
this.b=e},
I6:function I6(d,e,f){this.a=d
this.b=e
this.c=f},
bv(d,e,f,g){return new A.hs(d,g,f==null?J.bZ(d):g+f,g,e)},
aY(d,e,f){var x=d.a,w=d.d+f,v=e==null?d.c:w+e
return new A.hs(x,d.b,v,w,d.e)},
hs:function hs(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
atU:function atU(d){var _=this
_.a=$
_.b=10
_.c=16
_.d=3
_.f=_.e=$
_.r=null
_.Q=_.z=_.y=_.x=_.w=$
_.as=d
_.ax=_.at=$},
avA:function avA(){},
bpl(d){throw C.f(C.bP("Uint64List not supported on the web."))},
bki(d){return d.Rf(0,0,null)},
bvN(d){var x,w,v,u,t,s=d.length
for(x=1,w=0,v=0;s>0;){u=3800>s?s:3800
s-=u
for(;--u,u>=0;v=t){t=v+1
x+=d[v]&255
w+=x}x=D.c.b5(x,65521)
w=D.c.b5(w,65521)}return(w<<16|x)>>>0},
nu(d,e){var x,w,v=J.b2(d),u=v.gC(d)
e^=4294967295
for(x=0;u>=8;){w=x+1
e=B.dR[(e^v.h(d,x))&255]^e>>>8
x=w+1
e=B.dR[(e^v.h(d,w))&255]^e>>>8
w=x+1
e=B.dR[(e^v.h(d,x))&255]^e>>>8
x=w+1
e=B.dR[(e^v.h(d,w))&255]^e>>>8
w=x+1
e=B.dR[(e^v.h(d,x))&255]^e>>>8
x=w+1
e=B.dR[(e^v.h(d,w))&255]^e>>>8
w=x+1
e=B.dR[(e^v.h(d,x))&255]^e>>>8
x=w+1
e=B.dR[(e^v.h(d,w))&255]^e>>>8
u-=8}if(u>0)do{w=x+1
e=B.dR[(e^v.h(d,x))&255]^e>>>8
if(--u,u>0){x=w
continue}else break}while(!0)
return(e^4294967295)>>>0},
b3a(d,e,f,g,h,i,j,k,l,m,n){var x,w,v,u,t,s,r,q
if(m==null)m=0
if(n==null)n=0
if(l==null)l=e.gbJ()
if(k==null)k=e.gaG()
if(h==null)h=d.gbJ()<e.gbJ()?d.gbJ():e.gbJ()
if(g==null)g=d.gaG()<e.gaG()?d.gaG():e.gaG()
x=f===B.mN
if(!x&&d.glc())d=d.AW(d.giI())
w=k/g
v=l/h
u=y.p
t=J.fJ(g,u)
for(s=0;s<g;++s)t[s]=n+D.b.B(s*w)
r=J.fJ(h,u)
for(q=0;q<h;++q)r[q]=m+D.b.B(q*v)
if(x)A.bsG(e,d,i,j,h,g,r,t,null,D.tm)
else A.bsq(e,d,i,j,h,g,r,t,f,!1,null,D.tm)
return d},
bsG(d,e,f,g,h,i,j,k,l,m){var x,w,v,u,t,s,r
for(x=null,w=0;w<i;++w)for(v=g+w,u=0;u<h;++u){t=j[u]
s=k[w]
r=d.a
x=r==null?null:r.dj(t,s,x)
if(x==null)x=new C.dU()
e.pU(f+u,v,x)}},
bsq(d,e,f,g,h,i,j,k,l,m,n,o){var x,w,v,u,t,s,r
for(x=null,w=0;w<i;++w)for(v=g+w,u=0;u<h;++u){t=j[u]
s=k[w]
r=d.a
x=r==null?null:r.dj(t,s,x)
if(x==null)x=new C.dU()
A.bvr(e,f+u,v,x,l,!1,n,o)}},
bvr(a4,a5,a6,a7,a8,a9,b0,b1){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3
if(!a4.abr(a5,a6))return a4
if(a8===B.mN||a4.glc())if(a4.abr(a5,a6)){a4.Wb(a5,a6).ep(a7)
return a4}x=a7.gem()
w=a7.gef()
v=a7.gek()
u=a7.gC(a7)<4?1:a7.gex()
if(u===0)return a4
t=a4.Wb(a5,a6)
s=t.gem()
r=t.gef()
q=t.gek()
p=t.gex()
switch(a8.a){case 0:return a4
case 1:break
case 2:x=Math.max(s,x)
w=Math.max(r,w)
v=Math.max(q,v)
break
case 3:x=1-(1-x)*(1-s)
w=1-(1-w)*(1-r)
v=1-(1-v)*(1-q)
break
case 4:o=u*p
n=1-p
m=1-u
l=x*n+s*m
k=w*n+r*m
j=v*n+q*m
m=D.b.aw(u,0.01,1)
n=u<0
i=n?0:1
h=D.b.aw(x/m*i,0,0.99)
i=D.b.aw(u,0.01,1)
m=n?0:1
g=D.b.aw(w/i*m,0,0.99)
m=D.b.aw(u,0.01,1)
n=n?0:1
f=D.b.aw(v/m*n,0,0.99)
n=s*u
m=r*u
i=q*u
e=o<x*p+n?0:1
d=o<w*p+m?0:1
a0=o<v*p+i?0:1
x=(o+l)*(1-e)+(n/(1-h)+l)*e
w=(o+k)*(1-d)+(m/(1-g)+k)*d
v=(o+j)*(1-a0)+(i/(1-f)+j)*a0
break
case 5:x=s+x
w=r+w
v=q+v
break
case 6:x=Math.min(s,x)
w=Math.min(r,w)
v=Math.min(q,v)
break
case 7:x=s*x
w=r*w
v=q*v
break
case 8:x=x!==0?1-(1-s)/x:0
w=w!==0?1-(1-r)/w:0
v=v!==0?1-(1-q)/v:0
break
case 9:n=1-p
m=1-u
i=x*n
a1=s*m
x=2*s<p?2*x*s+i+a1:u*p-2*(p-s)*(u-x)+i+a1
i=w*n
a1=r*m
w=2*r<p?2*w*r+i+a1:u*p-2*(p-r)*(u-w)+i+a1
n=v*n
m=q*m
v=2*q<p?2*v*q+n+m:u*p-2*(p-q)*(u-v)+n+m
break
case 10:n=p===0
if(n)x=0
else{m=s/p
x=s*(u*m+2*x*(1-m))+x*(1-p)+s*(1-u)}if(n)w=0
else{m=r/p
w=r*(u*m+2*w*(1-m))+w*(1-p)+r*(1-u)}if(n)v=0
else{n=q/p
v=q*(u*n+2*v*(1-n))+v*(1-p)+q*(1-u)}break
case 11:n=2*x
m=1-p
i=1-u
a1=x*m
a2=s*i
x=n<u?n*s+a1+a2:u*p-2*(p-s)*(u-x)+a1+a2
n=2*w
a1=w*m
a2=r*i
w=n<u?n*r+a1+a2:u*p-2*(p-r)*(u-w)+a1+a2
n=2*v
m=v*m
i=q*i
v=n<u?n*q+m+i:u*p-2*(p-q)*(u-v)+m+i
break
case 12:x=Math.abs(x-s)
w=Math.abs(w-r)
v=Math.abs(v-q)
break
case 13:x=s-x
w=r-w
v=q-v
break
case 14:x=x!==0?s/x:0
w=w!==0?r/w:0
v=v!==0?q/v:0
break}a3=1-u
t.sem(x*u+s*p*a3)
t.sef(w*u+r*p*a3)
t.sek(v*u+q*p*a3)
t.sex(u+p*a3)
return a4},
bvy(d,e,f,g,h,i,j){var x,w=D.b.aw(Math.min(g,h),0,d.gbJ()-1),v=D.b.aw(Math.min(i,j),0,d.gaG()-1),u=D.b.aw(Math.max(g,h),0,d.gbJ()-1),t=D.b.aw(Math.max(i,j),0,d.gaG()-1),s=d.a.lr(0,w,v,u-w+1,t-v+1)
for(x=s.a;s.q();)x.ep(f)
return d},
b6n(d){var x=new C.A5(C.r(y.N,y.d))
x.m9(d)
return x},
bk8(a4,a5,a6,a7,a8,a9,b0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2=b0<16384,a3=a6>a8?a8:a6
for(x=1;x<=a3;)x=x<<1>>>0
x=x>>>1
w=x>>>1
v=C.b([0,0],y.t)
for(u=a4.$flags|0,t=x,x=w;x>=1;t=x,x=w){s=a5+a9*(a8-t)
r=a9*x
q=a9*t
p=a7*x
o=a7*t
for(n=(a6&x)>>>0!==0,m=a7*(a6-t),l=a5;l<=s;l+=q){k=l+m
for(j=l;j<=k;j+=o){i=j+p
h=j+r
g=h+p
if(a2){A.Hq(a4[j],a4[h],v)
f=v[0]
e=v[1]
A.Hq(a4[i],a4[g],v)
d=v[0]
a0=v[1]
A.Hq(f,d,v)
a1=v[0]
u&2&&C.h(a4)
a4[j]=a1
a4[i]=v[1]
A.Hq(e,a0,v)
a4[h]=v[0]
a4[g]=v[1]}else{A.Hr(a4[j],a4[h],v)
f=v[0]
e=v[1]
A.Hr(a4[i],a4[g],v)
d=v[0]
a0=v[1]
A.Hr(f,d,v)
a1=v[0]
u&2&&C.h(a4)
a4[j]=a1
a4[i]=v[1]
A.Hr(e,a0,v)
a4[h]=v[0]
a4[g]=v[1]}}if(n){h=j+r
if(a2){A.Hq(a4[j],a4[h],v)
f=v[0]
a1=v[1]
u&2&&C.h(a4)
a4[h]=a1}else{A.Hr(a4[j],a4[h],v)
f=v[0]
a1=v[1]
u&2&&C.h(a4)
a4[h]=a1}u&2&&C.h(a4)
a4[j]=f}}if((a8&x)>>>0!==0){k=l+m
for(j=l;j<=k;j+=o){i=j+p
if(a2){A.Hq(a4[j],a4[i],v)
f=v[0]
n=v[1]
u&2&&C.h(a4)
a4[i]=n}else{A.Hr(a4[j],a4[i],v)
f=v[0]
n=v[1]
u&2&&C.h(a4)
a4[i]=n}u&2&&C.h(a4)
a4[j]=f}}w=x>>>1}},
Hq(d,e,f){var x,w,v,u,t=$.k8()
t.$flags&2&&C.h(t)
t[0]=d
x=$.lb()
w=x[0]
t[0]=e
v=x[0]
u=w+(v&1)+D.c.L(v,1)
f[0]=u
f[1]=u-v},
Hr(d,e,f){var x=d-D.c.L(e,1)&65535
f[1]=x
f[0]=e+x-32768&65535},
bvz(d){var x=A.bcS(d)
if(x==null)return B.vY
return x.gb9()},
bcS(d){var x,w,v,u,t,s,r,q,p,o,n=null
if(A.b7u().aUT(d))return new A.IB()
x=new A.Kf(A.b0G())
if(x.xv(d))return x
w=new A.amN()
w.f=A.bv(d,!1,n,0)
w.a=new A.X7(C.b([],y.b))
if(w.a0B())return w
v=new A.a2P()
if(v.xv(d))return v
u=new A.aD3()
if(u.a3v(A.bv(d,!1,n,0))!=null)return u
if(A.b8H(d).c===943870035)return new A.avx()
if(A.bk7(d))return new A.akW()
if(A.b_E(A.bv(d,!1,n,0)))return new A.FI(!1)
t=new A.aCW()
s=A.bv(d,!1,n,0)
r=t.a=new A.a2d(B.m2)
r.m9(s)
if(r.abS())return t
q=new A.XJ()
r=A.bv(d,!1,n,0)
q.a=r
r=A.b6X(r)
q.b=r
if(r!=null)return q
p=new A.avz()
if(p.k5(d)!=null)return p
o=new A.av5(C.b([],y.s))
if(o.xv(d))return o
return n},
bcP(d,e,f,g){return new A.a_l(e,f).Ir(d,!1)},
bvs(d){return new A.ag0().l7(d)},
bcN(d,e){return new A.anP().Ir(d,!1)},
bwE(a3,a4,a5,a6){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2
if($.b2L==null){x=$.b2L=new Uint8Array(768)
for(w=-256;w<0;++w)x[256+w]=0
for(w=0;w<256;++w)x[256+w]=w
for(w=256;w<512;++w)x[256+w]=255}for(x=a6.$flags|0,w=0;w<64;++w){v=a4[w]
u=a3[w]
x&2&&C.h(a6)
a6[w]=v*u}for(t=0,w=0;w<8;++w,t+=8){v=1+t
u=a6[v]
if(u===0&&a6[2+t]===0&&a6[3+t]===0&&a6[4+t]===0&&a6[5+t]===0&&a6[6+t]===0&&a6[7+t]===0){v=D.c.L(5793*a6[t]+512,10)
s=(v&2147483647)-((v&2147483648)>>>0)
x&2&&C.h(a6)
a6[t]=s
a6[t+1]=s
a6[t+2]=s
a6[t+3]=s
a6[t+4]=s
a6[t+5]=s
a6[t+6]=s
a6[t+7]=s
continue}r=D.c.L(5793*a6[t]+128,8)
q=(r&2147483647)-((r&2147483648)>>>0)
r=4+t
p=D.c.L(5793*a6[r]+128,8)
o=(p&2147483647)-((p&2147483648)>>>0)
p=2+t
n=a6[p]
m=6+t
l=a6[m]
k=7+t
j=a6[k]
i=D.c.L(2896*(u-j)+128,8)
h=(i&2147483647)-((i&2147483648)>>>0)
j=D.c.L(2896*(u+j)+128,8)
g=(j&2147483647)-((j&2147483648)>>>0)
j=3+t
u=a6[j]<<4
f=(u&2147483647)-((u&2147483648)>>>0)
u=5+t
i=a6[u]<<4
e=(i&2147483647)-((i&2147483648)>>>0)
i=D.c.L(q-o+1,1)
s=(i&2147483647)-((i&2147483648)>>>0)
i=D.c.L(q+o+1,1)
q=(i&2147483647)-((i&2147483648)>>>0)
i=D.c.L(n*3784+l*1567+128,8)
i=(i&2147483647)-((i&2147483648)>>>0)
d=D.c.L(n*1567-l*3784+128,8)
n=(d&2147483647)-((d&2147483648)>>>0)
d=D.c.L(h-e+1,1)
d=(d&2147483647)-((d&2147483648)>>>0)
a0=D.c.L(h+e+1,1)
h=(a0&2147483647)-((a0&2147483648)>>>0)
a0=D.c.L(g+f+1,1)
a0=(a0&2147483647)-((a0&2147483648)>>>0)
a1=D.c.L(g-f+1,1)
f=(a1&2147483647)-((a1&2147483648)>>>0)
a1=D.c.L(q-i+1,1)
a1=(a1&2147483647)-((a1&2147483648)>>>0)
i=D.c.L(q+i+1,1)
q=(i&2147483647)-((i&2147483648)>>>0)
i=D.c.L(s-n+1,1)
i=(i&2147483647)-((i&2147483648)>>>0)
a2=D.c.L(s+n+1,1)
o=(a2&2147483647)-((a2&2147483648)>>>0)
a2=D.c.L(h*2276+a0*3406+2048,12)
s=(a2&2147483647)-((a2&2147483648)>>>0)
a0=D.c.L(h*3406-a0*2276+2048,12)
h=(a0&2147483647)-((a0&2147483648)>>>0)
a0=D.c.L(f*799+d*4017+2048,12)
a0=(a0&2147483647)-((a0&2147483648)>>>0)
d=D.c.L(f*4017-d*799+2048,12)
f=(d&2147483647)-((d&2147483648)>>>0)
x&2&&C.h(a6)
a6[t]=q+s
a6[k]=q-s
a6[v]=o+a0
a6[m]=o-a0
a6[p]=i+f
a6[u]=i-f
a6[j]=a1+h
a6[r]=a1-h}for(w=0;w<8;++w){v=8+w
u=a6[v]
if(u===0&&a6[16+w]===0&&a6[24+w]===0&&a6[32+w]===0&&a6[40+w]===0&&a6[48+w]===0&&a6[56+w]===0){u=D.c.L(5793*a6[w]+8192,14)
s=(u&2147483647)-((u&2147483648)>>>0)
x&2&&C.h(a6)
a6[w]=s
a6[v]=s
a6[16+w]=s
a6[24+w]=s
a6[32+w]=s
a6[40+w]=s
a6[48+w]=s
a6[56+w]=s
continue}r=D.c.L(5793*a6[w]+2048,12)
q=(r&2147483647)-((r&2147483648)>>>0)
r=32+w
p=D.c.L(5793*a6[r]+2048,12)
o=(p&2147483647)-((p&2147483648)>>>0)
p=16+w
n=a6[p]
m=48+w
l=a6[m]
k=56+w
j=a6[k]
i=D.c.L(2896*(u-j)+2048,12)
h=(i&2147483647)-((i&2147483648)>>>0)
j=D.c.L(2896*(u+j)+2048,12)
g=(j&2147483647)-((j&2147483648)>>>0)
j=24+w
f=a6[j]
u=40+w
e=a6[u]
i=D.c.L(q-o+1,1)
s=(i&2147483647)-((i&2147483648)>>>0)
i=D.c.L(q+o+1,1)
q=(i&2147483647)-((i&2147483648)>>>0)
i=D.c.L(n*3784+l*1567+2048,12)
i=(i&2147483647)-((i&2147483648)>>>0)
d=D.c.L(n*1567-l*3784+2048,12)
n=(d&2147483647)-((d&2147483648)>>>0)
d=D.c.L(h-e+1,1)
d=(d&2147483647)-((d&2147483648)>>>0)
a0=D.c.L(h+e+1,1)
h=(a0&2147483647)-((a0&2147483648)>>>0)
a0=D.c.L(g+f+1,1)
a0=(a0&2147483647)-((a0&2147483648)>>>0)
a1=D.c.L(g-f+1,1)
f=(a1&2147483647)-((a1&2147483648)>>>0)
a1=D.c.L(q-i+1,1)
a1=(a1&2147483647)-((a1&2147483648)>>>0)
i=D.c.L(q+i+1,1)
q=(i&2147483647)-((i&2147483648)>>>0)
i=D.c.L(s-n+1,1)
i=(i&2147483647)-((i&2147483648)>>>0)
a2=D.c.L(s+n+1,1)
o=(a2&2147483647)-((a2&2147483648)>>>0)
a2=D.c.L(h*2276+a0*3406+2048,12)
s=(a2&2147483647)-((a2&2147483648)>>>0)
a0=D.c.L(h*3406-a0*2276+2048,12)
h=(a0&2147483647)-((a0&2147483648)>>>0)
a0=D.c.L(f*799+d*4017+2048,12)
a0=(a0&2147483647)-((a0&2147483648)>>>0)
d=D.c.L(f*4017-d*799+2048,12)
f=(d&2147483647)-((d&2147483648)>>>0)
x&2&&C.h(a6)
a6[w]=q+s
a6[k]=q-s
a6[v]=o+a0
a6[m]=o-a0
a6[p]=i+f
a6[u]=i-f
a6[j]=a1+h
a6[r]=a1-h}for(x=$.b2L,v=a5.$flags|0,w=0;w<64;++w){x.toString
u=D.c.L(a6[w]+8,4)
u=x[384+((u&2147483647)-((u&2147483648)>>>0))]
v&2&&C.h(a5)
a5[w]=u}},
bvP(d9){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3,d4,d5,d6=null,d7="ifd0",d8=d9.r
if(d8.h(0,d7).a.aA(274)){x=d8.h(0,d7).gmQ()
x.toString
w=x}else w=0
x=d9.d
v=x.e
v.toString
x=x.d
x.toString
u=w>=5&&w<=8
if(u)t=x
else t=v
if(u)s=v
else s=x
r=C.dS(d6,d6,D.x,0,D.aq,s,d6,0,3,d6,D.x,t,!1)
r.e=C.Wu(d8)
r.gSO().h(0,d7).a.H(0,274)
q=x-1
p=v-1
d8=d9.Q
switch(d8.length){case 1:o=d8[0]
n=o.e
m=o.f
l=o.r
d8=w===8
x=w===7
v=w===6
k=w===5
j=w===4
i=w===3
h=w===2
g=0
for(;;){f=d9.d.d
f.toString
if(!(g<f))break
e=n[D.c.ev(g,l)]
f=q-g
d=0
for(;;){a0=d9.d.e
a0.toString
if(!(d<a0))break
a1=e[D.c.ev(d,m)]
if(h){a0=r.a
if(a0!=null)a0.cE(p-d,g,a1,a1,a1)}else if(i){a0=r.a
if(a0!=null)a0.cE(p-d,f,a1,a1,a1)}else if(j){a0=r.a
if(a0!=null)a0.cE(d,f,a1,a1,a1)}else if(k){a0=r.a
if(a0!=null)a0.cE(g,d,a1,a1,a1)}else if(v){a0=r.a
if(a0!=null)a0.cE(f,d,a1,a1,a1)}else if(x){a0=r.a
if(a0!=null)a0.cE(f,p-d,a1,a1,a1)}else{a0=r.a
if(d8){if(a0!=null)a0.cE(g,p-d,a1,a1,a1)}else if(a0!=null)a0.cE(d,g,a1,a1,a1)}++d}++g}break
case 3:o=d8[0]
a2=d8[1]
a3=d8[2]
a4=o.e
a5=a2.e
a6=a3.e
m=o.f
l=o.r
a7=a2.f
a8=a2.r
a9=a3.f
b0=a3.r
d8=w===8
x=w===7
v=w===6
k=w===5
j=w===4
i=w===3
h=w===2
g=0
for(;;){f=d9.d.d
f.toString
if(!(g<f))break
b1=D.c.ev(g,l)
b2=D.c.ev(g,a8)
b3=D.c.ev(g,b0)
e=a4[b1]
b4=a5[b2]
b5=a6[b3]
f=q-g
d=0
for(;;){a0=d9.d.e
a0.toString
if(!(d<a0))break
b6=D.c.ev(d,m)
b7=D.c.ev(d,a7)
b8=D.c.ev(d,a9)
a1=e[b6]<<8>>>0
b9=b4[b7]-128
c0=b5[b8]-128
a0=D.c.L(a1+359*c0+128,8)
c1=D.c.aw((a0&2147483647)-((a0&2147483648)>>>0),0,255)
a0=D.c.L(a1-88*b9-183*c0+128,8)
c2=D.c.aw((a0&2147483647)-((a0&2147483648)>>>0),0,255)
a0=D.c.L(a1+454*b9+128,8)
c3=D.c.aw((a0&2147483647)-((a0&2147483648)>>>0),0,255)
if(h){a0=r.a
if(a0!=null)a0.cE(p-d,g,c1,c2,c3)}else if(i){a0=r.a
if(a0!=null)a0.cE(p-d,f,c1,c2,c3)}else if(j){a0=r.a
if(a0!=null)a0.cE(d,f,c1,c2,c3)}else if(k){a0=r.a
if(a0!=null)a0.cE(g,d,c1,c2,c3)}else if(v){a0=r.a
if(a0!=null)a0.cE(f,d,c1,c2,c3)}else if(x){a0=r.a
if(a0!=null)a0.cE(f,p-d,c1,c2,c3)}else{a0=r.a
if(d8){if(a0!=null)a0.cE(g,p-d,c1,c2,c3)}else if(a0!=null)a0.cE(d,g,c1,c2,c3)}++d}++g}break
case 4:x=d9.c
if(x==null)throw C.f(C.aS("Unsupported color mode (4 components)"))
x=x.d===0
o=d8[0]
a2=d8[1]
a3=d8[2]
c4=d8[3]
a4=o.e
a5=a2.e
a6=a3.e
c5=c4.e
m=o.f
l=o.r
a7=a2.f
a8=a2.r
a9=a3.f
b0=a3.r
c6=c4.f
c7=c4.r
d8=w===8
v=w===7
k=w===6
j=w===5
i=w===4
h=w===3
f=w===2
g=0
for(;;){a0=d9.d.d
a0.toString
if(!(g<a0))break
b1=D.c.ev(g,l)
b2=D.c.ev(g,a8)
b3=D.c.ev(g,b0)
c8=D.c.ev(g,c7)
e=a4[b1]
b4=a5[b2]
b5=a6[b3]
c9=c5[c8]
a0=q-g
d=0
for(;;){d0=d9.d.e
d0.toString
if(!(d<d0))break
b6=D.c.ev(d,m)
b7=D.c.ev(d,a7)
b8=D.c.ev(d,a9)
d1=D.c.ev(d,c6)
if(x){d2=e[b6]
d3=b4[b7]
a1=b5[b8]
d4=c9[d1]}else{a1=e[b6]
b9=b4[b7]
c0=b5[b8]
d4=c9[d1]
d0=c0-128
d2=255-D.c.aw(D.b.B(a1+1.402*d0),0,255)
d5=b9-128
d3=255-D.b.B(D.b.aw(a1-0.3441363*d5-0.71413636*d0,0,255))
a1=255-D.c.aw(D.b.B(a1+1.772*d5),0,255)}d0=D.c.L(d2*d4,8)
c1=(d0&2147483647)-((d0&2147483648)>>>0)
d0=D.c.L(d3*d4,8)
c2=(d0&2147483647)-((d0&2147483648)>>>0)
d0=D.c.L(a1*d4,8)
c3=(d0&2147483647)-((d0&2147483648)>>>0)
if(f){d0=r.a
if(d0!=null)d0.cE(p-d,g,c1,c2,c3)}else if(h){d0=r.a
if(d0!=null)d0.cE(p-d,a0,c1,c2,c3)}else if(i){d0=r.a
if(d0!=null)d0.cE(d,a0,c1,c2,c3)}else if(j){d0=r.a
if(d0!=null)d0.cE(g,d,c1,c2,c3)}else if(k){d0=r.a
if(d0!=null)d0.cE(a0,d,c1,c2,c3)}else if(v){d0=r.a
if(d0!=null)d0.cE(a0,p-d,c1,c2,c3)}else{d0=r.a
if(d8){if(d0!=null)d0.cE(g,p-d,c1,c2,c3)}else if(d0!=null)d0.cE(d,g,c1,c2,c3)}++d}++g}break
default:throw C.f(C.aS("Unsupported color mode"))}return r},
bqh(d,e,f,g,h,i){A.bqe(i,d,e,f,g,h,!0,i)},
bqi(d,e,f,g,h,i){A.bqf(i,d,e,f,g,h,!0,i)},
bqg(d,e,f,g,h,i){A.bqd(i,d,e,f,g,h,!0,i)},
D3(d,e,f,g,h){var x,w,v
for(x=0;x<g;++x){w=J.q(d.a,d.d+x)
v=J.q(e.a,e.d+x)
J.bD(f.a,f.d+x,w+v)}},
bqe(d,e,f,g,h,i,j,k){var x,w,v=null,u=h*g,t=h+i,s=A.bv(d,!1,v,u),r=A.bv(d,!1,v,u),q=A.aY(r,v,0)
if(h===0){r.m(0,0,J.q(s.a,s.d))
A.D3(A.aY(s,v,1),q,A.aY(r,v,1),e-1,!0)
q.d+=g
s.d+=g
r.d+=g
h=1}for(x=-g,w=e-1;h<t;){A.D3(s,A.aY(q,v,x),r,1,!0)
A.D3(A.aY(s,v,1),q,A.aY(r,v,1),w,!0);++h
q.d+=g
s.d+=g
r.d+=g}},
bqf(d,e,f,g,h,i,j,k){var x=null,w=h*g,v=h+i,u=A.bv(d,!1,x,w),t=A.bv(k,!1,x,w),s=A.aY(t,x,0)
if(h===0){t.m(0,0,J.q(u.a,u.d))
A.D3(A.aY(u,x,1),s,A.aY(t,x,1),e-1,!0)
u.d+=g
t.d+=g
h=1}else s.d-=g
while(h<v){A.D3(u,s,t,e,!0);++h
s.d+=g
u.d+=g
t.d+=g}},
bqd(d,e,f,g,h,i,j,k){var x,w,v,u,t,s=null,r=h*g,q=h+i,p=A.bv(d,!1,s,r),o=A.bv(k,!1,s,r),n=A.aY(o,s,0)
if(h===0){o.m(0,0,J.q(p.a,p.d))
A.D3(A.aY(p,s,1),n,A.aY(o,s,1),e-1,!0)
n.d+=g
p.d+=g
o.d+=g
h=1}for(x=-g;h<q;){A.D3(p,A.aY(n,s,x),o,1,!0)
for(w=1;w<e;++w){v=w-g
u=J.q(n.a,n.d+(w-1))+J.q(n.a,n.d+v)-J.q(n.a,n.d+(v-1))
if((u&4294967040)>>>0===0)t=u
else t=u<0?0:255
v=J.q(p.a,p.d+w)
J.bD(o.a,o.d+w,v+t)}++h
n.d+=g
p.d+=g
o.d+=g}},
I9(d,e,f,g){var x,w,v,u=null,t=d.e
t=t==null?u:C.Wu(t)
x=d.c
x=x==null?u:A.bkZ(x)
w=d.w
v=d.r
t=new C.e4(u,x,t,u,v,w,d.y,d.z)
t.alP(d,e,f,g)
return t},
bv2(d,e,f,g,h){var x,w,v,u,t,s,r,q,p,o,n,m,l=null
g=D.c.B(D.c.aw(g,0,d.gbJ()-1))
h=D.c.B(D.c.aw(h,0,d.gaG()-1))
if(g+f>d.gbJ())f=d.gbJ()-g
if(h+e>d.gaG())e=d.gaG()-h
x=d.gfU().length
for(w=y.g,v=l,u=0;u<x;++u){t=d.x
s=(t===$?d.x=C.b([],w):t)[u]
r=v==null
q=r?l:v.wv()
if(q==null)q=A.I9(s,e,!0,f)
if(r)v=q
for(r=q.a,r=r.gR(r);r.q();){p=r.gK()
o=p.geP()
n=p.gf2()
m=s.a
o=m==null?l:m.dj(g+o,h+n,l)
p.ep(o==null?new C.dU():o)}}v.toString
return v},
bv3(d,a0,a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=null
a0=D.c.aw(a0,0,d.gbJ()-1)
a1=D.c.aw(a1,0,d.gaG()-1)
if(a2<1)a2=D.b.bc(Math.min(d.gbJ(),d.gaG()),2)
x=a0-a2
w=a1-a2
v=a2*2
u=a2*a2
if(d.glc())d=d.AW(4)
t=d.gfU().length
for(s=y.g,r=e,q=0;q<t;++q){p=d.x
o=(p===$?d.x=C.b([],s):p)[q]
n=r==null
m=n?e:r.wv()
if(m==null)m=A.I9(o,v,!0,v)
if(n)r=m
n=m.a
l=n==null?e:n.b
if(l==null)l=0
for(k=w,j=0;j<l;++j,++k)for(i=x,h=0;h<v;++h,++i){n=o.a
g=n==null?e:n.dj(i,k,e)
if(g==null)g=new C.dU()
f=A.buP(g,a0,a1,u,!0)
if(f!==1){n=m.a
n=n==null?e:n.dj(h,j,e)
if(n==null)n=new C.dU()
n.e5(g.ga6(),g.gak(),g.gal(),g.gan()*f)}else m.pU(h,j,g)}}r.toString
return r},
b3c(a7,a8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=null,a6=D.c.b5(a8,360)
a7.glc()
if(D.c.b5(a6,90)===0)switch(D.c.bc(a6,90)){case 1:return A.bu0(a7)
case 2:return A.btZ(a7)
case 3:return A.bu_(a7)
default:return C.Av(a7,!1,!1)}x=a6*3.141592653589793/180
w=Math.cos(x)
v=Math.sin(x)
u=a7.gbJ()
t=a7.gbJ()
s=a7.gaG()
r=a7.gaG()
q=0.5*a7.gbJ()
p=0.5*a7.gaG()
s=Math.abs(u*w)+Math.abs(s*v)
o=0.5*s
r=Math.abs(t*v)+Math.abs(r*w)
n=0.5*r
m=a7.gfU().length
for(u=y.g,l=a5,k=0;k<m;++k){j=a7.x
i=(j===$?a7.x=C.b([],u):j)[k]
t=l==null
h=t?a5:l.wv()
if(h==null){g=D.b.B(s)
h=A.I9(a7,D.b.B(r),!0,g)}if(t)l=h
for(t=h.a,t=t.gR(t);t.q();){f=t.gK()
e=f.geP()
d=f.gf2()
g=e-o
a0=d-n
a1=q+g*w+a0*v
a2=p-g*v+a0*w
g=!1
if(a1>=0)if(a2>=0){a0=i.a
a3=a0==null
a4=a3?a5:a0.a
if(a1<(a4==null?0:a4)){g=a3?a5:a0.b
g=a2<(g==null?0:g)}}if(g)h.pU(e,d,i.af6(a1,a2,D.Vv))}}l.toString
return l},
bu0(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null
for(x=d.gfU(),w=x.length,v=k,u=0;u<x.length;x.length===w||(0,C.G)(x),++u){t=x[u]
s=v==null
r=s?k:v.wv()
if(r==null){q=t.a
p=q==null
o=p?k:q.b
if(o==null)o=0
q=p?k:q.a
r=A.I9(t,q==null?0:q,!0,o)}if(s)v=r
s=t.a
s=s==null?k:s.b
n=(s==null?0:s)-1
m=0
for(;;){s=r.a
s=s==null?k:s.b
if(!(m<(s==null?0:s)))break
l=0
for(;;){s=r.a
s=s==null?k:s.a
if(!(l<(s==null?0:s)))break
s=t.a
s=s==null?k:s.dj(m,n-l,k)
r.pU(l,m,s==null?new C.dU():s);++l}++m}}v.toString
return v},
btZ(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null
for(x=d.gfU(),w=x.length,v=k,u=0;u<x.length;x.length===w||(0,C.G)(x),++u){t=x[u]
s=t.a
r=s==null
q=r?k:s.a
p=(q==null?0:q)-1
s=r?k:s.b
o=(s==null?0:s)-1
s=v==null
n=s?k:v.wv()
if(n==null)n=C.Av(t,!0,!0)
if(s)v=n
m=0
for(;;){s=n.a
s=s==null?k:s.b
if(!(m<(s==null?0:s)))break
s=o-m
l=0
for(;;){r=n.a
r=r==null?k:r.a
if(!(l<(r==null?0:r)))break
r=t.a
r=r==null?k:r.dj(p-l,s,k)
n.pU(l,m,r==null?new C.dU():r);++l}++m}}v.toString
return v},
bu_(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=null
for(x=d.gfU(),w=x.length,v=k,u=0;u<x.length;x.length===w||(0,C.G)(x),++u){t=x[u]
s=d.a
s=s==null?k:s.a
r=(s==null?0:s)-1
s=v==null
q=s?k:v.wv()
if(q==null){p=t.a
o=p==null
n=o?k:p.b
if(n==null)n=0
p=o?k:p.a
q=A.I9(t,p==null?0:p,!0,n)}if(s)v=q
m=0
for(;;){s=q.a
s=s==null?k:s.b
if(!(m<(s==null?0:s)))break
s=r-m
l=0
for(;;){p=q.a
p=p==null?k:p.a
if(!(l<(p==null?0:p)))break
p=t.a
p=p==null?k:p.dj(s,l,k)
q.pU(l,m,p==null?new C.dU():p);++l}++m}}v.toString
return v},
buP(a6,a7,a8,a9,b0){var x=a6.geP()-a7,w=a6.gf2()-a8,v=x*x+w*w<=a9?1:0,u=a6.geP()+1-a7,t=a6.gf2()-a8,s=u*u+t*t<=a9?1:0,r=a6.geP()+1-a7,q=a6.gf2()+1-a8,p=r*r+q*q<=a9?1:0,o=a6.geP()-a7,n=a6.gf2()+1-a8,m=o*o+n*n<=a9?1:0,l=a6.geP()+0.5-a7,k=a6.gf2()-a8,j=l*l+k*k<=a9?1:0,i=a6.geP()+0.5-a7,h=a6.gf2()+1-a8,g=i*i+h*h<=a9?1:0,f=a6.geP()-a7,e=a6.gf2()+0.5-a8,d=f*f+e*e<=a9?1:0,a0=a6.geP()+1-a7,a1=a6.gf2()+0.5-a8,a2=a0*a0+a1*a1<=a9?1:0,a3=a6.geP()+0.5-a7,a4=a6.gf2()+0.5-a8,a5=a3*a3+a4*a4<=a9?1:0
return(v+s+p+m+j+g+d+a2+a5)/9},
aYr(d){var x
d=(d&-d)>>>0
x=d!==0?31:32
if((d&65535)!==0)x-=16
if((d&16711935)!==0)x-=8
if((d&252645135)!==0)x-=4
if((d&858993459)!==0)x-=2
return(d&1431655765)!==0?x-1:x},
bxa(d){$.b4e().m(0,0,d)
return $.bfP()[0]},
bcA(d,e,f,g){var x=1-g/255
return C.b([D.b.aC(255*(1-d/255)*x),D.b.aC(255*(1-e/255)*x),D.b.aC(255*(1-f/255)*x)],y.t)}},B
J=c[1]
C=c[0]
D=c[2]
A=a.updateHolder(c[3],A)
B=c[4]
A.U9.prototype={}
A.aoA.prototype={}
A.aoz.prototype={
gC(d){var x=this.e
x===$&&C.a()
return x-(this.b-this.c)},
gC7(){var x=this.b,w=this.e
w===$&&C.a()
return x>=this.c+w},
h(d,e){return this.a[D.c.U(this.b,e)]},
bp(){return this.a[this.b++]},
hd(d){var x,w,v,u=this,t=u.c,s=u.b-t+t
if(d<0){x=u.e
x===$&&C.a()
w=x-(s-t)}else w=d
v=A.qT(u.a,u.d,w,s)
u.b=u.b+v.gC(0)
return v},
Y(){var x,w,v,u=this,t=u.a,s=u.b,r=u.b=s+1,q=t[s]&255
s=u.b=r+1
x=t[r]&255
r=u.b=s+1
w=t[s]&255
u.b=r+1
v=t[r]&255
if(u.d===1)return(q<<24|x<<16|w<<8|v)>>>0
return(v<<24|w<<16|x<<8|q)>>>0},
dR(){var x,w,v,u,t=this,s=t.gC(0),r=t.a
if(y.D.b(r)){x=t.b
w=r.length
if(x+s>w)s=w-x
return J.c6(D.o.ga1(r),r.byteOffset+t.b,s)}x=t.b
v=x+s
u=r.length
return new Uint8Array(C.bB(J.aeJ(r,x,v>u?u:v)))}}
A.auc.prototype={}
A.aub.prototype={
a3(d){var x,w,v=this
if(v.a===v.c.length)v.aAU()
x=v.c
w=v.a++
x.$flags&2&&C.h(x)
x[w]=d&255},
Lb(d,e){var x,w,v,u,t,s,r=this
if(e==null)e=d.length
while(x=r.a,w=x+e,v=r.c,u=v.length,w>u)r.Ps(w-u)
if(e===1){u=d[0]
v.$flags&2&&C.h(v)
v[x]=u}else if(e===2){u=d[0]
v.$flags&2&&C.h(v)
v[x]=u
v[x+1]=d[1]}else if(e===3){u=d[0]
v.$flags&2&&C.h(v)
v[x]=u
v[x+1]=d[1]
v[x+2]=d[2]}else if(e===4){u=d[0]
v.$flags&2&&C.h(v)
v[x]=u
v[x+1]=d[1]
v[x+2]=d[2]
v[x+3]=d[3]}else if(e===5){u=d[0]
v.$flags&2&&C.h(v)
v[x]=u
v[x+1]=d[1]
v[x+2]=d[2]
v[x+3]=d[3]
v[x+4]=d[4]}else if(e===6){u=d[0]
v.$flags&2&&C.h(v)
v[x]=u
v[x+1]=d[1]
v[x+2]=d[2]
v[x+3]=d[3]
v[x+4]=d[4]
v[x+5]=d[5]}else if(e===7){u=d[0]
v.$flags&2&&C.h(v)
v[x]=u
v[x+1]=d[1]
v[x+2]=d[2]
v[x+3]=d[3]
v[x+4]=d[4]
v[x+5]=d[5]
v[x+6]=d[6]}else if(e===8){u=d[0]
v.$flags&2&&C.h(v)
v[x]=u
v[x+1]=d[1]
v[x+2]=d[2]
v[x+3]=d[3]
v[x+4]=d[4]
v[x+5]=d[5]
v[x+6]=d[6]
v[x+7]=d[7]}else if(e===9){u=d[0]
v.$flags&2&&C.h(v)
v[x]=u
v[x+1]=d[1]
v[x+2]=d[2]
v[x+3]=d[3]
v[x+4]=d[4]
v[x+5]=d[5]
v[x+6]=d[6]
v[x+7]=d[7]
v[x+8]=d[8]}else if(e===10){u=d[0]
v.$flags&2&&C.h(v)
v[x]=u
v[x+1]=d[1]
v[x+2]=d[2]
v[x+3]=d[3]
v[x+4]=d[4]
v[x+5]=d[5]
v[x+6]=d[6]
v[x+7]=d[7]
v[x+8]=d[8]
v[x+9]=d[9]}else for(u=v.$flags|0,t=0;t<e;++t,++x){s=d[t]
u&2&&C.h(v)
v[x]=s}r.a=w},
fF(d){return this.Lb(d,null)},
aV7(d){var x,w,v,u,t,s=this,r=d.c
for(;;){x=s.a
w=d.e
w===$&&C.a()
v=d.b
w=x+(w-(v-r))
u=s.c
t=u.length
if(!(w>t))break
s.Ps(w-t)}D.o.cl(u,x,x+d.gC(0),d.a,v)
s.a=s.a+d.gC(0)},
bE(d){var x=this
if(x.b===1){x.a3(d>>>24&255)
x.a3(d>>>16&255)
x.a3(d>>>8&255)
x.a3(d&255)
return}x.a3(d&255)
x.a3(d>>>8&255)
x.a3(d>>>16&255)
x.a3(d>>>24&255)},
X7(d,e){var x=this
if(d<0)d=x.a+d
if(e==null)e=x.a
else if(e<0)e=x.a+e
return J.c6(D.o.ga1(x.c),d,e-d)},
ft(d){return this.X7(d,null)},
Ps(d){var x=d!=null?d>32768?d:32768:32768,w=this.c,v=w.length,u=new Uint8Array((v+x)*2)
D.o.f3(u,0,v,w)
this.c=u},
aAU(){return this.Ps(null)},
gC(d){return this.a}}
A.aWV.prototype={
u_(d,e){var x,w,v,u,t=d.bp(),s=d.bp(),r=t&8
D.c.L(t,3)
if(r!==8)throw C.f(A.Fu("Only DEFLATE compression supported: "+r))
if(D.c.b5((t<<8>>>0)+s,31)!==0)throw C.f(A.Fu("Invalid FCHECK"))
if((s>>>5&1)!==0){d.Y()
throw C.f(A.Fu("FDICT Encoding not currently supported"))}x=A.Xp(B.a3O)
w=A.Xp(B.YK)
v=A.b14(0,null)
w=new A.aot(d,v,x,w)
w.b=!0
w.axm()
u=y.L.a(J.c6(D.o.ga1(v.c),0,v.a))
d.Y()
return u}}
A.aim.prototype={
aqb(d){var x,w,v,u,t=this
if(d>4)throw C.f(A.Fu("Invalid Deflate Parameter"))
x=t.x
x===$&&C.a()
if(x!==0)t.EX()
x=!0
if(t.c.gC7()){w=t.k3
w===$&&C.a()
if(w===0)x=d!==0&&t.e!==666}if(x){switch($.mu.bu().e){case 0:v=t.aqe(d)
break
case 1:v=t.aqc(d)
break
case 2:v=t.aqd(d)
break
default:v=-1
break}x=v===2
if(x||v===3)t.e=666
if(v===0||x)return 0
if(v===1){if(d===1){t.hA(2,3)
t.wh(256,B.l0)
t.a7V()
x=t.a8
x===$&&C.a()
w=t.af
w===$&&C.a()
if(1+x+10-w<9){t.hA(2,3)
t.wh(256,B.l0)
t.a7V()}t.a8=7}else{t.a5U(0,0,!1)
if(d===3){x=t.db
x===$&&C.a()
w=t.cx
u=0
for(;u<x;++u){w===$&&C.a()
w.$flags&2&&C.h(w)
w[u]=0}}}t.EX()}}if(d!==4)return 0
return 1},
ayb(){var x,w,v=this,u=v.as
u===$&&C.a()
v.ch=2*u
u=v.cx
u===$&&C.a()
x=v.db
x===$&&C.a();--x
u.$flags&2&&C.h(u)
u[x]=0
for(w=0;w<x;++w)u[w]=0
v.k3=v.fx=v.k1=0
v.fy=v.k4=2
v.cy=v.id=0},
a1W(){var x,w,v,u=this
for(x=u.p2,w=0;w<286;++w){x===$&&C.a()
x.$flags&2&&C.h(x)
x[w*2]=0}for(v=u.p3,w=0;w<30;++w){v===$&&C.a()
v.$flags&2&&C.h(v)
v[w*2]=0}for(v=u.p4,w=0;w<19;++w){v===$&&C.a()
v.$flags&2&&C.h(v)
v[w*2]=0}x===$&&C.a()
x.$flags&2&&C.h(x)
x[512]=1
u.aS=u.T=u.u=u.S=0},
PF(d,e){var x,w,v=this.to,u=v[e],t=e<<1>>>0,s=v.$flags|0,r=this.xr
for(;;){x=this.x1
x===$&&C.a()
if(!(t<=x))break
if(t<x&&A.b5V(d,v[t+1],v[t],r))++t
if(A.b5V(d,u,v[t],r))break
x=v[t]
s&2&&C.h(v)
v[e]=x
w=t<<1>>>0
e=t
t=w}s&2&&C.h(v)
v[e]=u},
a4c(d,e){var x,w,v,u,t,s,r,q,p,o,n=d[1]
if(n===0){x=138
w=3}else{x=7
w=4}d.$flags&2&&C.h(d)
d[(e+1)*2+1]=65535
for(v=this.p4,u=0,t=-1,s=0;u<=e;n=r){++u
r=d[u*2+1];++s
if(s<x&&n===r)continue
else{q=3
if(s<w){v===$&&C.a()
p=n*2
o=v[p]
v.$flags&2&&C.h(v)
v[p]=o+s}else if(n!==0){if(n!==t){v===$&&C.a()
p=n*2
o=v[p]
v.$flags&2&&C.h(v)
v[p]=o+1}v===$&&C.a()
p=v[32]
v.$flags&2&&C.h(v)
v[32]=p+1}else if(s<=10){v===$&&C.a()
p=v[34]
v.$flags&2&&C.h(v)
v[34]=p+1}else{v===$&&C.a()
p=v[36]
v.$flags&2&&C.h(v)
v[36]=p+1}}if(r===0){w=q
x=138}else if(n===r){w=q
x=6}else{x=7
w=4}t=n
s=0}},
anA(){var x,w,v=this,u=v.p2
u===$&&C.a()
x=v.R8.b
x===$&&C.a()
v.a4c(u,x)
x=v.p3
x===$&&C.a()
u=v.RG.b
u===$&&C.a()
v.a4c(x,u)
v.rx.MR(v)
for(u=v.p4,w=18;w>=3;--w){u===$&&C.a()
if(u[B.ph[w]*2+1]!==0)break}u=v.u
u===$&&C.a()
v.u=u+(3*(w+1)+5+5+4)
return w},
aEL(d,e,f){var x,w,v,u=this
u.hA(d-257,5)
x=e-1
u.hA(x,5)
u.hA(f-4,4)
for(w=0;w<f;++w){v=u.p4
v===$&&C.a()
u.hA(v[B.ph[w]*2+1],3)}v=u.p2
v===$&&C.a()
u.a4I(v,d-1)
v=u.p3
v===$&&C.a()
u.a4I(v,x)},
a4I(d,e){var x,w,v,u,t,s,r,q,p,o,n=this,m=d[1]
if(m===0){x=138
w=3}else{x=7
w=4}for(v=0,u=-1,t=0;v<=e;m=s){++v
s=d[v*2+1];++t
if(t<x&&m===s)continue
else{r=3
if(t<w){q=m*2
p=q+1
do{o=n.p4
o===$&&C.a()
n.hA(o[q]&65535,o[p]&65535)}while(--t,t!==0)}else if(m!==0){if(m!==u){q=n.p4
q===$&&C.a()
p=m*2
n.hA(q[p]&65535,q[p+1]&65535);--t}q=n.p4
q===$&&C.a()
n.hA(q[32]&65535,q[33]&65535)
n.hA(t-3,2)}else{q=n.p4
if(t<=10){q===$&&C.a()
n.hA(q[34]&65535,q[35]&65535)
n.hA(t-3,3)}else{q===$&&C.a()
n.hA(q[36]&65535,q[37]&65535)
n.hA(t-11,7)}}}if(s===0){w=r
x=138}else if(m===s){w=r
x=6}else{x=7
w=4}u=m
t=0}},
aCB(d,e,f){var x,w,v,u,t
if(f===0)return
x=this.x
x===$&&C.a()
w=this.f
v=x
u=0
for(;u<f;++u,++v){w===$&&C.a()
t=d[u+e]
w.$flags&2&&C.h(w)
w[v]=t}this.x=x+f},
lE(d){var x,w=this.f
w===$&&C.a()
x=this.x
x===$&&C.a()
this.x=x+1
w.$flags&2&&C.h(w)
w[x]=d},
wh(d,e){var x=d*2
this.hA(e[x]&65535,e[x+1]&65535)},
hA(d,e){var x,w=this,v=w.af
v===$&&C.a()
x=w.a_
if(v>16-e){x===$&&C.a()
v=w.a_=(x|D.c.cv(d,v)&65535)>>>0
w.lE(v)
w.lE(A.jj(v,8))
w.a_=A.jj(d,16-w.af)
w.af=w.af+(e-16)}else{x===$&&C.a()
w.a_=(x|D.c.cv(d,v)&65535)>>>0
w.af=v+e}},
Ap(d,e){var x,w,v,u,t,s=this,r=s.f
r===$&&C.a()
x=s.b_
x===$&&C.a()
w=s.aS
w===$&&C.a()
v=A.jj(d,8)
r.$flags&2&&C.h(r)
r[x+w*2]=v
v=s.f
w=s.b_
x=s.aS
v.$flags&2&&C.h(v)
v[w+x*2+1]=d
w=s.y1
w===$&&C.a()
v[w+x]=e
s.aS=x+1
if(d===0){r=s.p2
r===$&&C.a()
x=e*2
w=r[x]
r.$flags&2&&C.h(r)
r[x]=w+1}else{r=s.T
r===$&&C.a()
s.T=r+1
r=s.p2
r===$&&C.a()
x=(B.wx[e]+256+1)*2
w=r[x]
r.$flags&2&&C.h(r)
r[x]=w+1
w=s.p3
w===$&&C.a()
x=A.baw(d-1)*2
r=w[x]
w.$flags&2&&C.h(w)
w[x]=r+1}r=s.aS
if((r&8191)===0){x=s.ok
x===$&&C.a()
x=x>2}else x=!1
if(x){u=r*8
r=s.k1
r===$&&C.a()
x=s.fx
x===$&&C.a()
for(w=s.p3,t=0;t<30;++t){w===$&&C.a()
u+=w[t*2]*(5+B.l_[t])}u=A.jj(u,3)
w=s.T
w===$&&C.a()
v=s.aS
if(w<v/2&&u<(r-x)/2)return!0
r=v}x=s.y2
x===$&&C.a()
return r===x-1},
ZU(d,e){var x,w,v,u,t,s,r=this,q=r.aS
q===$&&C.a()
if(q!==0){x=0
do{q=r.f
q===$&&C.a()
w=r.b_
w===$&&C.a()
w+=x*2
v=q[w]<<8&65280|q[w+1]&255
w=r.y1
w===$&&C.a()
u=q[w+x]&255;++x
if(v===0)r.wh(u,d)
else{t=B.wx[u]
r.wh(t+256+1,d)
s=B.wh[t]
if(s!==0)r.hA(u-B.WG[t],s);--v
t=A.baw(v)
r.wh(t,e)
s=B.l_[t]
if(s!==0)r.hA(v-B.YC[t],s)}}while(x<r.aS)}r.wh(256,d)
r.a8=d[513]},
afT(){var x,w,v,u
for(x=this.p2,w=0,v=0;w<7;){x===$&&C.a()
v+=x[w*2];++w}for(u=0;w<128;){x===$&&C.a()
u+=x[w*2];++w}while(w<256){x===$&&C.a()
v+=x[w*2];++w}this.y=v>A.jj(u,2)?0:1},
a7V(){var x=this,w=x.af
w===$&&C.a()
if(w===16){w=x.a_
w===$&&C.a()
x.lE(w)
x.lE(A.jj(w,8))
x.af=x.a_=0}else if(w>=8){w=x.a_
w===$&&C.a()
x.lE(w)
x.a_=A.jj(x.a_,8)
x.af=x.af-8}},
YW(){var x=this,w=x.af
w===$&&C.a()
if(w>8){w=x.a_
w===$&&C.a()
x.lE(w)
x.lE(A.jj(w,8))}else if(w>0){w=x.a_
w===$&&C.a()
x.lE(w)}x.af=x.a_=0},
qc(d){var x,w,v,u,t,s=this,r=s.fx
r===$&&C.a()
if(r>=0)x=r
else x=-1
w=s.k1
w===$&&C.a()
r=w-r
w=s.ok
w===$&&C.a()
if(w>0){if(s.y===2)s.afT()
s.R8.MR(s)
s.RG.MR(s)
v=s.anA()
w=s.u
w===$&&C.a()
u=A.jj(w+3+7,3)
w=s.S
w===$&&C.a()
t=A.jj(w+3+7,3)
if(t<=u)u=t}else{t=r+5
u=t
v=0}if(r+4<=u&&x!==-1)s.a5U(x,r,d)
else if(t===u){s.hA(2+(d?1:0),3)
s.ZU(B.l0,B.wz)}else{s.hA(4+(d?1:0),3)
r=s.R8.b
r===$&&C.a()
x=s.RG.b
x===$&&C.a()
s.aEL(r+1,x+1,v+1)
x=s.p2
x===$&&C.a()
r=s.p3
r===$&&C.a()
s.ZU(x,r)}s.a1W()
if(d)s.YW()
s.fx=s.k1
s.EX()},
aqe(d){var x,w,v,u,t,s=this,r=s.r
r===$&&C.a()
x=r-5
x=65535>x?x:65535
for(r=d===0;;){w=s.k3
w===$&&C.a()
if(w<=1){s.NP()
w=s.k3
v=w===0
if(v&&r)return 0
if(v)break}v=s.k1
v===$&&C.a()
w=s.k1=v+w
s.k3=0
v=s.fx
v===$&&C.a()
u=v+x
if(w>=u){s.k3=w-u
s.k1=u
s.qc(!1)}w=s.k1
v=s.fx
t=s.as
t===$&&C.a()
if(w-v>=t-262)s.qc(!1)}r=d===4
s.qc(r)
return r?3:1},
a5U(d,e,f){var x,w=this
w.hA(f?1:0,3)
w.YW()
w.a8=8
w.lE(e)
w.lE(A.jj(e,8))
x=(~e>>>0)+65536&65535
w.lE(x)
w.lE(A.jj(x,8))
x=w.ay
x===$&&C.a()
w.aCB(x,d,e)},
NP(){var x,w,v,u,t,s,r,q,p,o,n=this,m=n.c
do{x=n.ch
x===$&&C.a()
w=n.k3
w===$&&C.a()
v=n.k1
v===$&&C.a()
u=x-w-v
if(u===0&&v===0&&w===0){x=n.as
x===$&&C.a()
u=x}else{x=n.as
x===$&&C.a()
if(v>=x+x-262){w=n.ay
w===$&&C.a()
D.o.cl(w,0,x,w,x)
x=n.k2
t=n.as
n.k2=x-t
n.k1=n.k1-t
x=n.fx
x===$&&C.a()
n.fx=x-t
x=n.db
x===$&&C.a()
w=n.cx
w===$&&C.a()
v=w.$flags|0
s=x
r=s
do{--s
q=w[s]&65535
x=q>=t?q-t:0
v&2&&C.h(w)
w[s]=x}while(--r,r!==0)
x=n.CW
x===$&&C.a()
w=x.$flags|0
s=t
r=s
do{--s
q=x[s]&65535
v=q>=t?q-t:0
w&2&&C.h(x)
x[s]=v}while(--r,r!==0)
u+=t}}if(m.gC7())return
x=n.ay
x===$&&C.a()
r=n.aCI(x,n.k1+n.k3,u)
x=n.k3=n.k3+r
if(x>=3){w=n.ay
v=n.k1
p=w[v]&255
n.cy=p
o=n.fr
o===$&&C.a()
o=D.c.cv(p,o)
v=w[v+1]
w=n.dy
w===$&&C.a()
n.cy=((o^v&255)&w)>>>0}}while(x<262&&!m.gC7())},
aqc(d){var x,w,v,u,t,s,r,q,p,o,n,m=this
for(x=d===0,w=$.mu.a,v=0;;){u=m.k3
u===$&&C.a()
if(u<262){m.NP()
u=m.k3
if(u<262&&x)return 0
if(u===0)break}if(u>=3){u=m.cy
u===$&&C.a()
t=m.fr
t===$&&C.a()
t=D.c.cv(u,t)
u=m.ay
u===$&&C.a()
s=m.k1
s===$&&C.a()
u=u[s+2]
r=m.dy
r===$&&C.a()
r=m.cy=((t^u&255)&r)>>>0
u=m.cx
u===$&&C.a()
t=u[r]
v=t&65535
q=m.CW
q===$&&C.a()
p=m.ax
p===$&&C.a()
q.$flags&2&&C.h(q)
q[(s&p)>>>0]=t
u.$flags&2&&C.h(u)
u[r]=s}if(v!==0){u=m.k1
u===$&&C.a()
t=m.as
t===$&&C.a()
t=(u-v&65535)<=t-262
u=t}else u=!1
if(u){u=m.p1
u===$&&C.a()
if(u!==2)m.fy=m.a2s(v)}u=m.fy
u===$&&C.a()
t=m.k1
if(u>=3){t===$&&C.a()
o=m.Ap(t-m.k2,u-3)
u=m.k3
t=m.fy
u-=t
m.k3=u
s=$.mu.b
if(s===$.mu)C.a0(C.vL(w))
if(t<=s.b&&u>=3){u=m.fy=t-1
do{t=m.k1=m.k1+1
s=m.cy
s===$&&C.a()
r=m.fr
r===$&&C.a()
r=D.c.cv(s,r)
s=m.ay
s===$&&C.a()
s=s[t+2]
q=m.dy
q===$&&C.a()
q=m.cy=((r^s&255)&q)>>>0
s=m.cx
s===$&&C.a()
r=s[q]
v=r&65535
p=m.CW
p===$&&C.a()
n=m.ax
n===$&&C.a()
p.$flags&2&&C.h(p)
p[(t&n)>>>0]=r
s.$flags&2&&C.h(s)
s[q]=t}while(u=m.fy=u-1,u!==0)
m.k1=t+1}else{u=m.k1=m.k1+t
m.fy=0
t=m.ay
t===$&&C.a()
s=t[u]&255
m.cy=s
r=m.fr
r===$&&C.a()
r=D.c.cv(s,r)
u=t[u+1]
t=m.dy
t===$&&C.a()
m.cy=((r^u&255)&t)>>>0}}else{u=m.ay
u===$&&C.a()
t===$&&C.a()
o=m.Ap(0,u[t]&255)
m.k3=m.k3-1
m.k1=m.k1+1}if(o)m.qc(!1)}x=d===4
m.qc(x)
return x?3:1},
aqd(d){var x,w,v,u,t,s,r,q,p,o,n,m,l=this
for(x=d===0,w=$.mu.a,v=0;;){u=l.k3
u===$&&C.a()
if(u<262){l.NP()
u=l.k3
if(u<262&&x)return 0
if(u===0)break}if(u>=3){u=l.cy
u===$&&C.a()
t=l.fr
t===$&&C.a()
t=D.c.cv(u,t)
u=l.ay
u===$&&C.a()
s=l.k1
s===$&&C.a()
u=u[s+2]
r=l.dy
r===$&&C.a()
r=l.cy=((t^u&255)&r)>>>0
u=l.cx
u===$&&C.a()
t=u[r]
v=t&65535
q=l.CW
q===$&&C.a()
p=l.ax
p===$&&C.a()
q.$flags&2&&C.h(q)
q[(s&p)>>>0]=t
u.$flags&2&&C.h(u)
u[r]=s}u=l.fy
u===$&&C.a()
l.k4=u
l.go=l.k2
l.fy=2
t=!1
if(v!==0){s=$.mu.b
if(s===$.mu)C.a0(C.vL(w))
if(u<s.b){u=l.k1
u===$&&C.a()
t=l.as
t===$&&C.a()
t=(u-v&65535)<=t-262
u=t}else u=t}else u=t
t=2
if(u){u=l.p1
u===$&&C.a()
if(u!==2){u=l.a2s(v)
l.fy=u}else u=t
s=!1
if(u<=5)if(l.p1!==1){if(u===3){s=l.k1
s===$&&C.a()
s=s-l.k2>4096}}else s=!0
if(s){l.fy=2
u=t}}else u=t
t=l.k4
if(t>=3&&u<=t){u=l.k1
u===$&&C.a()
o=u+l.k3-3
n=l.Ap(u-1-l.go,t-3)
t=l.k3
u=l.k4
l.k3=t-(u-1)
u=l.k4=u-2
do{t=l.k1=l.k1+1
if(t<=o){s=l.cy
s===$&&C.a()
r=l.fr
r===$&&C.a()
r=D.c.cv(s,r)
s=l.ay
s===$&&C.a()
s=s[t+2]
q=l.dy
q===$&&C.a()
q=l.cy=((r^s&255)&q)>>>0
s=l.cx
s===$&&C.a()
r=s[q]
v=r&65535
p=l.CW
p===$&&C.a()
m=l.ax
m===$&&C.a()
p.$flags&2&&C.h(p)
p[(t&m)>>>0]=r
s.$flags&2&&C.h(s)
s[q]=t}}while(u=l.k4=u-1,u!==0)
l.id=0
l.fy=2
l.k1=t+1
if(n)l.qc(!1)}else{u=l.id
u===$&&C.a()
if(u!==0){u=l.ay
u===$&&C.a()
t=l.k1
t===$&&C.a()
if(l.Ap(0,u[t-1]&255))l.qc(!1)
l.k1=l.k1+1
l.k3=l.k3-1}else{l.id=1
u=l.k1
u===$&&C.a()
l.k1=u+1
l.k3=l.k3-1}}}x=l.id
x===$&&C.a()
if(x!==0){x=l.ay
x===$&&C.a()
w=l.k1
w===$&&C.a()
l.Ap(0,x[w-1]&255)
l.id=0}x=d===4
l.qc(x)
return x?3:1},
a2s(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=this,i=$.mu.bu().d,h=j.k1
h===$&&C.a()
x=j.k4
x===$&&C.a()
w=j.as
w===$&&C.a()
w-=262
v=h>w?h-w:0
u=$.mu.bu().c
w=j.ax
w===$&&C.a()
t=j.k1+258
s=j.ay
s===$&&C.a()
r=h+x
q=s[r-1]
p=s[r]
if(j.k4>=$.mu.bu().a)i=i>>>2
s=j.k3
s===$&&C.a()
if(u>s)u=s
o=t-258
n=x
m=h
do{A:{h=j.ay
x=d+n
s=!0
if(h[x]===p)if(h[x-1]===q)if(h[d]===h[m]){l=d+1
x=h[l]!==h[m+1]}else{x=s
l=d}else{x=s
l=d}else{x=s
l=d}if(x)break A
m+=2;++l
do{++m;++l
x=!1
if(h[m]===h[l]){++m;++l
if(h[m]===h[l]){++m;++l
if(h[m]===h[l]){++m;++l
if(h[m]===h[l]){++m;++l
if(h[m]===h[l]){++m;++l
if(h[m]===h[l]){++m;++l
if(h[m]===h[l]){++m;++l
x=h[m]===h[l]&&m<t}}}}}}}}while(x)
k=258-(t-m)
if(k>n){j.k2=d
if(k>=u){n=k
break}h=j.ay
x=o+k
q=h[x-1]
p=h[x]
n=k}m=o}h=j.CW
h===$&&C.a()
d=h[d&w]&65535
if(d>v){--i
h=i!==0}else h=!1}while(h)
h=j.k3
if(n<=h)return n
return h},
aCI(d,e,f){var x,w,v,u,t=this
if(f===0||t.c.gC7())return 0
x=t.c.hd(f)
w=x.gC(0)
if(w===0)return 0
v=x.dR()
u=v.length
if(w>u)w=u
D.o.f3(d,e,e+w,v)
t.b+=w
t.a=A.nu(v,t.a)
return w},
EX(){var x,w=this,v=w.x
v===$&&C.a()
x=w.f
x===$&&C.a()
w.d.Lb(x,v)
x=w.w
x===$&&C.a()
w.w=x+v
v=w.x-v
w.x=v
if(v===0)w.w=0},
ass(d){switch(d){case 0:return new A.kX(0,0,0,0,0)
case 1:return new A.kX(4,4,8,4,1)
case 2:return new A.kX(4,5,16,8,1)
case 3:return new A.kX(4,6,32,32,1)
case 4:return new A.kX(4,4,16,16,2)
case 5:return new A.kX(8,16,32,32,2)
case 6:return new A.kX(8,16,128,128,2)
case 7:return new A.kX(8,32,128,256,2)
case 8:return new A.kX(32,128,258,1024,2)
case 9:return new A.kX(32,258,258,4096,2)}throw C.f(A.Fu("Invalid Deflate parameter"))}}
A.kX.prototype={}
A.aNK.prototype={
ask(a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this,d=e.a
d===$&&C.a()
x=e.c
x===$&&C.a()
w=x.a
v=x.b
u=x.c
t=x.e
for(x=a0.ry,s=x.$flags|0,r=0;r<=15;++r){s&2&&C.h(x)
x[r]=0}q=a0.to
p=a0.x2
p===$&&C.a()
o=q[p]
d.$flags&2&&C.h(d)
d[o*2+1]=0
for(n=p+1,p=w!=null,m=0;n<573;++n){l=q[n]
o=l*2
k=o+1
r=d[d[k]*2+1]+1
if(r>t){++m
r=t}d[k]=r
j=e.b
j===$&&C.a()
if(l>j)continue
j=x[r]
s&2&&C.h(x)
x[r]=j+1
i=l>=u?v[l-u]:0
h=d[o]
o=a0.u
o===$&&C.a()
a0.u=o+h*(r+i)
if(p){o=a0.S
o===$&&C.a()
a0.S=o+h*(w[k]+i)}}if(m===0)return
r=t-1
do{for(g=r;p=x[g],p===0;)--g
s&2&&C.h(x)
x[g]=p-1
p=g+1
x[p]=x[p]+2
x[t]=x[t]-1
m-=2}while(m>0)
for(r=t;r!==0;--r){l=x[r]
while(l!==0){--n
f=q[n]
s=e.b
s===$&&C.a()
if(f>s)continue
s=f*2
p=s+1
o=d[p]
if(o!==r){k=a0.u
k===$&&C.a()
a0.u=k+(r-o)*d[s]
d[p]=r}--l}}},
MR(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h=this,g=h.a
g===$&&C.a()
x=h.c
x===$&&C.a()
w=x.a
v=x.d
d.x1=0
d.x2=573
for(x=g.$flags|0,u=d.to,t=u.$flags|0,s=d.xr,r=s.$flags|0,q=0,p=-1;q<v;++q){o=q*2
if(g[o]!==0){o=++d.x1
t&2&&C.h(u)
u[o]=q
r&2&&C.h(s)
s[q]=0
p=q}else{x&2&&C.h(g)
g[o+1]=0}}for(o=w!=null;n=d.x1,n<2;){++n
d.x1=n
if(p<2){++p
m=p}else m=0
t&2&&C.h(u)
u[n]=m
n=m*2
x&2&&C.h(g)
g[n]=1
r&2&&C.h(s)
s[m]=0
l=d.u
l===$&&C.a()
d.u=l-1
if(o){l=d.S
l===$&&C.a()
d.S=l-w[n+1]}}h.b=p
for(q=D.c.bc(n,2);q>=1;--q)d.PF(g,q)
m=v
do{q=u[1]
o=u[d.x1--]
t&2&&C.h(u)
u[1]=o
d.PF(g,1)
k=u[1]
o=--d.x2
u[o]=q;--o
d.x2=o
u[o]=k
o=q*2
n=g[o]
l=k*2
j=g[l]
x&2&&C.h(g)
g[m*2]=n+j
j=s[q]
n=s[k]
if(j>n)n=j
r&2&&C.h(s)
s[m]=n+1
g[l+1]=m
g[o+1]=m
i=m+1
u[1]=m
d.PF(g,1)
if(d.x1>=2){m=i
continue}else break}while(!0)
u[--d.x2]=u[1]
h.ask(d)
A.bqU(g,p,d.ry)}}
A.aUI.prototype={}
A.anG.prototype={
alE(d){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=d.length
for(x=0;x<k;++x){w=d[x]
if(w>l.b)l.b=w
if(w<l.c)l.c=w}w=l.b
v=D.c.cv(1,w)
u=new Uint32Array(v)
l.a=u
for(t=1,s=0,r=2;t<=w;){for(q=t<<16,x=0;x<k;++x)if(d[x]===t){for(p=s,o=0,n=0;n<t;++n){o=(o<<1|p&1)>>>0
p=p>>>1}for(m=(q|x)>>>0,n=o;n<v;n+=r)u[n]=m;++s}++t
s=s<<1>>>0
r=r<<1>>>0}}}
A.aot.prototype={
axm(){var x,w,v,u,t=this
t.e=t.d=0
if(!t.b)return
x=t.a
x===$&&C.a()
w=x.c
for(;;){v=x.b
u=x.e
u===$&&C.a()
if(!(v<w+u))break
if(!t.aBl())break}},
aBl(){var x,w=this,v=w.a
v===$&&C.a()
if(v.gC7())return!1
x=w.lF(3)
switch(D.c.L(x,1)){case 0:if(w.aBx()===-1)return!1
break
case 1:if(w.a_m(w.r,w.w)===-1)return!1
break
case 2:if(w.aBm()===-1)return!1
break
default:return!1}return(x&1)===0},
lF(d){var x,w,v,u,t,s=this
if(d===0)return 0
for(x=s.a;w=s.e,w<d;){x===$&&C.a()
v=x.b
u=x.e
u===$&&C.a()
if(v>=x.c+u)return-1
x.b=v+1
t=x.a[v]
s.d=(s.d|D.c.cv(t,w))>>>0
s.e=w+8}x=s.d
v=D.c.c4(1,d)
s.d=D.c.ev(x,d)
s.e=w-d
return(x&v-1)>>>0},
PI(d){var x,w,v,u,t,s,r,q,p=this,o=d.a
o===$&&C.a()
x=d.b
for(w=p.a;v=p.e,v<x;){w===$&&C.a()
u=w.b
t=w.e
t===$&&C.a()
if(u>=w.c+t)return-1
w.b=u+1
s=w.a[u]
p.d=(p.d|D.c.cv(s,v))>>>0
p.e=v+8}w=p.d
r=o[(w&D.c.cv(1,x)-1)>>>0]
q=r>>>16
p.d=D.c.ev(w,q)
p.e=v-q
return r&65535},
aBx(){var x,w,v=this
v.e=v.d=0
x=v.lF(16)
w=v.lF(16)
if(x!==0&&x!==(w^65535)>>>0)return-1
w=v.a
w===$&&C.a()
if(x>w.gC(0))return-1
v.c.aV7(w.hd(x))
return 0},
aBm(){var x,w,v,u,t,s,r,q,p,o,n=this,m=n.lF(5)
if(m===-1)return-1
m+=257
if(m>288)return-1
x=n.lF(5)
if(x===-1)return-1;++x
if(x>32)return-1
w=n.lF(4)
if(w===-1)return-1
w+=4
if(w>19)return-1
v=new Uint8Array(19)
for(u=0;u<w;++u){t=n.lF(3)
if(t===-1)return-1
v[B.ph[u]]=t}s=A.Xp(v)
r=m+x
q=new Uint8Array(r)
p=J.c6(D.o.ga1(q),0,m)
o=J.c6(D.o.ga1(q),m,x)
if(n.axl(r,s,q)===-1)return-1
return n.a_m(A.Xp(p),A.Xp(o))},
a_m(d,e){var x,w,v,u,t,s,r,q=this
for(x=q.c;;){w=q.PI(d)
if(w<0||w>285)return-1
if(w===256)break
if(w<256){x.a3(w&255)
continue}v=w-257
u=B.a2Y[v]+q.lF(B.a4_[v])
t=q.PI(e)
if(t<0||t>29)return-1
s=B.a33[t]+q.lF(B.l_[t])
for(r=-s;u>s;){x.fF(x.ft(r))
u-=s}if(u===s)x.fF(x.ft(r))
else x.fF(x.X7(r,u-s))}for(x=q.a;r=q.e,r>=8;){q.e=r-8
x===$&&C.a()
if(--x.b<0)x.b=0}return 0},
axl(d,e,f){var x,w,v,u,t,s,r,q,p=this
for(x=f.$flags|0,w=0,v=0;v<d;){u=p.PI(e)
if(u===-1)return-1
t=0
switch(u){case 16:s=p.lF(2)
if(s===-1)return-1
s+=3
for(;r=s-1,s>0;s=r,v=q){q=v+1
x&2&&C.h(f)
f[v]=w}break
case 17:s=p.lF(3)
if(s===-1)return-1
s+=3
for(;r=s-1,s>0;s=r,v=q){q=v+1
x&2&&C.h(f)
f[v]=0}w=t
break
case 18:s=p.lF(7)
if(s===-1)return-1
s+=11
for(;r=s-1,s>0;s=r,v=q){q=v+1
x&2&&C.h(f)
f[v]=0}w=t
break
default:if(u<0||u>15)return-1
q=v+1
x&2&&C.h(f)
f[v]=u
v=q
w=u
break}}return 0}}
A.aEZ.prototype={}
A.aEY.prototype={}
A.aF_.prototype={
a9G(d,e){var x,w,v,u,t,s,r,q,p,o,n,m=A.b14(1,32768)
m.a3(120)
for(x=0;w=(x|0)>>>0,(30720+w)%31!==0;)++x
m.a3(w)
v=A.bvN(d)
u=A.qT(d,1,null,0)
w=A.b2j()
t=A.b2j()
s=A.b2j()
r=new Uint16Array(16)
q=new Uint32Array(573)
p=new Uint8Array(573)
o=A.b14(0,32768)
r=new A.aim(u,o,w,t,s,r,q,p)
if(e==null||e===-1)e=6
q=!0
q=e>9
if(q)C.a0(A.Fu("Invalid Deflate parameter"))
$.mu.b=r.ass(e)
q=new Uint16Array(1146)
r.p2=q
p=new Uint16Array(122)
r.p3=p
n=new Uint16Array(78)
r.p4=n
r.at=15
r.as=32768
r.ax=32767
r.dx=15
r.db=32768
r.dy=32767
r.fr=5
r.ay=new Uint8Array(65536)
r.CW=new Uint16Array(32768)
r.cx=new Uint16Array(32768)
r.y2=16384
r.f=new Uint8Array(65536)
r.r=65536
r.b_=16384
r.y1=49152
r.ok=e
r.w=r.x=r.p1=0
r.e=113
w.a=q
w.c=$.bfy()
t.a=p
t.c=$.bfx()
s.a=n
s.c=$.bfw()
r.af=r.a_=0
r.a8=8
r.a1W()
r.ayb()
r.aqb(4)
r.EX()
m.fF(y.L.a(J.c6(D.o.ga1(o.c),0,o.a)))
m.bE(v)
w=J.c6(D.o.ga1(m.c),0,m.a)
return w},
l7(d){return this.a9G(d,null)}}
A.Zu.prototype={$ib8:1}
A.Ye.prototype={$ib8:1}
A.AA.prototype={
$5$bottomRight$original$outputFormat$shape$topLeft(d,e,f,g,h){return this.aeu(d,e,f,g,h)},
aeu(d,e,f,g,h){var x=0,w=C.x(y.D),v,u=this,t,s,r,q,p
var $async$$5$bottomRight$original$outputFormat$shape$topLeft=C.t(function(i,j){if(i===1)return C.u(j,w)
for(;;)switch(x){case 0:p=u.aTk(e,h,d)
if(p!=null)throw C.f(p)
t=h.a
s=d.a-t
r=h.b
q=d.b-r
switch(g.a){case 0:t=u.aTh(e,f,new C.C(s,q),h)
break
case 1:t=u.aK3(e,new C.i(t+s/2,r+q/2),f,Math.min(s,q)/2)
break
default:t=null}v=t
x=1
break
case 1:return C.v(v,w)}})
return C.w($async$$5$bottomRight$original$outputFormat$shape$topLeft,w)}}
A.XQ.prototype={
gaTg(){return $.bgU()},
gaK2(){return $.bgR()},
gaTj(){return $.bgV()},
aTh(d,e,f,g){return this.gaTg().$4$outputFormat$size$topLeft(d,e,f,g)},
aK3(d,e,f,g){return this.gaK2().$4$center$outputFormat$radius(d,e,f,g)},
aTk(d,e,f){return this.gaTj().$3(d,e,f)}}
A.h4.prototype={
I(){return"ImageFormat."+this.b}}
A.Iu.prototype={$ib8:1}
A.jF.prototype={}
A.XS.prototype={
I(){return"ImageShape."+this.b}}
A.agn.prototype={
aR0(d,e,f,g,h){var x,w,v=g.a,u=d.c,t=Math.max(v,Math.min(d.a+e,u-40)),s=g.b,r=d.d,q=Math.min(Math.max(d.b+f,s),r-40)
if(h==null)return new C.y(t,q,u,r)
else if(Math.abs(e)>Math.abs(f)){x=u-t
w=x/h
if(r-w<s){w=r-s
x=w*h}return new C.y(u-x,r-w,u,r)}else{w=r-q
x=w*h
if(u-x<v){x=u-v
w=x/h}return new C.y(u-x,r-w,u,r)}},
aR1(d,e,f,g,h){var x,w,v=g.b,u=d.d,t=Math.min(Math.max(d.b+f,v),u-40),s=g.c,r=d.a,q=Math.max(Math.min(d.c+e,s),r+40)
if(h==null)return new C.y(r,t,q,u)
else if(Math.abs(e)>Math.abs(f)){x=q-r
w=x/h
if(u-w<v){w=u-v
x=w*h}v=u-w
return new C.y(r,v,r+x,v+w)}else{w=u-t
x=w*h
if(r+x>s){x=s-r
w=x/h}return new C.y(r,u-w,r+x,u)}},
aQY(d,e,f,g,h){var x,w,v=g.a,u=d.c,t=Math.max(v,Math.min(d.a+e,u-40)),s=g.d,r=d.b,q=Math.max(Math.min(d.d+f,s),r+40)
if(h==null)return new C.y(t,r,u,q)
else if(Math.abs(e)>Math.abs(f)){x=u-t
w=x/h
if(r+w>s){w=s-r
x=w*h}return new C.y(u-x,r,u,r+w)}else{w=q-r
x=w*h
if(u-x<v){x=u-v
w=x/h}return new C.y(u-x,r,u,r+w)}},
aQZ(d,e,f,g,h){var x,w,v=g.c,u=d.a,t=Math.min(v,Math.max(d.c+e,u+40)),s=g.d,r=d.b,q=Math.max(Math.min(d.d+f,s),r+40)
if(h==null)return new C.y(u,r,t,q)
else if(Math.abs(e)>Math.abs(f)){x=t-u
w=x/h
if(r+w>s){w=s-r
x=w*h}return new C.y(u,r,u+x,r+w)}else{w=q-r
x=w*h
if(u+x>v){x=v-u
w=x/h}return new C.y(u,r,u+x,r+w)}}}
A.Xl.prototype={
TD(d,e){var x=d.a,w=x/e,v=(d.b-w)/2
return new C.y(0,v,0+x,v+(v+w-v))},
ab8(d,e,f,g){var x,w,v,u,t=e.d-e.b
if((e.c-e.a)/t>f)x=new C.C(t*f*g,t*g)
else{t=d.a
x=new C.C(t*g,t/f*g)}t=x.a
w=(d.a-t)/2
v=x.b
u=(d.b-v)/2
return new C.y(w,u,w+t,u+v)},
Wx(d,e){return d.a/e.a}}
A.a2K.prototype={
TD(d,e){var x=d.b,w=x*e,v=(d.a-w)/2
return new C.y(v,0,v+(v+w-v),0+x)},
ab8(d,e,f,g){var x,w,v,u,t=e.c-e.a
if(t/(e.d-e.b)<f)x=new C.C(t*g,t/f*g)
else{t=d.b
x=new C.C(t*f*g,t*g)}t=x.a
w=(d.a-t)/2
v=x.b
u=(d.b-v)/2
return new C.y(w,u,w+t,u+v)},
Wx(d,e){return d.b/e.b}}
A.ahB.prototype={}
A.ahC.prototype={
gaRg(){var x=this.a
x===$&&C.a()
return x},
gaRa(){var x=this.c
x===$&&C.a()
return x},
aRh(d){return this.gaRg().$1(d)},
aRb(d){return this.gaRa().$1(d)}}
A.uP.prototype={
I(){return"CropStatus."+this.b}}
A.Vr.prototype={
G(d){return C.mP(new A.ahD(this))}}
A.Oe.prototype={
ad(){return new A.Of()},
aRi(d){return this.d.$1(d)}}
A.Of.prototype={
aD(){var x,w,v,u=this
u.aR()
x=u.a
w=x.w
u.d=w
v=new A.ahC()
v.a=u.gapD()
v.c=new A.aKf(u)
w.a=v
x=x.db
v=y.q
w=C.b([],v)
v=C.b([],v)
u.f!==$&&C.b5()
u.f=new A.anv(w,v,x)},
bB(){var x=this,w=x.a,v=w.fr
x.G3(w.dy,w.c,v).bR(new A.aKe(x),y.as)
x.d1()},
tH(d){this.N(new A.aK2(this,d))
this.a.toString},
G3(d,e,f){return this.aBp(d,e,f)},
aBp(d,e,f){var x=0,w=C.x(y.aH),v,u=this,t,s,r,q
var $async$G3=C.t(function(g,h){if(g===1)return C.u(h,w)
for(;;)switch(x){case 0:if(J.d(u.y,f)&&u.Q===e&&J.d(u.z,d)){v=u.r
x=1
break}u.y=f
u.z=d
u.Q=e
t=u.c
t.toString
u.e=new A.BB(C.b0(t,null,y.w).w.a,!1,u.a.e)
s=d.$1(e)
r=u.as=C.aYo(A.bvg(),[u.a.fr,s,e],null,y.W,y.Z)
x=3
return C.n(r,$async$G3)
case 3:q=h
if(u.c==null){v=null
x=1
break}if(u.as===r){u.r=q
u.as=null
u.w=s
v=q
x=1
break}v=null
x=1
break
case 1:return C.v(v,w)}})
return C.w($async$G3,w)},
aDy(){var x,w,v,u=this
u.N(new A.aK1(u))
x=u.a.f
A:{w=u.e
w===$&&C.a()
y.P.a(w)
v=w.a
v=x.a.$2(new C.y(0,0,0+v.a,0+v.b),w.r)
u.tH(w.tV(v))
break A}u.a.toString},
ES(d){return this.apE(!1)},
apE(d){var x=0,w=C.x(y.b9),v=1,u=[],t=this,s,r,q,p,o,n,m,l,k
var $async$ES=C.t(function(e,f){if(e===1){u.push(f)
x=v}for(;;)switch(x){case 0:t.a.z.$1(B.k3)
s=C.cf()
v=3
o=t.a.dx
n=t.r.a
m=t.e
m===$&&C.a()
x=6
return C.n(C.aYo(A.bvf(),[o,n,y.P.a(m).gaTi(),!1,t.w],null,y.j,y.D),$async$ES)
case 6:r=f
s.b=new A.Gx(r)
v=1
x=5
break
case 3:v=2
k=u.pop()
q=C.Z(k)
p=C.aA(k)
s.b=new A.Gw(q)
x=5
break
case 2:x=1
break
case 5:o=t.a
o.toString
o.aRi(s.bi())
t.a.z.$1(B.i3)
return C.v(null,w)
case 1:return C.u(u.at(-1),w)}})
return C.w($async$ES,w)},
avy(d){var x,w,v,u=this
if(y.C.b(d)){x=new C.cO(Date.now(),0,!1)
w=u.ax
if(w==null||D.c.bc(x.fw(w).a,1000)>500){u.ax=x
w=u.f
w===$&&C.a()
v=u.e
v===$&&C.a()
w.xP(y.P.a(v))}if(d.gkF().b>0){w=u.e
w===$&&C.a()
u.YN(y.P.a(w).w-u.a.fx,d.gdD())}else if(d.gkF().b<0){w=u.e
w===$&&C.a()
u.YN(y.P.a(w).w+u.a.fx,d.gdD())}}},
YN(d,e){this.a.toString
this.N(new A.aK0(this,d,e))},
G(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m=o.e
m===$&&C.a()
m=m.gabK()
x=o.a
if(!m)m=C.cA(x.CW,n,n)
else{m=x.ay
x=x.as
w=y.w
v=C.b0(d,n,w).w
w=C.b0(d,n,w).w
u=y.P
t=u.a(o.e).r
s=t.a
r=t.b
q=o.a
p=y.G
p=C.b([C.r8(D.cM,C.ib(n,C.bM(n,new C.c3(D.ai,n,D.aO,D.w,C.b([new C.cb(1/0,1/0,n,n),C.eb(n,C.mG(q.c,n,q.go,D.hH,!1,t.d-r,n,t.c-s),n,n,s,n,r,n)],p),n),D.r,x,n,n,n,w.a.b,n,n,n,n,v.a.a),D.O,!1,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,n,!1,D.bZ),n,n,n,n,n,n,o.gavx(),n)],p)
x=o.a
x.toString
w=u.a(o.e)
p.push(new C.en(!0,C.V9(C.bM(n,n,D.r,x.Q,n,n,n,1/0,n,n,n,n,1/0),D.aM,new A.Vs(w.f,x.at,n)),n))
o.a.toString
x=u.a(o.e).f
w=x.a
v=x.b
p.push(C.eb(n,C.ib(n,C.bM(n,n,D.r,D.G,n,n,n,x.d-v,n,n,n,n,x.c-w),D.O,!1,n,n,n,n,n,n,n,n,n,n,new A.aK3(o),new A.aK4(o),n,n,n,n,n,n,n,n,n,n,n,n,n,n,!1,D.bZ),n,n,w,n,v,n))
x=u.a(o.e).f
o.a.toString
p.push(C.eb(n,C.ib(n,B.k8,D.O,!1,n,n,n,n,n,n,n,n,n,n,new A.aK5(o),new A.aK6(o),n,n,n,n,n,n,n,n,n,n,n,n,n,n,!1,D.bZ),n,n,x.a-16,n,x.b-16,n))
x=u.a(o.e).f
o.a.toString
p.push(C.eb(n,C.ib(n,B.k8,D.O,!1,n,n,n,n,n,n,n,n,n,n,new A.aK7(o),new A.aK8(o),n,n,n,n,n,n,n,n,n,n,n,n,n,n,!1,D.bZ),n,n,x.c-16,n,x.b-16,n))
x=u.a(o.e).f
o.a.toString
p.push(C.eb(n,C.ib(n,B.k8,D.O,!1,n,n,n,n,n,n,n,n,n,n,new A.aK9(o),new A.aKa(o),n,n,n,n,n,n,n,n,n,n,n,n,n,n,!1,D.bZ),n,n,x.a-16,n,x.d-16,n))
x=u.a(o.e).f
o.a.toString
p.push(C.eb(n,C.ib(n,B.k8,D.O,!1,n,n,n,n,n,n,n,n,n,n,new A.aKb(o),new A.aKc(o),n,n,n,n,n,n,n,n,n,n,n,n,n,n,!1,D.bZ),n,n,x.c-16,n,x.d-16,n))
m=new C.c3(D.ai,n,D.aO,m,p,n)}return m}}
A.zG.prototype={}
A.BB.prototype={
aSA(d){var x=this.a,w=d.gnC()<x.gnC()?new A.a2K():new A.Xl()
return A.b8O(this.c,D.ac,w.TD(x,d.gnC()),d,D.j,1,x,!1)},
gabK(){return!1}}
A.KD.prototype={
gaby(){var x=this,w=x.z
return w===$?x.z=x.e.gnC()<x.a.gnC():w},
gqF(){var x,w=this,v=w.Q
if(v===$){x=w.gaby()?new A.a2K():new A.Xl()
w.Q!==$&&C.ap()
v=w.Q=x}return v},
gafu(){var x,w=this,v=w.as
if(v===$){x=w.gqF().Wx(w.e,w.a)
w.as!==$&&C.ap()
w.as=x
v=x}return v},
gaTi(){var x,w,v,u,t,s,r,q=this,p=q.at
if(p===$){x=q.f
w=x.a
v=q.r
u=Math.max(0,w-v.a)
t=q.gafu()
s=q.w
u=u*t/s
r=x.b
v=Math.max(0,r-v.b)*t/s
q.at!==$&&C.ap()
p=q.at=new C.y(u,v,u+(x.c-w)*t/s,v+(x.d-r)*t/s)}return p},
aLO(d,e){var x=this,w=d==null?1:d,v=x.gqF()
return x.tV(v.ab8(x.a,x.r,w,1))},
afn(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=this,j=k.a,i=k.e
if(k.gaby()){j=j.b
x=new C.C(j*i.gnC(),j)}else{j=j.a
x=new C.C(j,j/i.gnC())}j=k.f
i=j.c
w=j.a
v=x.a
u=j.d
j=j.b
t=x.b
d=Math.max(d,Math.max((i-w)/v,(u-j)/t))
if(k.w===d)return k
s=v*d
v=e==null
if(v)r=0.5
else{q=k.r
p=q.a
r=(e.a-p)/(q.c-p)}q=k.r
p=q.a
o=t*d
if(v)n=0.5
else{v=q.b
n=(e.b-v)/(q.d-v)}v=q.b
m=Math.max(Math.min(w,p-(s-(q.c-p))*r),i-s)
l=Math.max(Math.min(j,v-(o-(q.d-v))*n),u-o)
return k.aLp(new C.y(m,l,m+s,l+o),d)},
S5(d,e,f,g){var x=this,w=e==null?x.r:e,v=d==null?x.f:d,u=f==null?x.w:f
return A.b8O(x.c,v,w,x.e,x.x,u,x.a,!1)},
aLp(d,e){return this.S5(null,d,e,null)},
tV(d){return this.S5(d,null,null,null)},
aKQ(d){return this.S5(null,d,null,null)},
gabK(){return!0}}
A.uO.prototype={}
A.Gx.prototype={}
A.Gw.prototype={}
A.W4.prototype={
G(d){var x=null
return C.bM(x,C.cA(C.kf(C.bH(32),C.bM(x,x,D.r,D.l,x,x,x,16,x,x,x,x,16),D.aM),x,x),D.r,D.G,x,x,x,32,x,x,x,x,32)}}
A.anv.prototype={
xP(d){this.a.push(d)
D.d.ae(this.b)}}
A.aEQ.prototype={}
A.Vs.prototype={
Dq(d){var x,w,v,u,t,s,r,q=null,p=$.a1().r,o=y.v,n=new C.bT(p,D.U,q,q,C.b([],o))
o=new C.bT(p,D.U,q,q,C.b([],o))
p=this.b
x=p.a
w=p.b
v=this.c
u=w+v
o.av(new C.ep(x,u))
t=x+v
o.AH(new C.i(t,w),new C.aE(v,v))
s=p.c
r=s-v
o.av(new C.c5(r,w))
o.AH(new C.i(s,u),new C.aE(v,v))
p=p.d
u=p-v
o.av(new C.c5(s,u))
o.AH(new C.i(r,p),new C.aE(v,v))
o.av(new C.c5(t,p))
o.AH(new C.i(x,u),new C.aE(v,v))
o.av(new C.nQ())
n.Hk(o,D.j)
n.av(new C.fY(new C.y(0,0,0+d.a,0+d.b)))
n.sxi(D.lo)
return n},
E1(d){return!0}}
A.qm.prototype={}
A.uN.prototype={
ad(){return new A.Og(new A.ahB(),B.OS)}}
A.Og.prototype={
gQb(){var x=this.e
return x===$?this.e=D.d.gab(this.a.e):x},
azm(d){var x,w,v,u=this,t=null
A:{x=d instanceof A.Gx
w=x?d.a:t
if(x){x=u.c
x.toString
C.bN(x,!1).e0(w)
break A}x=d instanceof A.Gw
v=x?d.a:t
if(x){u.N(new A.aKg(u))
x=u.c
x.toString
C.dD(x,"Could not crop this photo: "+C.m(v),t,D.aL,t)}}},
aF0(d){var x
this.N(new A.aKh(this,d))
x=this.d.a
x===$&&C.a()
x.aRb(d.b)},
G(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=this,h=null,g=C.R(i.a.d,h,h,h,h,B.afm,h,h)
g=C.iF(h,D.t,h,D.vI,C.hR(h,h,h,D.vN,h,h,new A.aKk(d),h,h,h,"Cancel"),g,h,h)
x=i.a.c
w=i.gQb()
v=D.t.bN(0.6)
u=$.bgT()
t=$.bgS()
s=y.G
u=C.b([C.bF(new C.aD(D.c7,new A.Vr(x,i.gazl(),w.b,new A.aEQ(new A.aKl(i)),i.d,new A.aKm(i),v,D.t,D.Na,t,u,h),h),1,h),C.R("Drag the corners to choose the part to keep",h,h,h,h,C.a7(h,h,D.l.bN(0.7),h,h,h,h,h,h,h,h,12,h,h,h,h,h,!0,h,h,h,h,h,h,h,h),h,h),D.bz],s)
if(i.a.e.length>1){x=C.b([],s)
for(w=i.a.e,v=w.length,t=y.cR,r=0;r<v;++r){q=w[r]
p=i.e
if(p===$){p=i.e=D.d.gab(i.a.e)
o=p}else o=p
n=q===p?D.t:D.l
n=C.c0(q.c,n,h,18)
m=C.R(q.a,h,h,h,h,h,h,h)
l=q===o
k=i.f!==B.i3?h:new A.aKn(i,q)
j=l?D.t:D.l
x.push(new C.aD(D.d3,C.b_M(n,new C.ba(new A.aKo(),t),m,new C.F(!0,j,h,h,h,h,h,D.bJ,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h,h),k,l,!1,new C.aP(D.l.bN(0.3),1,D.C,-1)),h))}u.push(C.j5(C.aU(x,D.q,D.k,D.n,0),h,D.O,h,D.nV,h,D.an))}x=C.rj(h,h,h,h,h,h,h,h,h,D.l,h,h,D.nU,h,h,new C.aP(D.l.bN(0.5),1,D.C,-1),h,h,h,h)
x=C.bF(C.JU(B.aiW,i.f===B.k3?h:new A.aKp(i,d),x),1,h)
w=C.alc(D.l,h,h,D.t,h,D.nU,h,h,h,h)
v=i.f
t=v!==B.i3?h:new A.aKq(i)
v=v===B.k3
n=v?B.acO:B.U6
u.push(new C.aD(B.QM,C.aU(C.b([x,D.dx,C.bF(C.qB(n,C.R(v?"Cropping\u2026":"Crop",h,h,h,h,D.dC,h,h),t,w),1,h)],s),D.q,D.k,D.n,0),h))
return C.fO(g,D.t,C.hz(!0,C.aM(u,D.q,D.k,D.n),D.J,!0),h,h)}}
A.Ux.prototype={
I(){return"BlendMode."+this.b}}
A.hj.prototype={
I(){return"BmpCompression."+this.b}}
A.ag1.prototype={}
A.ul.prototype={
Ye(d,e){var x,w,v,u,t,s,r,q=this,p=q.d,o=p<=40
if(o){x=q.r
x=x===B.jv||x===B.mQ}else x=!0
if(x){x=q.as=d.Y()
w=A.aYr(x)
q.CW=w
v=D.c.dl(x,w)
x=v>0
q.cx=x?255/v:0
w=q.at=d.Y()
u=A.aYr(w)
q.cy=u
t=D.c.dl(w,u)
q.db=x?255/t:0
w=q.ax=d.Y()
u=A.aYr(w)
q.dx=u
s=D.c.dl(w,u)
q.dy=x?255/s:0
if(!o||q.r===B.mQ){o=q.ay=d.Y()
x=A.aYr(o)
q.fr=x
r=D.c.dl(o,x)
q.fx=r>0?255/r:0}else if(q.f===16){q.ay=4278190080
q.fr=24
q.fx=1}else{q.ay=4278190080
q.fr=24
q.fx=1}}else if(q.f===16){q.as=31744
q.CW=10
q.cx=8.225806451612904
q.at=992
q.cy=5
q.db=8.225806451612904
q.ax=31
q.dx=0
q.dy=8.225806451612904
q.fx=q.fr=q.ay=0}else{q.as=16711680
q.CW=16
q.cx=1
q.at=65280
q.cy=8
q.db=1
q.ax=255
q.dx=0
q.dy=1
q.ay=4278190080
q.fr=24
q.fx=1}o=d.d
d.d=o+(p-(o-q.fy))
if(q.f<=8)q.aT6(d)},
gBX(){var x=this.d
if(x!==40)if(x===124){x=this.ay
x===$&&C.a()
x=x===0}else x=!1
else x=!0
return x},
gaG(){return Math.abs(this.c)},
aT6(d){var x,w,v,u,t,s=this,r=s.z
if(r===0)r=D.c.c4(1,s.f)
s.ch=new C.kC(new Uint8Array(r*3),r,3)
for(x=0;x<r;++x){w=J.q(d.a,d.d++)
v=J.q(d.a,d.d++)
u=J.q(d.a,d.d++)
t=J.q(d.a,d.d++)
s.ch.DX(x,u,v,w,t)}},
aM1(d,e){var x,w,v,u,t,s,r,q,p,o=this
if(o.ch!=null){x=o.f
if(x===1){w=d.bp()
for(v=7;v>=0;--v)e.$4(D.c.k0(w,v)&1,0,0,0)
return}else if(x===2){w=d.bp()
for(v=6;v>=0;v-=2)e.$4(D.c.k0(w,v)&2,0,0,0)}else if(x===4){w=d.bp()
e.$4(D.c.L(w,4)&15,0,0,0)
e.$4(w&15,0,0,0)
return}else if(x===8){e.$4(d.bp(),0,0,0)
return}}x=o.r
if(x===B.jv&&o.f===32){u=d.Y()
x=o.as
x===$&&C.a()
t=o.CW
t===$&&C.a()
t=D.c.dl((u&x)>>>0,t)
x=o.cx
x===$&&C.a()
s=D.b.B(t*x)
x=o.at
x===$&&C.a()
t=o.cy
t===$&&C.a()
t=D.c.dl((u&x)>>>0,t)
x=o.db
x===$&&C.a()
r=D.b.B(t*x)
x=o.ax
x===$&&C.a()
t=o.dx
t===$&&C.a()
t=D.c.dl((u&x)>>>0,t)
x=o.dy
x===$&&C.a()
q=D.b.B(t*x)
if(o.gBX())p=255
else{x=o.ay
x===$&&C.a()
t=o.fr
t===$&&C.a()
t=D.c.dl((u&x)>>>0,t)
x=o.fx
x===$&&C.a()
p=D.b.B(t*x)}return e.$4(s,r,q,p)}else{t=o.f
if(t===32&&x===B.mP){q=d.bp()
r=d.bp()
s=d.bp()
p=d.bp()
return e.$4(s,r,q,o.gBX()?255:p)}else if(t===24){q=d.bp()
r=d.bp()
return e.$4(d.bp(),r,q,255)}else if(t===16){u=d.aQ()
x=o.as
x===$&&C.a()
t=o.CW
t===$&&C.a()
t=D.c.dl((u&x)>>>0,t)
x=o.cx
x===$&&C.a()
s=D.b.B(t*x)
x=o.at
x===$&&C.a()
t=o.cy
t===$&&C.a()
t=D.c.dl((u&x)>>>0,t)
x=o.db
x===$&&C.a()
r=D.b.B(t*x)
x=o.ax
x===$&&C.a()
t=o.dx
t===$&&C.a()
t=D.c.dl((u&x)>>>0,t)
x=o.dy
x===$&&C.a()
q=D.b.B(t*x)
if(o.gBX())p=255
else{x=o.ay
x===$&&C.a()
t=o.fr
t===$&&C.a()
t=D.c.dl((u&x)>>>0,t)
x=o.fx
x===$&&C.a()
p=D.b.B(t*x)}return e.$4(s,r,q,p)}else throw C.f(C.aS("Unsupported bitsPerPixel ("+t+") or compression ("+x.k(0)+")."))}}}
A.FI.prototype={
gb9(){return B.UM},
k5(d){var x,w=null
if(!A.b_E(A.bv(d,!1,w,0)))return w
x=A.bv(d,!1,w,0)
this.a=x
return this.b=A.bhK(x,w)},
fv(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=null,e=g.b
if(e==null)return new C.e4(f,f,f,f,0,D.aq,0,0)
x=g.a
x===$&&C.a()
w=e.a.b
w===$&&C.a()
x.d=w
v=e.f
w=e.b
u=D.c.bc(w*v+31,32)*4
x=g.c
if(x)t=4
else if(v===1||v===4||v===8)t=1
else{s=v===32?4:3
t=s}if(x)r=D.x
else if(v===1)r=D.co
else{if(v===2)s=D.c9
else if(v===4)s=D.cp
else s=D.x
r=s}q=x?f:e.ch
p=C.dS(f,f,r,0,D.aq,e.gaG(),f,0,t,q,D.x,w,!1)
for(o=p.gaG()-1,x=e.c,w=1/x<0,s=x<0,x=x===0;o>=0;--o){n={}
if(!(x?w:s))m=o
else{l=p.a
l=l==null?f:l.b
m=(l==null?0:l)-1-o}l=g.a
k=l.ft(u)
l.d=l.d+(k.c-k.d)
l=p.a
j=l==null
i=j?f:l.a
if(i==null)i=0
n.a=0
h=j?f:l.dj(0,m,f)
if(h==null)h=new C.dU()
while(n.a<i)e.aM1(k,new A.ag_(n,g,i,e,h))}return p},
i7(d,e){if(this.k5(d)==null)return null
return this.fv(0)},
d3(d){return this.i7(d,null)}}
A.ais.prototype={}
A.ag0.prototype={
l7(c0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4=null,b5=C.ij(!1,8192),b6=c0.giI(),b7=c0.a,b8=b7==null?b4:b7.gc0(),b9=c0.gb9()
b7=b9===D.co
if(b7&&b6===1&&b8==null){b8=new C.kC(new Uint8Array(6),2,3)
b8.jn(0,0,0,0)
b8.jn(1,255,255,255)}else if(b7&&b6===2){c0=c0.aKz(D.c9,1,!0)
b7=c0.a
b8=b7==null?b4:b7.gc0()}else if(b7&&b6===3&&b8==null){c0=c0.tU(D.cp,!0)
b7=c0.a
b8=b7==null?b4:b7.gc0()}else if(b7&&b6===4)c0=c0.AX(D.x,4)
else{b7=b9===D.c9
if(b7&&b6===1&&b8==null){c0=c0.tU(D.c9,!0)
b7=c0.a
b8=b7==null?b4:b7.gc0()}else if(b7&&b6===2){c0=c0.tU(D.x,!0)
b7=c0.a
b8=b7==null?b4:b7.gc0()}else if(b7&&b6===3&&b8==null){c0=c0.tU(D.x,!0)
b7=c0.a
b8=b7==null?b4:b7.gc0()}else if(b7&&b6===4){c0=c0.tU(D.x,!0)
b7=c0.a
b8=b7==null?b4:b7.gc0()}else{b7=b9===D.cp
if(b7&&b6===1&&b8==null){c0=c0.tU(D.x,!0)
b7=c0.a
b8=b7==null?b4:b7.gc0()}else if(b7&&b6===2)c0=c0.AX(D.x,3)
else if(b7&&b6===3&&b8==null)c0=c0.AX(D.x,3)
else if(b7&&b6===4)c0=c0.AX(D.x,4)
else{b7=b9===D.x
if(b7&&b6===1&&b8==null)c0=c0.tU(D.x,!0)
else if(b7&&b6===2)c0.AX(D.x,3)
else if(c0.gjH())c0=c0.j8(D.x)
else if(c0.glc()&&c0.giI()===4)c0=c0.AW(4)}}}b7=c0.gi4()
x=c0.a
w=b7*x.c
if(w===12)w=16
b7=w>8
v=b7?B.jv:B.mP
x=x.gkz()
u=x
if(u==null)u=0
t=D.c.bc(c0.gbJ()*w+31,32)*4
s=t-u
r=s>0?C.aT(s,255,!1,y.p):b4
q=t*c0.gaG()
p=b7?124:40
o=p+14
x=c0.a
x=x==null?b4:x.gc0()
x=x==null?b4:x.a
n=(x==null?0:x)*4
m=o+n
l=m-m
b5.ee(19778)
b5.bE(q+o+n+l)
b5.bE(0)
b5.bE(m)
b5.bE(p)
b5.bE(c0.gbJ())
b5.bE(c0.gaG())
b5.ee(1)
b5.ee(w)
b5.bE(v.a)
b5.bE(q)
b5.bE(11811)
b5.bE(11811)
x=w===8
b5.bE(x?255:0)
b5.bE(x?255:0)
if(b7){b7=w===16
k=b7?15:255
j=b7?240:65280
i=b7?3840:16711680
h=b7?61440:4278190080
b5.bE(i)
b5.bE(j)
b5.bE(k)
b5.bE(h)
b5.bE(1934772034)
b5.bE(0)
b5.bE(0)
b5.bE(0)
b5.bE(0)
b5.bE(0)
b5.bE(0)
b5.bE(0)
b5.bE(0)
b5.bE(0)
b5.bE(0)
b5.bE(0)
b5.bE(0)
b5.bE(2)
b5.bE(0)
b5.bE(0)
b5.bE(0)}b7=w===1
g=!b7
if(!g||w===2||w===4||x)if(b8!=null){f=b8.a
for(e=0;e<f;++e){b5.a3(D.b.B(b8.il(e)))
b5.a3(D.b.B(b8.im(e)))
b5.a3(D.b.B(b8.io(e)))
b5.a3(0)}}else if(b7){b5.a3(0)
b5.a3(0)
b5.a3(0)
b5.a3(0)
b5.a3(255)
b5.a3(255)
b5.a3(255)
b5.a3(0)}else if(w===2)for(e=0;e<4;++e){d=e*85
b5.a3(d)
b5.a3(d)
b5.a3(d)
b5.a3(0)}else if(w===4)for(e=0;e<16;++e){d=e*17
b5.a3(d)
b5.a3(d)
b5.a3(d)
b5.a3(0)}else if(x)for(e=0;e<256;++e){b5.a3(e)
b5.a3(e)
b5.a3(e)
b5.a3(0)}for(a0=l;a1=a0-1,a0>0;a0=a1)b5.a3(0)
if(!g||w===2||w===4||x){x=c0.a
x=x==null?b4:J.bhi(x.ga1(x))
a2=(x==null?0:x)-u
a3=c0.gaG()
for(x=r!=null,g=w===4,a4=w===2,a5=0;a5<a3;++a5){a6=c0.a
a6=a6==null?b4:a6.ga1(a6)
if(a6==null)a6=D.o.ga1(new Uint8Array(0))
a7=J.c6(a6,a2,u)
if(b7)b5.fF(a7)
else if(a4){f=a7.length
for(a8=0;a8<f;++a8){a9=a7[a8]
b5.a3((a9&15)<<4|a9>>>4)}}else if(g){f=a7.length
for(a8=0;a8<f;++a8){a9=a7[a8]
b5.a3(a9>>>4<<4|a9&15)}}else b5.fF(a7)
if(x)b5.fF(r)
a2-=u}return J.c6(D.o.ga1(b5.c),0,b5.a)}b0=c0.giI()===4
a3=c0.gaG()
b1=c0.gbJ()
if(w===16)for(a5=a3-1,b7=r!=null,b2=b4;a5>=0;--a5){x=c0.a
b2=x==null?b4:x.dj(0,a5,b2)
if(b2==null)b2=new C.dU()
for(b3=0;b3<b1;++b3){b5.a3((D.b.B(b2.gak())<<4|D.b.B(b2.gal()))>>>0)
b5.a3((D.b.B(b2.gan())<<4|D.b.B(b2.ga6()))>>>0)
b2.q()}if(b7)b5.fF(r)}else for(a5=a3-1,b7=r!=null,b2=b4;a5>=0;--a5){x=c0.a
b2=x==null?b4:x.dj(0,a5,b2)
if(b2==null)b2=new C.dU()
for(b3=0;b3<b1;++b3){b5.a3(C.bl(b2.gal()))
b5.a3(C.bl(b2.gak()))
b5.a3(C.bl(b2.ga6()))
if(b0)b5.a3(C.bl(b2.gan()))
b2.q()}if(b7)b5.fF(r)}return J.c6(D.o.ga1(b5.c),0,b5.a)}}
A.ai8.prototype={}
A.ai9.prototype={
gb9(){return B.vY}}
A.Wy.prototype={}
A.Y2.prototype={
Cs(){return this.w},
me(d,e,f,g,h){throw C.f(C.aS("B44 compression not yet supported."))},
yb(d,e,f){return this.me(d,e,f,null,null)},
k(d){return C.m(this.r)+" "+this.x}}
A.A6.prototype={
I(){return"ExrChannelType."+this.b}}
A.v5.prototype={
I(){return"ExrChannelName."+this.b}}
A.Wz.prototype={
gaLW(){var x=this.c
x===$&&C.a()
return x},
alz(d){var x=this,w=d.CM()
x.a=w
if(w.length===0)return
x.c=B.ZJ[d.Y()]
d.bp()
d.d+=3
x.f=d.Y()
x.r=d.Y()
w=x.a
if(w==="R"){x.w=!0
x.b=B.RF}else if(w==="G"){x.w=!0
x.b=B.RG}else if(w==="B"){x.w=!0
x.b=B.RH}else if(w==="A"){x.w=!0
x.b=B.RI}else{x.w=!1
x.b=B.RJ}switch(x.c.a){case 0:x.d=4
break
case 1:x.d=2
break
case 2:x.d=4
break
default:throw C.f(C.aS("EXR Invalid pixel type: "+x.gaLW().k(0)))}}}
A.ll.prototype={
I(){return"ExrCompressorType."+this.b}}
A.akV.prototype={
me(d,e,f,g,h){throw C.f(C.aS("Unsupported compression type"))},
yb(d,e,f){return this.me(d,e,f,null,null)}}
A.aoD.prototype={}
A.WA.prototype={}
A.akX.prototype={
alA(d){var x,w,v,u,t=this,s=A.bv(d,!1,null,0)
if(s.Y()!==20000630)throw C.f(C.aS("File is not an OpenEXR image file."))
x=t.d=s.bp()
if(x!==2)throw C.f(C.aS("Cannot read version "+x+" image files."))
x=t.e=s.ma()
if((x&4294967289)>>>0!==0)throw C.f(C.aS("The file format version number's flag field contains unrecognized flags."))
if((x&16)===0){w=t.c
v=A.b7k(w.length,(x&2)!==0,s)
if(v.w>0)w.push(v)}else for(x=t.c;;){v=A.b7k(x.length,(t.e&2)!==0,s)
if(v.w<=0)break
x.push(v)}x=t.c
w=x.length
if(w===0)throw C.f(C.aS("Error reading image header"))
for(u=0;u<x.length;x.length===w||(0,C.G)(x),++u)x[u].aT5(s)
t.aCR(s)},
aCR(d){var x,w,v,u,t=this
for(x=t.c,w=x.length,v=0;v<x.length;x.length===w||(0,C.G)(x),++v){u=x[v]
t.a=Math.max(t.a,u.w)
t.b=Math.max(t.b,u.x)
if(u.db)t.aCY(u,d)
else t.aCX(u,d)}},
aCY(b4,b5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2=null,b3=this.e
b3===$&&C.a()
x=(b3&16)!==0
b3=b4.b
b3.toString
w=b4.CW
v=b4.ay
u=A.aY(b5,b2,0)
t=b4.c
s=b4.a
r=0
q=0
for(;;){p=b4.k1
p.toString
if(!(r<p))break
o=0
for(;;){p=b4.id
p.toString
if(!(o<p))break
for(p=q!==0,n=0,m=0;n<b4.go[r];++n)for(l=0;l<b4.fy[o];++l,++m){if(p)break
u.d=v[q][m]
if(x)if(u.Y()!==s)throw C.f(C.aS("Invalid Image Data"))
k=u.Y()
j=u.Y()
u.Y()
u.Y()
i=u.ft(u.Y())
u.d=u.d+(i.c-i.d)
h=b4.dy
h.toString
g=j*h
f=b4.dx
f.toString
h=w.me(i,k*f,g,f,h)
e=h.length
d=new A.hs(h,0,e,0,!1)
a0=w.a
a1=w.b
a2=t.length
a3=0
a4=0
for(;;){if(!(a4<a1&&g<this.b))break
for(a5=0;a5<a2;++a5){if(a3>=e)break
a6=t[a5]
h=b4.dx
h.toString
a7=k*h
for(a8=0;a8<a0;++a8,++a7){h=a6.c
h===$&&C.a()
switch(h.a){case 1:h=d.aQ()
f=$.dQ
a9=(f!=null?f:C.em())[h]
break
case 2:a9=d.aQ()
break
case 0:a9=d.Y()
break
default:a9=b2}h=a6.d
h===$&&C.a()
a3+=h
h=a6.w
h===$&&C.a()
if(h){h=b3.a
b0=h==null?b2:h.dj(a7,g,b2)
if(b0==null)b0=new C.dU()
h=a6.b
h===$&&C.a()
b0.m(0,h.a,a9)}else{h=a6.a
h===$&&C.a()
f=b3.b
b1=f!=null?f.h(0,h):b2
if(b1!=null)b1.cE(a7,g,a9,0,0)}}}++a4;++g}}++o;++q}++r}},
aCX(a6,a7){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4=null,a5=this.e
a5===$&&C.a()
x=(a5&16)!==0
a5=a6.b
a5.toString
w=a6.CW
v=a6.ay[0]
u=a6.cx
t=A.aY(a7,a4,0)
for(s=v.length,r=a6.c,q=w!=null,p=0,o=0;o<s;++o){t.d=v[o]
if(x)if(t.Y()!==3.141592653589793)throw C.f(C.aS("Invalid Image Data"))
n=t.Y()
m=$.e8()
m.$flags&2&&C.h(m)
m[0]=n
n=$.hM()
m[0]=t.Y()
l=t.ft(n[0])
t.d=t.d+(l.c-l.d)
if(q){n=w.yb(l,0,p)
k=new A.hs(n,0,n.length,0,!1)}else k=l
j=k.c-k.d
i=r.length
h=0
for(;;){if(!(h<u&&p<this.b))break
g=a6.cy[p]
if(g>=j)break
for(f=0;f<i;++f){if(g>=j)break
e=r[f]
d=a6.w
for(a0=0;a0<d;++a0){n=e.c
n===$&&C.a()
switch(n.a){case 1:n=k.aQ()
m=$.dQ
a1=(m!=null?m:C.em())[n]
break
case 2:a1=k.aQ()
break
case 0:a1=k.Y()
break
default:a1=a4}n=e.d
n===$&&C.a()
g+=n
n=e.w
n===$&&C.a()
if(n){n=a5.a
a2=n==null?a4:n.dj(a0,p,a4)
if(a2==null)a2=new C.dU()
n=e.b
n===$&&C.a()
a2.m(0,n.a,a1)}else{n=e.a
n===$&&C.a()
m=a5.b
a3=m!=null?m.h(0,n):a4
if(a3!=null)a3.cE(a0,p,a1,0,0)}}}++h;++p}}}}
A.Hp.prototype={
alB(a4,a5,a6){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1=this,a2=null,a3=C.r(y.N,y.u)
for(x=a1.e,w=y.t,v=a1.c,u=D.dP;;){t=a6.CM()
if(t.length===0)break
a6.CM()
s=a6.Y()
r=a6.ft(s)
a6.d=a6.d+(r.c-r.d)
x.m(0,t,new A.Wy(s))
switch(t){case"channels":for(;;){q=new A.Wz()
q.alz(r)
p=q.a
p===$&&C.a()
if(p.length===0)break
o=q.w
o===$&&C.a()
if(o){++a1.d
p=q.c
p===$&&C.a()
if(p===B.ow)u=D.dP
else u=p===B.ox?D.ee:D.ef}else{o=q.c
o===$&&C.a()
if(o===B.ow){o=a1.w
n=a1.x
a3.m(0,p,new C.AB(new Uint16Array(o*n),o,n,1))}else if(o===B.ox){o=a1.w
n=a1.x
a3.m(0,p,new C.AC(new Float32Array(o*n),o,n,1))}else if(o===B.uI){o=a1.w
n=a1.x
a3.m(0,p,new C.AG(new Uint32Array(o*n),o,n,1))}}v.push(q)}break
case"chromaticities":p=new Float32Array(8)
a1.at=p
o=r.Y()
n=$.e8()
n.$flags&2&&C.h(n)
n[0]=o
o=$.u1()
p[0]=o[0]
p=a1.at
n[0]=r.Y()
m=o[0]
p.$flags&2&&C.h(p)
p[1]=m
m=a1.at
n[0]=r.Y()
p=o[0]
m.$flags&2&&C.h(m)
m[2]=p
p=a1.at
n[0]=r.Y()
m=o[0]
p.$flags&2&&C.h(p)
p[3]=m
m=a1.at
n[0]=r.Y()
p=o[0]
m.$flags&2&&C.h(m)
m[4]=p
p=a1.at
n[0]=r.Y()
m=o[0]
p.$flags&2&&C.h(p)
p[5]=m
m=a1.at
n[0]=r.Y()
p=o[0]
m.$flags&2&&C.h(m)
m[6]=p
p=a1.at
n[0]=r.Y()
o=o[0]
p.$flags&2&&C.h(p)
p[7]=o
break
case"compression":a1.ax=B.a08[J.q(r.a,r.d++)]
break
case"dataWindow":p=r.Y()
o=$.e8()
o.$flags&2&&C.h(o)
o[0]=p
p=$.hM()
n=p[0]
o[0]=r.Y()
m=p[0]
o[0]=r.Y()
l=p[0]
o[0]=r.Y()
p=a1.r=C.b([n,m,l,p[0]],w)
a1.w=p[2]-p[0]+1
a1.x=p[3]-p[1]+1
break
case"displayWindow":p=r.Y()
o=$.e8()
o.$flags&2&&C.h(o)
o[0]=p
$.hM()
o[0]=r.Y()
o[0]=r.Y()
o[0]=r.Y()
break
case"lineOrder":break
case"pixelAspectRatio":p=r.Y()
o=$.e8()
o.$flags&2&&C.h(o)
o[0]=p
$.u1()
break
case"screenWindowCenter":p=r.Y()
o=$.e8()
o.$flags&2&&C.h(o)
o[0]=p
$.u1()
o[0]=r.Y()
break
case"screenWindowWidth":p=r.Y()
o=$.e8()
o.$flags&2&&C.h(o)
o[0]=p
$.u1()
break
case"tiles":a1.dx=r.Y()
a1.dy=r.Y()
k=J.q(r.a,r.d++)
a1.fr=k&15
a1.fx=D.c.L(k,4)&15
break
case"type":j=r.CM()
if(j!=="deepscanline")if(j!=="deeptile")throw C.f(C.aS("EXR Invalid type: "+j))
break
default:break}}x=a1.w
a1.b=C.dS(a2,a2,u,0,D.aq,a1.x,a2,0,a1.d,a2,D.x,x,!1)
for(x=new C.d6(a3,a3.r,a3.e);x.q();){w=x.d
p=a1.b
p.toString
o=a3.h(0,w)
o.toString
p.afV(w,o)}if(a1.db){x={}
w=a1.r
w===$&&C.a()
a1.id=a1.ao4(w[0],w[2],w[1],w[3])
w=a1.r
a1.k1=a1.ao5(w[0],w[2],w[1],w[3])
if(a1.fr!==2)a1.k1=1
w=a1.id
w.toString
v=a1.r
a1.fy=a1.Za(w,v[0],v[2],a1.dx,a1.fx)
v=a1.k1
v.toString
w=a1.r
a1.go=a1.Za(v,w[1],w[3],a1.dy,a1.fx)
w=a1.ao0()
a1.k2=w
v=a1.dx
v.toString
v=w*v
a1.k3=v
a1.CW=A.b6o(a1.ax,a1,v,a1.dy)
x.a=x.b=0
v=a1.id
v.toString
w=a1.k1
w.toString
a1.ay=C.vT(v*w,new A.akY(x,a1),!0,y.bk)}else{x=a1.x
w=a1.ch=new Uint32Array(x+1)
for(p=v.length,o=a1.r,n=a1.w,i=0;i<p;++i){h=v[i]
m=h.d
m===$&&C.a()
l=h.f
l===$&&C.a()
g=D.c.dU(m*n,l)
for(m=h.r,f=0;f<x;++f){o===$&&C.a()
l=o[1]
m===$&&C.a()
if(D.c.b5(f+l,m)===0)w[f]=w[f]+g}}for(e=0,f=0;f<x;++f)e=Math.max(e,w[f])
x=A.b6o(a1.ax,a1,e,a2)
a1.CW=x
x=a1.cx=x.Cs()
w=a1.ch
v=w.length
p=new Uint32Array(v)
a1.cy=p
for(--v,d=0,a0=0;a0<=v;++a0){if(D.c.b5(a0,x)===0)d=0
p[a0]=d
d+=w[a0]}x=D.c.dU(a1.x+x,x)
a1.ay=C.b([new Uint32Array(x-1)],y.bh)}},
ao4(d,e,f,g){var x,w,v,u=this
switch(u.fr){case 0:x=1
break
case 1:w=Math.max(e-d+1,g-f+1)
x=(u.fx===0?u.Fb(w):u.EF(w))+1
break
case 2:v=e-d+1
x=(u.fx===0?u.Fb(v):u.EF(v))+1
break
default:throw C.f(C.aS("Unknown LevelMode format."))}return x},
ao5(d,e,f,g){var x,w,v,u=this
switch(u.fr){case 0:x=1
break
case 1:w=Math.max(e-d+1,g-f+1)
x=(u.fx===0?u.Fb(w):u.EF(w))+1
break
case 2:v=g-f+1
x=(u.fx===0?u.Fb(v):u.EF(v))+1
break
default:throw C.f(C.aS("Unknown LevelMode format."))}return x},
Fb(d){var x
for(x=0;d>1;){++x
d=D.c.L(d,1)}return x},
EF(d){var x,w
for(x=0,w=0;d>1;){if((d&1)!==0)w=1;++x
d=D.c.L(d,1)}return x+w},
ao0(){var x,w,v,u,t
for(x=this.c,w=x.length,v=0,u=0;u<w;++u){t=x[u].d
t===$&&C.a()
v+=t}return v},
Za(d,e,f,g,h){var x,w,v,u,t,s,r=J.fJ(d,y.p)
for(x=h===1,w=f-e+1,v=0;v<d;++v){u=D.c.c4(1,v)
t=D.c.dU(w,u)
if(x&&t*u<w)++t
s=Math.max(t,1)
g.toString
r[v]=D.c.dU(s+g-1,g)}return r}}
A.Y3.prototype={
aT5(d){var x,w,v,u,t,s=this
if(s.db)for(x=0;x<s.ay.length;++x)for(w=0;v=s.ay[x],w<v.length;++w){u=d.US()
v.$flags&2&&C.h(v)
v[w]=u}else{t=s.ay[0].length
for(x=0;x<t;++x){v=s.ay[0]
u=d.US()
v.$flags&2&&C.h(v)
v[x]=u}}}}
A.aoE.prototype={
alS(d,e,f){var x,w,v,u=this,t=d.c.length,s=J.fJ(t,y.bc)
for(x=0;x<t;++x)s[x]=new A.a85()
u.y=s
w=u.w
w.toString
v=D.c.bc(w*u.x,2)
u.z=new Uint16Array(v)},
Cs(){return this.x},
me(a4,a5,a6,a7,a8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3=this
if(a7==null)a7=a3.c.w
if(a8==null)a8=a3.c.cx
x=a5+a7-1
w=a6+a8-1
v=a3.c
u=v.w
if(x>u)x=u-1
u=v.x
if(w>u)w=u-1
a3.a=x-a5+1
a3.b=w-a6+1
t=v.c
s=t.length
for(r=0,q=0;q<s;++q){p=t[q]
v=a3.y
v===$&&C.a()
o=v[q]
o.b=o.a=r
v=p.f
v===$&&C.a()
n=D.c.dU(a5,v)
m=D.c.dU(x,v)
v=n*v<a5?0:1
v=m-n+v
o.c=v
u=p.r
u===$&&C.a()
n=D.c.dU(a6,u)
m=D.c.dU(w,u)
l=n*u<a6?0:1
l=m-n+l
o.d=l
o.e=u
u=p.d
u===$&&C.a()
u=u/2|0
o.f=u
r+=v*l*u}k=a4.aQ()
j=a4.aQ()
if(j>=8192)throw C.f(C.aS("Error in header for PIZ-compressed data (invalid bitmap size)."))
i=new Uint8Array(8192)
if(k<=j){h=a4.hd(j-k+1)
g=h.c-h.d
for(f=k,q=0;q<g;++q,f=e){e=f+1
i[f]=J.q(h.a,h.d+q)}}d=new Uint16Array(65536)
a0=a3.aDR(i,d)
A.bk5(a4,a4.Y(),a3.z,r)
for(q=0;q<s;++q){v=a3.y
v===$&&C.a()
o=v[q]
f=0
for(;;){v=o.f
v===$&&C.a()
if(!(f<v))break
u=a3.z
u.toString
l=o.a
l===$&&C.a()
a1=o.c
a1===$&&C.a()
a2=o.d
a2===$&&C.a()
A.bk8(u,l+f,a1,v,a2,a1*v,a0);++f}}v=a3.z
v.toString
a3.and(d,v,r)
v=a3.r
if(v==null){v=a3.w
v.toString
v=a3.r=C.ij(!1,v*a3.x+73728)}v.a=0
for(;a6<=w;++a6)for(q=0;q<s;++q){v=a3.y
v===$&&C.a()
o=v[q]
v=o.e
v===$&&C.a()
if(D.c.b5(a6,v)!==0)continue
v=o.c
v===$&&C.a()
u=o.f
u===$&&C.a()
a5=v*u
for(;a5>0;--a5){v=a3.r
v.toString
u=a3.z
u.toString
l=o.b
l===$&&C.a()
o.b=l+1
v.ee(u[l])}}v=a3.r
return J.c6(D.o.ga1(v.c),0,v.a)},
yb(d,e,f){return this.me(d,e,f,null,null)},
and(d,e,f){var x,w,v
for(x=e.$flags|0,w=0;w<f;++w){v=d[e[w]]
x&2&&C.h(e)
e[w]=v}},
aDR(d,e){var x,w,v,u,t
for(x=e.$flags|0,w=0,v=0;v<65536;++v)if(v===0||(d[v>>>3]&1<<(v&7))>>>0!==0){u=w+1
x&2&&C.h(e)
e[w]=v
w=u}for(u=w;u<65536;u=t){t=u+1
x&2&&C.h(e)
e[u]=0}return w-1}}
A.a85.prototype={}
A.aoF.prototype={
Cs(){return this.x},
me(a0,a1,a2,a3,a4){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=this,e=B.eI.u_(A.qT(a0.dR(),1,null,0),!1),d=f.y
if(d==null){d=f.w
d.toString
d=f.y=C.ij(!1,f.x*d)}d.a=0
x=C.b([0,0,0,0],y.t)
w=new Uint32Array(1)
v=J.c6(D.aU.ga1(w),0,null)
if(a3==null)a3=f.c.w
if(a4==null)a4=f.c.cx
u=a1+a3-1
t=a2+a4-1
d=f.c
s=d.w
if(u>s)u=s-1
s=d.x
if(t>s)t=s-1
f.a=u-a1+1
f.b=t-a2+1
d=d.c
r=d.length
for(q=a2,p=0;q<=t;++q)for(o=0;o<r;++o){n=d[o]
s=n.r
s===$&&C.a()
if(D.c.b5(a2,s)!==0)continue
s=n.f
s===$&&C.a()
m=D.c.dU(a1,s)
l=D.c.dU(u,s)
s=m*s<a1?0:1
k=l-m+s
w[0]=0
s=n.c
s===$&&C.a()
switch(s.a){case 0:x[0]=p
s=p+k
x[1]=s
s+=k
x[2]=s
p=s+k
for(j=0;j<k;++j){s=x[0]
x[0]=s+1
s=e[s]
i=x[1]
x[1]=i+1
i=e[i]
h=x[2]
x[2]=h+1
h=e[h]
w[0]=w[0]+((s<<24|i<<16|h<<8)>>>0)
for(g=0;g<4;++g)f.y.a3(v[g])}break
case 1:x[0]=p
s=p+k
x[1]=s
p=s+k
for(j=0;j<k;++j){s=x[0]
x[0]=s+1
s=e[s]
i=x[1]
x[1]=i+1
i=e[i]
w[0]=w[0]+((s<<8|i)>>>0)
for(g=0;g<2;++g)f.y.a3(v[g])}break
case 2:x[0]=p
s=p+k
x[1]=s
s+=k
x[2]=s
p=s+k
for(j=0;j<k;++j){s=x[0]
x[0]=s+1
s=e[s]
i=x[1]
x[1]=i+1
i=e[i]
h=x[2]
x[2]=h+1
h=e[h]
w[0]=w[0]+((s<<24|i<<16|h<<8)>>>0)
for(g=0;g<4;++g)f.y.a3(v[g])}break}}d=f.y
return J.c6(D.o.ga1(d.c),0,d.a)},
yb(d,e,f){return this.me(d,e,f,null,null)}}
A.aoG.prototype={
Cs(){return 1},
me(d,e,f,a0,a1){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=this,h=d.c,g=C.ij(!1,(h-d.d)*2)
if(a0==null)a0=i.c.w
if(a1==null)a1=i.c.cx
x=e+a0-1
w=f+a1-1
v=i.c
u=v.w
if(x>u)x=u-1
v=v.x
if(w>v)w=v-1
i.a=x-e+1
i.b=w-f+1
while(v=d.d,v<h){u=d.a
d.d=v+1
v=J.q(u,v)
u=$.iC()
u.$flags&2&&C.h(u)
u[0]=v
t=$.jq()[0]
if(t<0){s=-t
for(;r=s-1,s>0;s=r)g.a3(J.q(d.a,d.d++))}else for(s=t;r=s-1,s>=0;s=r)g.a3(J.q(d.a,d.d++))}q=J.c6(D.o.ga1(g.c),0,g.a)
p=q.length
for(h=q.$flags|0,o=1;o<p;++o){v=q[o-1]
u=q[o]
h&2&&C.h(q)
q[o]=v+u-128}h=i.r
if(h==null||h.length!==p)h=i.r=new Uint8Array(p)
v=D.c.bc(p+1,2)
for(n=0,m=0;;v=j,n=k){if(m<p){l=m+1
k=n+1
u=q[n]
h.$flags&2&&C.h(h)
h[m]=u}else break
if(l<p){m=l+1
j=v+1
h[l]=q[v]}else break}return h},
yb(d,e,f){return this.me(d,e,f,null,null)},
k(d){return C.m(this.w)}}
A.Y4.prototype={
Cs(){return this.x},
me(d,e,f,g,h){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=B.eI.u_(A.qT(d.dR(),1,null,0),!1)
if(g==null)g=l.c.w
if(h==null)h=l.c.cx
x=e+g-1
w=f+h-1
v=l.c
u=v.w
if(x>u)x=u-1
v=v.x
if(w>v)w=v-1
l.a=x-e+1
l.b=w-f+1
t=k.length
for(v=k.$flags|0,s=1;s<t;++s){u=k[s-1]
r=k[s]
v&2&&C.h(k)
k[s]=u+r-128}v=l.y
if(v==null||v.length!==t)v=l.y=new Uint8Array(t)
u=D.c.bc(t+1,2)
for(q=0,p=0;;u=m,q=n){if(p<t){o=p+1
n=q+1
r=k[q]
v.$flags&2&&C.h(v)
v[p]=r}else break
if(o<t){p=o+1
m=u+1
v[o]=k[u]}else break}return v},
yb(d,e,f){return this.me(d,e,f,null,null)},
k(d){return C.m(this.w)}}
A.akW.prototype={
gb9(){return B.UQ},
fv(d){var x=this.a
if(x==null)return null
return x.c[d].b},
i7(d,e){var x=new A.akX(C.b([],y.m))
x.alA(d)
this.a=x
return this.fv(0)}}
A.HS.prototype={
aNn(d,e,f,g){var x,w,v,u,t,s,r,q,p,o,n,m,l,k
for(x=this.b,w=this.d,v=-1,u=-1,t=0;t<x;++t){s=w.io(t)
r=w.im(t)
q=w.il(t)
p=w.jW(t)
if(s===d&&r===e&&q===f&&p===g)return t
o=d-s
n=e-r
m=f-q
l=g-p
k=o*o+n*n+m*m+l*l
if(u===-1){u=t
v=k}else if(k<v){u=t
v=k}}return u},
Wa(){var x,w,v,u,t,s,r,q=this
if(q.c==null)return q.d
x=q.d
w=x.a
v=new C.kC(new Uint8Array(w*4),w,4)
for(u=0;u<w;++u){t=x.io(u)
s=x.im(u)
r=x.il(u)
v.DX(u,t,s,r,u===q.c?0:255)}return v}}
A.HT.prototype={
alD(d){var x,w,v,u,t,s,r=this
r.a=d.aQ()
r.b=d.aQ()
r.c=d.aQ()
r.d=d.aQ()
x=d.bp()
r.e=(x&64)!==0
if((x&128)!==0){r.f=A.b6M(D.c.c4(1,(x&7)+1))
for(w=0;v=r.f,w<v.b;++w){u=J.q(d.a,d.d++)
t=J.q(d.a,d.d++)
s=J.q(d.a,d.d++)
v.d.jn(w,u,t,s)}}r.x=d.d-d.b}}
A.Y5.prototype={}
A.X7.prototype={}
A.amN.prototype={
gb9(){return B.UR},
k5(d){var x,w,v,u,t,s,r,q,p,o,n=this
n.f=A.bv(d,!1,null,0)
n.a=new A.X7(C.b([],y.b))
if(!n.a0B())return null
try{while(u=n.f,t=u.d,t<u.c){s=u.a
u.d=t+1
x=J.q(s,t)
switch(x){case 44:w=n.a59()
if(w==null){u=n.a
return u}u=w
u.r=n.e
u.w=n.c
if(n.b!==0){if(w.f==null&&n.a.e!=null){u=n.a.e
t=u.a
s=u.b
r=u.c
u=u.d
w.f=new A.HS(t,s,r,new C.kC(new Uint8Array(C.bB(u.c)),u.a,u.b))}if(w.f!=null)w.f.c=n.d}n.a.r.push(w)
break
case 33:u=n.f
v=J.q(u.a,u.d++)
if(J.d(v,255)){u=n.f
if(u.lm(J.q(u.a,u.d++))==="NETSCAPE2.0"){q=J.q(u.a,u.d++)
p=J.q(u.a,u.d++)
if(q===3&&p===1)n.r=u.aQ()}else n.Gx()}else if(J.d(v,249)){u=n.f
u.toString
n.aCN(u)}else n.Gx()
break
case 59:u=n.a
return u
default:break}}}catch(o){}return n.a},
aCN(d){var x,w,v,u=this
d.bp()
x=d.bp()
u.e=d.aQ()
u.d=d.bp()
d.bp()
u.c=D.c.L(x,2)&7
u.b=x&1
w=d.E8(1,0)
if(J.q(w.a,w.d)===44){++d.d
v=u.a59()
if(v==null)return
v.r=u.e
v.w=u.c
if(u.b!==0){w=v.f
if(w==null&&u.a.e!=null){w=u.a.e
w.toString
w=v.f=A.bkE(w)}if(w!=null)w.c=u.d}u.a.r.push(v)}},
fv(d){var x,w,v,u=this,t=u.f
if(t==null||u.a==null)return null
x=u.a.r
w=x.length
if(d>=w)return null
v=x[d]
x=v.x
x===$&&C.a()
t.d=x
return u.apV(v)},
i7(a7,a8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=this,a6=null
if(a5.k5(a7)==null)return a6
x=a5.a.r.length
if(x===1)return a5.fv(0)
for(x=y.p,w=a6,v=w,u=0;t=a5.a.r,u<t.length;++u){a8=t[u]
s=a5.fv(u)
if(s==null)return a6
s.y=a8.r*10
if(v==null||w==null){s.r=a5.r
w=s
v=w
continue}t=s.a
r=t==null
q=r?a6:t.a
if(q==null)q=0
p=w.a
o=p==null
n=o?a6:p.a
m=!1
if(q===(n==null?0:n)){t=r?a6:t.b
if(t==null)t=0
r=o?a6:p.b
if(t===(r==null?0:r)){t=a8.a
t===$&&C.a()
if(t===0){t=a8.b
t===$&&C.a()
t=t===0&&a8.w===2}else t=m}else t=m}else t=m
if(t){v.jw(s)
w=s
continue}l=a8.f
if(!(l!=null)){t=a5.a.e
t.toString
l=t}t=o?a6:p.a
if(t==null)t=0
r=o?a6:p.b
if(r==null)r=0
k=C.dS(a6,a6,D.x,0,D.aq,r,a6,0,1,l.Wa(),D.x,t,!1)
t=a8.w
if(t===2){t=a5.a.c.a
t=!D.o.ga4(t)?t[0]:0
r=l.d
j=r.io(t)
i=r.im(t)
h=r.il(t)
g=t===l.c?0:255
t=new Uint8Array(4)
t[0]=j
t[1]=i
t[2]=h
t[3]=g
r=k.a
if(r!=null)r.j6(0,new C.nS(t))}else if(t!==3){t=a8.a
t===$&&C.a()
r=!0
if(t===0){t=a8.b
t===$&&C.a()
if(t===0){t=a8.c
t===$&&C.a()
q=w.a
p=q==null
o=p?a6:q.a
if(t===(o==null?0:o)){t=a8.d
t===$&&C.a()
r=p?a6:q.b
t=t!==(r==null?0:r)}else t=r}else t=r}else t=r
if(t)if(a8.f!=null){t=w.a
t=t==null?a6:t.gc0()
t.toString
f=C.r(x,x)
for(r=l.b,e=0;e<r;++e)f.m(0,e,l.aNn(t.io(e),t.im(e),t.il(e),t.jW(e)))
t=k.a
d=t==null?a6:J.eC(t.ga1(t))
if(d==null){t=k.a
t=t==null?a6:t.ga1(t)
if(t==null)t=D.o.ga1(new Uint8Array(0))
d=J.eC(t)}t=w.a
a0=t==null?a6:J.eC(t.ga1(t))
if(a0==null){t=w.a
t=t==null?a6:t.ga1(t)
if(t==null)t=D.o.ga1(new Uint8Array(0))
a0=J.eC(t)}for(a1=d.length,t=d.$flags|0,a2=0;a2<a1;++a2){a3=f.h(0,a0[a2])
if(a3!==-1){a3.toString
t&2&&C.h(d)
d[a2]=a3}}}}k.y=s.y
for(t=s.a,t=t.gR(t);t.q();){a4=t.gK()
if(a4.gan()!==0){r=a4.geP()
q=a8.a
q===$&&C.a()
p=a4.gf2()
o=a8.b
o===$&&C.a()
k.pU(r+q,p+o,a4)}}v.jw(k)
w=k}return v},
a59(){var x,w=this.f
if(w.d>=w.c)return null
x=new A.Y5()
x.alD(w);++this.f.d
this.Gx()
return x},
apV(d){var x,w,v,u,t,s,r,q,p,o,n=this,m=null
if(n.w==null){n.w=new Uint8Array(256)
n.x=new Uint8Array(4095)
n.y=new Uint8Array(4096)
n.z=new Uint32Array(4096)}x=n.Q=n.f.bp()
w=D.c.cv(1,x)
n.dy=w;++w
n.dx=w
n.db=w+1;++x
n.cy=x
n.cx=D.c.cv(1,x)
n.ay=0
n.CW=4098
n.at=n.ax=0
x=n.w
x.toString
x.$flags&2&&C.h(x)
x[0]=0
x=n.z
x.toString
D.aU.ic(x,0,4096,4098)
x=d.c
x===$&&C.a()
w=d.d
w===$&&C.a()
v=d.a
v===$&&C.a()
u=n.a
if(v+x<=u.a){v=d.b
v===$&&C.a()
v=v+w>u.b}else v=!0
if(v)return m
t=d.f
if(!(t!=null)){v=u.e
v.toString
t=v}n.as=x*w
s=C.dS(m,m,D.x,0,D.aq,w,m,0,1,t.Wa(),D.x,x,!1)
r=new Uint8Array(x)
x=d.e
x===$&&C.a()
if(x){x=d.b
x===$&&C.a()
for(w=x+w,q=0,p=0;q<4;++q)for(o=x+B.Wf[q];o<w;o+=B.Yx[q],++p){if(!n.a0C(r))return s
n.a6s(s,o,t,r)}}else for(o=0;o<w;++o){if(!n.a0C(r))return s
n.a6s(s,o,t,r)}return s},
a6s(d,e,f,g){var x,w,v,u=g.length
for(x=0;x<u;++x){w=g[x]
v=d.a
if(v!=null)v.cE(x,e,w,0,0)}},
a0B(){var x,w,v,u,t,s=this,r=s.f.lm(6)
if(r!=="GIF87a"&&r!=="GIF89a")return!1
x=s.a
x.toString
x.a=s.f.aQ()
x=s.a
x.toString
x.b=s.f.aQ()
w=s.f.bp()
x=s.a
x.toString
x.c=new C.nS(new Uint8Array(C.bB(C.b([s.f.bp()],y.t))));++s.f.d
if((w&128)!==0){x=s.a
x.toString
x.e=A.b6M(D.c.c4(1,(w&7)+1))
for(v=0;v<s.a.e.b;++v){x=s.f
u=J.q(x.a,x.d++)
x=s.f
t=J.q(x.a,x.d++)
x=s.f
w=J.q(x.a,x.d++)
s.a.e.d.jn(v,u,t,w)}}s.a.toString
return!0},
a0C(d){var x=this,w=x.as
w.toString
x.as=w-d.length
if(!x.aq6(d))return!1
if(x.as===0)x.Gx()
return!0},
Gx(){var x,w,v,u=this.f
if(u.d>=u.c)return!0
x=u.bp()
for(;;){if(x!==0){u=this.f
u=u.d<u.c}else u=!1
if(!u)break
u=this.f
w=u.d+=x
if(w>=u.c)return!0
v=u.a
u.d=w+1
x=J.q(v,w)}return!0},
aq6(d){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=l.ay
if(k>4095)return!1
x=d.length
w=0
if(k!==0){v=d.$flags|0
for(;;){if(!(k!==0&&w<x))break
u=w+1
t=l.x
t===$&&C.a()
k=l.ay=k-1
t=t[k]
v&2&&C.h(d)
d[w]=t
w=u}}for(k=d.$flags|0;w<x;){s=l.ch=l.aq5()
if(s==null)return!1
v=l.dx
if(s===v)return!1
t=l.dy
if(s===t){for(t=l.z,r=0;r<=4095;++r){t.toString
t.$flags&2&&C.h(t)
t[r]=4098}l.db=v+1
v=l.Q+1
l.cy=v
l.cx=D.c.cv(1,v)
l.CW=4098}else{if(s<t){u=w+1
k&2&&C.h(d)
d[w]=s
w=u}else{v=l.z
if(v[s]===4098){q=l.db-2
if(s===q){s=l.CW
p=l.y
p===$&&C.a()
o=l.x
o===$&&C.a()
n=l.ay++
t=l.Od(v,s,t)
o.$flags&2&&C.h(o)
o[n]=t
p.$flags&2&&C.h(p)
p[q]=t}else return!1}r=0
for(;;){m=r+1
if(!(r<=4095&&s>l.dy&&s<=4095))break
v=l.x
v===$&&C.a()
t=l.ay++
q=l.y
q===$&&C.a()
q=q[s]
v.$flags&2&&C.h(v)
v[t]=q
s=l.z[s]
r=m}if(m>=4095||s>4095)return!1
v=l.x
v===$&&C.a()
t=l.ay
q=l.ay=t+1
v.$flags&2&&C.h(v)
v[t]=s
t=q
for(;;){if(!(t!==0&&w<x))break
u=w+1
t=l.ay=t-1
q=v[t]
k&2&&C.h(d)
d[w]=q
w=u}}v=l.CW
if(v!==4098&&l.z[l.db-2]===4098){t=l.z
t.toString
q=l.db-2
t.$flags&2&&C.h(t)
t[q]=v
p=l.ch
o=l.y
n=l.dy
if(p===q){o===$&&C.a()
v=l.Od(t,v,n)
o.$flags&2&&C.h(o)
o[q]=v}else{o===$&&C.a()
p.toString
v=l.Od(t,p,n)
o.$flags&2&&C.h(o)
o[q]=v}}v=l.ch
v.toString
l.CW=v}}return!0},
aq5(){var x,w,v,u,t=this
if(t.cy>12)return null
while(x=t.ax,w=t.cy,x<w){x=t.anw()
x.toString
w=t.at
v=t.ax
t.at=(w|D.c.cv(x,v))>>>0
t.ax=v+8}v=t.at
u=B.YY[w]
t.at=D.c.dl(v,w)
t.ax=x-w
x=t.db
if(x<4097){++x
t.db=x
x=x>t.cx&&w<12}else x=!1
if(x){t.cx=t.cx<<1>>>0
t.cy=w+1}return v&u},
Od(d,e,f){var x,w,v=0
for(;;){if(e>f){x=v+1
w=v<=4095
v=x}else w=!1
if(!w)break
if(e>4095)return 4098
e=d[e]}return e},
anw(){var x,w,v=this,u=v.w,t=u[0],s=u.$flags|0
if(t===0){t=v.f.bp()
s&2&&C.h(u)
u[0]=t
u=v.w
t=u[0]
if(t===0)return null
D.o.f3(u,1,1+t,v.f.hd(t).dR())
u=v.w
x=u[1]
u.$flags&2&&C.h(u)
u[1]=2
u[0]=u[0]-1}else{w=u[1]
s&2&&C.h(u)
u[1]=w+1
x=u[w]
u[0]=t-1}return x}}
A.Ap.prototype={
I(){return"IcoType."+this.b}}
A.anQ.prototype={}
A.XK.prototype={}
A.anO.prototype={
gaG(){return D.c.bc(A.ul.prototype.gaG.call(this),2)},
gBX(){return!(this.d===40&&this.f===32)&&A.ul.prototype.gBX.call(this)}}
A.XJ.prototype={
gb9(){return B.US},
i7(d,e){var x,w,v,u=this,t=A.bv(d,!1,null,0)
u.a=t
x=u.b=A.b6X(t)
if(x==null)return null
t=x.e.length
if(t===1)return u.fv(0)
for(w=null,v=0;v<u.b.e.length;++v){e=u.fv(v)
if(e==null)continue
if(w==null){e.w=D.aq
w=e}else w.jw(e)}return w},
fv(a8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6=null,a7=this.a
if(a7!=null){x=this.b
x=x==null||a8>=x.d}else x=!0
if(x)return a6
w=this.b.e[a8]
x=a7.a
a7=a7.b+w.e
v=w.d
u=J.aeJ(x,a7,a7+v)
t=new A.Kf(A.b0G())
y.D.a(u)
if(t.xv(u))return t.d3(u)
s=C.ij(!1,14)
s.ee(19778)
s.bE(v)
s.bE(0)
s.bE(0)
a7=A.bv(u,!1,a6,0)
x=A.b5a(A.bv(J.c6(D.o.ga1(s.c),0,s.a),!1,a6,0))
v=a7.d
r=a7.Y()
q=a7.Y()
p=$.e8()
p.$flags&2&&C.h(p)
p[0]=q
q=$.hM()
o=q[0]
p[0]=a7.Y()
q=q[0]
n=a7.aQ()
m=a7.aQ()
l=B.wX[a7.Y()]
a7.Y()
p[0]=a7.Y()
p[0]=a7.Y()
p=a7.Y()
a7.Y()
k=new A.anO(x,o,q,r,n,m,l,p,v)
k.Ye(a7,x)
if(r!==40&&n!==1)return a6
j=p===0&&m<=8?40+4*D.c.c4(1,m):40+4*p
x.b=j
s.a-=4
s.bE(j)
i=A.bv(u,!1,a6,0)
h=new A.ais(!0)
h.a=i
h.b=k
g=h.fv(0)
if(m>=32)return g
f=32-D.c.b5(o,32)
e=D.c.bc(f===32?o:o+f,8)
for(a7=q<0,x=q===0,q=1/q<0,d=0;d<D.c.bc(A.ul.prototype.gaG.call(k),2);++d){if(!(x?q:a7))a0=d
else{v=g.a
v=v==null?a6:v.b
a0=(v==null?0:v)-1-d}a1=i.ft(e)
i.d=i.d+(a1.c-a1.d)
v=g.a
a2=v==null?a6:v.dj(0,a0,a6)
if(a2==null)a2=new C.dU()
for(a3=0;a3<o;){a4=J.q(a1.a,a1.d++)
a5=7
for(;;){if(!(a5>-1&&a3<o))break
if((a4&D.c.cv(1,a5))>>>0!==0)a2.san(0)
a2.q();++a3;--a5}}}return g}}
A.aEN.prototype={
Ir(d,e){var x=d.gfU().length
if(x>1)return this.a9I(d.gfU())
else return this.a9I(C.b([d],y.g))},
a9I(d){var x,w,v,u,t,s,r,q,p,o,n=null,m=d.length,l=C.ij(!1,8192)
l.ee(0)
l.ee(1)
l.ee(m)
x=6+m*16
w=C.b([C.b([],y.t)],y.S)
for(v=d.length,u=0,t=0;t<d.length;d.length===v||(0,C.G)(d),++t){s=d[t]
r=s.a
q=r==null
p=q?n:r.a
if((p==null?0:p)<=256){p=q?n:r.b
p=(p==null?0:p)>256}else p=!0
if(p)throw C.f(C.dH("ICO and CUR support only sizes until 256"))
r=q?n:r.a
l.a3(r==null?0:r)
r=s.a
r=r==null?n:r.b
l.a3(r==null?0:r)
l.a3(0)
l.a3(0)
l.ee(0)
l.ee(32)
o=new A.a_l(B.Gg,n).l7(s)
r=o.length
l.bE(r)
l.bE(x)
x+=r;++u
w.push(o)}for(v=w.length,t=0;t<w.length;w.length===v||(0,C.G)(w),++t)l.fF(w[t])
return J.c6(D.o.ga1(l.c),0,l.a)}}
A.anP.prototype={}
A.id.prototype={
I(){return"ImageFormat."+this.b}}
A.Vj.prototype={}
A.vr.prototype={}
A.vs.prototype={}
A.I5.prototype={}
A.aoO.prototype={}
A.r2.prototype={}
A.aoP.prototype={
aUT(d){var x,w,v,u,t,s=this,r=A.bv(d,!0,null,0)
s.a=r
x=r.E8(2,0)
if(J.q(x.a,x.d)!==255||J.q(x.a,x.d+1)!==216)return!1
if(s.w2()!==216)return!1
w=s.w2()
v=!1
u=!1
for(;;){if(w!==217){r=s.a
r=r.d<r.c}else r=!1
if(!r)break
t=s.a.aQ()
if(t<2)break
r=s.a
r.d=r.d+(t-2)
switch(w){case 192:case 193:case 194:v=!0
break
case 218:u=!0
break}w=s.w2()}return v&&u},
m9(d){var x,w,v,u,t,s,r,q,p=this
p.a=A.bv(d,!0,null,0)
p.aCG()
if(p.x.length!==1)throw C.f(C.aS("Only single frame JPEGs supported"))
for(x=p.Q,w=0;v=p.d,u=v.z,w<u.length;++w){t=v.y.h(0,u[w])
v=t.a
u=p.d
s=u.f
r=t.b
q=u.r
u=p.anB(u,t)
v=v===1&&s===2?1:0
x.push(new A.Vj(u,v,r===1&&q===2?1:0))}},
aCG(){var x,w,v,u,t,s=this
if(s.w2()!==216)throw C.f(C.aS("Start Of Image marker not found."))
x=s.w2()
for(;;){if(x!==217){w=s.a
w===$&&C.a()
w=w.d<w.c}else w=!1
if(!w)break
w=s.a
w===$&&C.a()
v=w.aQ()
if(v<2)C.a0(C.aS("Invalid Block"))
w=s.a
u=w.ft(v-2)
w.d=w.d+(u.c-u.d)
switch(x){case 224:case 225:case 226:case 227:case 228:case 229:case 230:case 231:case 232:case 233:case 234:case 235:case 236:case 237:case 238:case 239:case 254:s.aCH(x,u)
break
case 219:s.aCK(u)
break
case 192:case 193:case 194:s.aCM(x,u)
break
case 195:case 197:case 198:case 199:case 200:case 201:case 202:case 203:case 205:case 206:case 207:throw C.f(C.aS("Unhandled frame type "+D.c.n2(x,16)))
case 196:s.aCJ(u)
break
case 221:s.e=u.aQ()
break
case 218:s.aCW(u)
break
case 255:w=s.a
if(J.q(w.a,w.d)!==255)--s.a.d
break
default:w=s.a
t=!1
if(J.q(w.a,w.d+-3)===255){w=s.a
if(J.q(w.a,w.d+-2)>=192){w=s.a
w=J.q(w.a,w.d+-2)<=254}else w=t}else w=t
if(w){s.a.d-=3
break}if(x!==0)throw C.f(C.aS("Unknown JPEG marker "+D.c.n2(x,16)))
break}x=s.w2()}},
w2(){var x,w=this,v=w.a
v===$&&C.a()
if(v.d>=v.c)return 0
do{do{x=w.a.bp()
if(x!==255){v=w.a
v=v.d<v.c}else v=!1}while(v)
v=w.a
if(v.d>=v.c)return x
do{x=w.a.bp()
if(x===255){v=w.a
v=v.d<v.c}else v=!1}while(v)
if(x===0){v=w.a
v=v.d<v.c}else v=!1}while(v)
return x},
aCL(d){if(d.Y()!==1165519206)return
if(d.aQ()!==0)return
this.r.m9(d)},
aCH(d,e){var x,w,v,u,t=this,s=e
if(d===224){x=s
w=!1
if(J.q(x.a,x.d)===74){x=s
if(J.q(x.a,x.d+1)===70){x=s
if(J.q(x.a,x.d+2)===73){x=s
if(J.q(x.a,x.d+3)===70){x=s
x=J.q(x.a,x.d+4)===0}else x=w}else x=w}else x=w}else x=w
if(x){x=new A.aoR()
w=s
J.q(w.a,w.d+5)
w=s
J.q(w.a,w.d+6)
w=s
J.q(w.a,w.d+7)
w=s
J.q(w.a,w.d+8)
w=s
J.q(w.a,w.d+9)
w=s
J.q(w.a,w.d+10)
w=s
J.q(w.a,w.d+11)
w=s
w=J.q(w.a,w.d+12)
x.f=w
v=s
v=J.q(v.a,v.d+13)
x.r=v
t.b=x
s.E8(14+3*w*v,14)}}else if(d===225)t.aCL(s)
else if(d===238){x=s
w=!1
if(J.q(x.a,x.d)===65){x=s
if(J.q(x.a,x.d+1)===100){x=s
if(J.q(x.a,x.d+2)===111){x=s
if(J.q(x.a,x.d+3)===98){x=s
if(J.q(x.a,x.d+4)===101){x=s
x=J.q(x.a,x.d+5)===0}else x=w}else x=w}else x=w}else x=w}else x=w
if(x){t.c=new A.aoO()
x=s
J.q(x.a,x.d+6)
t.c.toString
x=s
J.q(x.a,x.d+7)
x=s
J.q(x.a,x.d+8)
t.c.toString
x=s
J.q(x.a,x.d+9)
x=s
J.q(x.a,x.d+10)
x=t.c
x.toString
w=s
x.d=J.q(w.a,w.d+11)}}else if(d===254)try{s.aT9()}catch(u){C.aA(u)}},
aCK(d){var x,w,v,u,t,s,r,q,p
for(x=d.c,w=this.w;v=d.d,u=v<x,u;){u=d.a
d.d=v+1
t=J.q(u,v)
s=D.c.L(t,4)
t&=15
if(t>=4)throw C.f(C.aS("Invalid number of quantization tables"))
v=w[t]
if(v==null){v=new Int16Array(64)
w[t]=v}for(u=s!==0,r=0;r<64;++r){q=u?d.aQ():J.q(d.a,d.d++)
p=B.l6[r]
v.$flags&2&&C.h(v)
v[p]=q}}if(u)throw C.f(C.aS("Bad length for DQT block"))},
aCM(d,e){var x,w,v,u,t,s,r,q=this
if(q.d!=null)throw C.f(C.aS("Duplicate JPG frame data found."))
x=q.d=new A.Yh(C.r(y.p,y.c),C.b([],y.t))
x.b=d===194
x.c=e.bp()
x=q.d
x.toString
x.d=e.aQ()
x=q.d
x.toString
x.e=e.aQ()
w=e.bp()
for(x=q.w,v=0;v<w;++v){u=J.q(e.a,e.d++)
t=J.q(e.a,e.d++)
s=D.c.L(t,4)
r=J.q(e.a,e.d++)
q.d.z.push(u)
q.d.y.m(0,u,new A.r2(s&15,t&15,x,r))}q.d.aSy()
q.x.push(q.d)},
aCJ(d){var x,w,v,u,t,s,r,q,p,o,n,m
for(x=d.c,w=this.z,v=this.y;u=d.d,u<x;){t=d.a
d.d=u+1
s=J.q(t,u)
r=new Uint8Array(16)
for(q=0,p=0;p<16;++p){r[p]=J.q(d.a,d.d++)
q+=r[p]}o=d.ft(q)
d.d=d.d+(o.c-o.d)
n=o.dR()
if((s&16)!==0){s-=16
m=v}else m=w
if(m.length<=s)D.d.sC(m,s+1)
m[s]=this.anE(r,n)}},
aCW(d){var x,w,v,u,t,s,r,q=this,p=d.bp()
if(p<1||p>4)throw C.f(C.aS("Invalid SOS block"))
x=C.vT(p,new A.aoQ(q,d),!0,y.c)
w=d.bp()
v=d.bp()
u=d.bp()
t=D.c.L(u,4)
s=q.a
s===$&&C.a()
r=q.d
t=new A.Yi(s,r,x,q.e,w,v,t&15,u&15)
s=r.w
s===$&&C.a()
t.f=s
t.r=r.b
t.p8()},
anE(d,e){var x,w,v,u,t,s,r,q,p,o,n=C.b([],y.bd),m=16
for(;;){if(!(m>0&&d[m-1]===0))break;--m}x=y.T
n.push(new A.DK(C.b([],x)))
w=n[0]
for(v=0,u=0;u<m;){for(t=0;t<d[u];++t){w=n.pop()
s=w.a
r=s.length
q=w.b
if(r<=q)D.d.sC(s,q+1)
s[w.b]=new A.I5(e[v])
while(s=w.b,s>0)w=n.pop()
w.b=s+1
n.push(w)
for(;n.length<=u;w=p){s=C.b([],x)
p=new A.DK(s)
n.push(p)
r=w.a
q=r.length
o=w.b
if(q<=o)D.d.sC(r,o+1)
r[w.b]=new A.vs(s)}++v}++u
if(u<m){s=C.b([],x)
p=new A.DK(s)
n.push(p)
r=w.a
q=r.length
o=w.b
if(q<=o)D.d.sC(r,o+1)
r[w.b]=new A.vs(s)
w=p}}return n[0].a},
anB(a0,a1){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=a1.e
d===$&&C.a()
x=a1.f
x===$&&C.a()
w=d<<3>>>0
v=new Int32Array(64)
u=new Uint8Array(64)
t=C.aT(x*8,null,!1,y.ac)
for(s=a1.c,r=a1.d,q=0,p=0;p<x;++p){o=p<<3>>>0
for(n=0;n<8;++n,q=m){m=q+1
t[q]=new Uint8Array(w)}for(l=0;l<d;++l){k=s[r]
k.toString
j=a1.r
j===$&&C.a()
A.bwE(k,j[p][l],u,v)
i=l<<3>>>0
for(h=0,g=0;g<8;++g){f=t[o+g]
for(n=0;n<8;++n,h=e){f.toString
e=h+1
k=u[h]
f.$flags&2&&C.h(f)
f[i+n]=k}}}}return t}}
A.DK.prototype={}
A.Yh.prototype={
aSy(){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g=this
for(x=g.y,w=new C.d6(x,x.r,x.e);w.q();){v=x.h(0,w.d)
g.f=Math.max(g.f,v.a)
g.r=Math.max(g.r,v.b)}w=g.e
w.toString
g.w=D.b.de(w/8/g.f)
w=g.d
w.toString
g.x=D.b.de(w/8/g.r)
for(w=new C.d6(x,x.r,x.e),u=y.k,t=y.bp;w.q();){s=x.h(0,w.d)
s.toString
r=g.e
r.toString
q=s.a
p=D.b.de(D.b.de(r/8)*q/g.f)
r=g.d
r.toString
o=s.b
n=D.b.de(D.b.de(r/8)*o/g.r)
m=g.w*q
l=g.x*o
k=J.fJ(l,t)
for(j=0;j<l;++j){i=J.fJ(m,u)
for(h=0;h<m;++h)i[h]=new Int32Array(64)
k[j]=i}s.e=p
s.f=n
s.r=k}}}
A.aoR.prototype={}
A.Yi.prototype={
p8(){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h=this,g=h.y,f=g.length,e=h.r
e.toString
if(e)if(h.Q===0)x=h.at===0?h.gapP():h.gapR()
else x=h.at===0?h.gapG():h.gapI()
else x=h.gapM()
e=f===1
if(e){w=g[0]
v=w.e
v===$&&C.a()
w=w.f
w===$&&C.a()
u=v*w}else{w=h.f
w===$&&C.a()
v=h.b.x
v===$&&C.a()
u=w*v}w=h.z
if(w==null||w===0)h.z=u
for(w=h.a,t=0;t<u;){for(s=0;s<f;++s)g[s].y=0
h.CW=0
if(e){r=g[0]
q=0
for(;;){v=h.z
v.toString
if(!(q<v))break
v=r.e
v===$&&C.a()
p=D.c.dU(t,v)
o=D.c.b5(t,v)
v=r.r
v===$&&C.a()
x.$2(r,v[p][o]);++t;++q}}else{q=0
for(;;){v=h.z
v.toString
if(!(q<v))break
for(s=0;s<f;++s){r=g[s]
n=r.a
m=r.b
for(l=0;l<m;++l)for(k=0;k<n;++k)h.apW(r,x,t,l,k)}++t;++q}}h.ch=0
j=J.q(w.a,w.d)
i=J.q(w.a,w.d+1)
if(j===255)if(i>=208&&i<=215)w.d+=2
else break}},
ts(){var x,w=this,v=w.ch
if(v>0){--v
w.ch=v
return D.c.k0(w.ay,v)&1}v=w.a
if(v.d>=v.c)return null
x=v.bp()
w.ay=x
if(x===255)if(v.bp()!==0)return null
w.ch=7
return D.c.L(w.ay,7)&1},
zI(d){var x,w=new A.vs(d)
while(x=this.ts(),x!=null){if(w instanceof A.vs)w=w.a[x]
if(w instanceof A.I5)return w.a}return null},
PL(d){var x,w
for(x=0;d>0;){w=this.ts()
if(w==null)return null
x=(x<<1|w)>>>0;--d}return x},
A4(d){var x
if(d==null)return 0
if(d===1)return this.ts()===1?1:-1
x=this.PL(d)
if(x==null)return 0
if(x>=D.c.cv(1,d-1))return x
return x+D.c.c4(-1,d)+1},
apN(d,e){var x,w,v,u,t,s,r=this,q=d.w
q===$&&C.a()
x=r.zI(q)
w=x===0?0:r.A4(x)
q=d.y
q===$&&C.a()
q+=w
d.y=q
e.$flags&2&&C.h(e)
e[0]=q
for(v=1;v<64;){q=d.x
q===$&&C.a()
u=r.zI(q)
if(u==null)break
t=u&15
s=u>>>4
if(t===0){if(s<15)break
v+=16
continue}v+=s
t=r.A4(t)
e[B.l6[v]]=t;++v}},
apQ(d,e){var x,w,v=d.w
v===$&&C.a()
x=this.zI(v)
w=x===0?0:D.c.c4(this.A4(x),this.ax)
v=d.y
v===$&&C.a()
v+=w
d.y=v
e.$flags&2&&C.h(e)
e[0]=v},
apS(d,e){var x=e[0],w=this.ts()
w.toString
w=D.c.c4(w,this.ax)
e.$flags&2&&C.h(e)
e[0]=(x|w)>>>0},
apH(d,e){var x,w,v,u,t,s,r,q,p=this,o=p.CW
if(o>0){p.CW=o-1
return}x=p.Q
w=p.as
for(o=p.ax,v=e.$flags|0;x<=w;){u=d.x
u===$&&C.a()
u=p.zI(u)
u.toString
t=u&15
s=u>>>4
if(t===0){if(s<15){o=p.PL(s)
o.toString
p.CW=o+D.c.c4(1,s)-1
break}x+=16
continue}x+=s
r=B.l6[x]
u=p.A4(t)
q=D.c.c4(1,o)
v&2&&C.h(e)
e[r]=u*q;++x}},
apJ(d,e){var x,w,v,u,t,s,r,q,p=this,o=p.Q,n=p.as
A:for(x=p.ax,w=e.$flags|0,v=0;o<=n;){u=B.l6[o]
t=p.cx
switch(t){case 0:t=d.x
t===$&&C.a()
s=p.zI(t)
if(s==null)throw C.f(C.aS("Invalid progressive encoding"))
r=s&15
v=s>>>4
if(r===0)if(v<15){t=p.PL(v)
t.toString
p.CW=t+D.c.c4(1,v)
p.cx=4}else{p.cx=1
v=16}else{if(r!==1)throw C.f(C.aS("invalid ACn encoding"))
p.cy=p.A4(r)
p.cx=v!==0?2:3}continue A
case 1:case 2:q=e[u]
if(q!==0){t=p.ts()
t.toString
t=D.c.c4(t,x)
w&2&&C.h(e)
e[u]=q+t}else{--v
if(v===0)p.cx=t===2?3:0}break
case 3:t=e[u]
if(t!==0){q=p.ts()
q.toString
q=D.c.c4(q,x)
w&2&&C.h(e)
e[u]=t+q}else{t=p.cy
t===$&&C.a()
t=D.c.c4(t,x)
w&2&&C.h(e)
e[u]=t
p.cx=0}break
case 4:t=e[u]
if(t!==0){q=p.ts()
q.toString
q=D.c.c4(q,x)
w&2&&C.h(e)
e[u]=t+q}break}++o}if(p.cx===4)if(--p.CW===0)p.cx=0},
apW(d,e,f,g,h){var x,w,v=this.f
v===$&&C.a()
x=D.c.dU(f,v)*d.b+g
w=D.c.b5(f,v)*d.a+h
v=d.r
v===$&&C.a()
if(x>=v.length)return
v=v[x]
if(w>=v.length)return
e.$2(d,v[w])}}
A.IB.prototype={
gb9(){return B.UT},
i7(d,e){var x=A.b7u()
x.m9(d)
if(x.x.length!==1)throw C.f(C.aS("only single frame JPEGs supported"))
return A.bvP(x)},
d3(d){return this.i7(d,null)}}
A.Bs.prototype={
I(){return"PngDisposeMode."+this.b}}
A.Ke.prototype={
I(){return"PngBlendMode."+this.b}}
A.Kg.prototype={}
A.Y6.prototype={}
A.rr.prototype={
I(){return"PngFilterType."+this.b}}
A.av4.prototype={}
A.aoH.prototype={}
A.Kf.prototype={
gb9(){return B.UU},
xv(d){var x,w=A.bv(d,!0,null,0).hd(8)
for(x=0;x<8;++x)if(J.q(w.a,w.d+x)!==B.wY[x])return!1
return!0},
k5(b4){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1=this,b2=null,b3=A.bv(b4,!0,b2,0)
b1.d=b3
x=b3.hd(8)
for(w=0;w<8;++w)if(J.q(x.a,x.d+w)!==B.wY[w])return b2
for(b3=b1.a,v=b3.cx,u=y.t,t=b3.cy,s=y.L,r=b3.ax;;){q=b1.d
p=q.d-q.b
o=q.Y()
n=b1.d.lm(4)
switch(n){case"tEXt":q=b1.d
m=q.ft(o)
q.d=q.d+(m.c-m.d)
l=m.dR()
k=l.length
for(w=0;w<k;++w)if(l[w]===0){q=w+1
r.m(0,D.cz.d3(new Uint8Array(l.subarray(0,C.nt(0,w,k)))),D.cz.d3(new Uint8Array(l.subarray(q,C.nt(q,b2,k)))))
break}b1.d.d+=4
break
case"pHYs":q=b1.d
m=q.ft(o)
q.d=q.d+(m.c-m.d)
j=A.aY(m,b2,0)
j.Y()
j.Y()
J.q(j.a,j.d++)
b1.d.d+=4
break
case"IHDR":q=b1.d
m=q.ft(o)
q.d=q.d+(m.c-m.d)
i=A.aY(m,b2,0)
h=i.dR()
b3.a=i.Y()
b3.b=i.Y()
b3.c=J.q(i.a,i.d++)
b3.d=J.q(i.a,i.d++)
J.q(i.a,i.d++)
b3.f=J.q(i.a,i.d++)
b3.r=J.q(i.a,i.d++)
q=b3.d
if(!(q===0||q===2||q===3||q===4||q===6))return b2
if(b3.f!==0)return b2
switch(q){case 0:if(!D.d.n(C.b([1,2,4,8,16],u),b3.c))return b2
break
case 2:if(!D.d.n(C.b([8,16],u),b3.c))return b2
break
case 3:if(!D.d.n(C.b([1,2,4,8],u),b3.c))return b2
break
case 4:if(!D.d.n(C.b([8,16],u),b3.c))return b2
break
case 6:if(!D.d.n(C.b([8,16],u),b3.c))return b2
break}if(b1.d.Y()!==A.nu(h,A.nu(new C.eh(n),0)))throw C.f(C.aS("Invalid "+n+" checksum"))
break
case"PLTE":q=b1.d
m=q.ft(o)
q.d=q.d+(m.c-m.d)
b3.w=m.dR()
if(b1.d.Y()!==A.nu(s.a(b3.w),A.nu(new C.eh(n),0)))throw C.f(C.aS("Invalid "+n+" checksum"))
break
case"tRNS":q=b1.d
m=q.ft(o)
q.d=q.d+(m.c-m.d)
b3.x=m.dR()
g=b1.d.Y()
q=b3.x
q.toString
if(g!==A.nu(q,A.nu(new C.eh(n),0)))throw C.f(C.aS("Invalid "+n+" checksum"))
break
case"IEND":b1.d.d+=4
break
case"gAMA":if(o!==4)throw C.f(C.aS("Invalid gAMA chunk"))
b1.d.Y()
b1.d.d+=4
break
case"IDAT":t.push(p)
q=b1.d
q.d=(q.d+=o)+4
break
case"acTL":b3.ch=b1.d.Y()
b1.d.Y()
b1.d.d+=4
break
case"fcTL":b1.d.Y()
f=b1.d.Y()
e=b1.d.Y()
d=b1.d.Y()
a0=b1.d.Y()
a1=b1.d.aQ()
a2=b1.d.aQ()
q=b1.d
a3=J.q(q.a,q.d++)
q=b1.d
a4=J.q(q.a,q.d++)
q=B.WD[a3]
a5=B.a_E[a4]
v.push(new A.Y6(C.b([],u),f,e,d,a0,a1,a2,q,a5))
b1.d.d+=4
break
case"fdAT":b1.d.Y()
D.d.gaI(v).y.push(p)
q=b1.d
q.d=(q.d+=o-4)+4
break
case"bKGD":q=b3.d
if(q===3){q=b1.d
a6=J.q(q.a,q.d++);--o
a7=a6*3
q=b3.w
a8=q[a7]
a9=q[a7+1]
b0=q[a7+2]
q=b3.x
if(q!=null){q=D.o.n(q,a6)?0:255
a5=new Uint8Array(4)
a5[0]=a8
a5[1]=a9
a5[2]=b0
a5[3]=q
b3.z=new C.zv(a5)}else{q=new Uint8Array(3)
q[0]=a8
q[1]=a9
q[2]=b0
b3.z=new C.Gm(q)}}else if(q===0||q===4){b1.d.aQ()
o-=2}else if(q===2||q===6){q=b1.d
q.aQ()
q.aQ()
q.aQ()
o-=24}if(o>0)b1.d.d+=o
b1.d.d+=4
break
case"iCCP":b3.Q=b1.d.CM()
q=b1.d
J.q(q.a,q.d++)
q=b3.Q
a5=b1.d
m=a5.ft(o-(q.length+2))
a5.d=a5.d+(m.c-m.d)
b3.at=m.dR()
b1.d.d+=4
break
default:q=b1.d
q.d=(q.d+=o)+4
break}if(n==="IEND")break
q=b1.d
if(q.d>=q.c)return b2}return b3},
fv(b7){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9=this,b0=null,b1=null,b2=a9.a,b3=b2.a,b4=b2.b,b5=b2.cx,b6=b5.length
if(b6===0||b7===0){w=C.b([],y.a)
b5=b2.cy
v=b5.length
for(u=0,t=0;t<v;++t){b6=a9.d
b6===$&&C.a()
b6.d=b5[t]
s=b6.Y()
r=a9.d.lm(4)
b6=a9.d
q=b6.ft(s)
b6.d=b6.d+(q.c-q.d)
p=q.dR()
u+=p.length
w.push(p)
if(a9.d.Y()!==A.nu(p,A.nu(new C.eh(r),0)))throw C.f(C.aS("Invalid "+r+" checksum"))}b1=new Uint8Array(u)
for(b5=w.length,o=0,n=0;n<w.length;w.length===b5||(0,C.G)(w),++n){p=w[n]
J.b4P(b1,o,p)
o+=p.length}}else{if(b7>=b6)throw C.f(C.aS("Invalid Frame Number: "+b7))
m=b5[b7]
b3=m.b
b4=m.c
w=C.b([],y.a)
for(b5=m.y,u=0,t=0;t<b5.length;++t){b6=a9.d
b6===$&&C.a()
b6.d=b5[t]
s=b6.Y()
b6=a9.d
b6.lm(4)
b6.d+=4
b6=a9.d
q=b6.ft(s-4)
b6.d=b6.d+(q.c-q.d)
p=q.dR()
u+=p.length
w.push(p)}b1=new Uint8Array(u)
for(b5=w.length,o=0,n=0;n<w.length;w.length===b5||(0,C.G)(w),++n){p=w[n]
J.b4P(b1,o,p)
o+=p.length}}b5=b2.d
l=1
if(!(b5===3))if(!(b5===0)){if(b5===4)b5=2
else b5=b5===6?4:3
l=b5}x=null
try{x=B.eI.u_(A.qT(b1,1,b0,0),!1)}catch(k){return b0}j=A.bv(x,!0,b0,0)
a9.c=a9.b=0
i=b0
if(b2.d===3){b5=b2.w
if(b5!=null){h=b5.length/3|0
g=b2.x
b6=g!=null
f=b6?g.length:0
e=b6?4:3
i=new C.kC(new Uint8Array(h*e),h,e)
for(b6=e===4,t=0,d=0;t<h;++t,d+=3){a0=b6&&t<f?g[t]:255
i.DX(t,b5[d],b5[d+1],b5[d+2],a0)}}}if(b2.d===0&&b2.x!=null&&i==null&&b2.c<=8){g=b2.x
a1=g.length
b5=b2.c
h=D.c.cv(1,b5)
b6=new Uint8Array(h*4)
i=new C.kC(b6,h,4)
if(b5===1)a2=255
else if(b5===2)a2=85
else{b5=b5===4?17:1
a2=b5}for(t=0;t<h;++t){a3=t*a2
i.DX(t,a3,a3,a3,255)}for(t=0;t<a1;t+=2){a4=(g[t]&255)<<8|g[t+1]&255
if(a4<h)b6[a4*4+3]=0}}b5=b2.c
if(b5===1)a5=D.co
else if(b5===2)a5=D.c9
else{if(b5===4)b6=D.cp
else b6=b5===16?D.bd:D.x
a5=b6}b6=b2.d
if(b6===0&&b2.x!=null&&b5>8)l=4
a6=C.dS(b0,b0,a5,0,D.aq,b4,b0,0,b6===2&&b2.x!=null?4:l,i,D.x,b3,!1)
a7=b2.a
a8=b2.b
b2.a=b3
b2.b=b4
a9.e=0
if(b2.r!==0){b5=b4+7>>>3
a9.tr(j,a6,0,0,8,8,b3+7>>>3,b5)
b6=b3+3
a9.tr(j,a6,4,0,8,8,b6>>>3,b5)
b5=b4+3
a9.tr(j,a6,0,4,4,8,b6>>>2,b5>>>3)
b6=b3+1
a9.tr(j,a6,2,0,4,4,b6>>>2,b5>>>2)
b5=b4+1
a9.tr(j,a6,0,2,2,4,b6>>>1,b5>>>2)
a9.tr(j,a6,1,0,2,2,b3>>>1,b5>>>1)
a9.tr(j,a6,0,1,1,2,b3,b4>>>1)}else a9.aC9(j,a6)
b2.a=a7
b2.b=a8
b5=b2.at
if(b5!=null)a6.c=new A.I6(b2.Q,B.oF,b5)
b2=b2.ax
if(b2.a!==0)a6.aJ_(b2)
return a6},
i7(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=null
if(g.k5(d)==null)return f
x=g.a
w=x.cx
v=w.length
if(v===0){x=g.fv(0)
x.toString
return x}for(v=y.g,u=f,t=u,s=0;s<x.ch;++s){e=w[s]
r=g.fv(s)
if(r==null)continue
if(t==null||u==null){t=r.AW(r.giI())
q=e.f
t.y=D.b.B((q===0||e.r===0?0:q/e.r)*1000)
u=t
continue}q=s-1
p=w[q]
o=r.a
n=o==null
m=n?f:o.a
if(m==null)m=0
l=u.a
k=l==null
j=k?f:l.a
if(m===(j==null?0:j)){o=n?f:o.b
if(o==null)o=0
n=k?f:l.b
o=o===(n==null?0:n)&&e.d===0&&e.e===0&&e.x===B.Gc}else o=!1
if(o){q=e.f
r.y=D.b.B((q===0||e.r===0?0:q/e.r)*1000)
t.jw(r)
u=r
continue}i=t.x
u=C.Av((i===$?t.x=C.b([],v):i)[q],!1,!1)
h=p.w
if(h===B.Ge){q=p.d
o=p.e
n=x.z
if(n==null){n=new Uint8Array(4)
m=new C.zv(n)
n[0]=0
n[1]=0
n[2]=0
n[3]=0
n=m}A.bvy(u,!1,n,q,q+p.b-1,o,o+p.c-1)}else if(h===B.Gf&&s>1){i=t.x
if(i===$)i=t.x=C.b([],v)
q=p.d
o=p.e
n=p.b
m=p.c
u=A.b3a(u,i[s-2],B.mO,m,n,q,o,m,n,q,o)}q=e.f
u.y=D.b.B((q===0||e.r===0?0:q/e.r)*1000)
q=e.x===B.Gd?B.mO:B.mN
u=A.b3a(u,r,q,f,f,e.d,e.e,f,f,f,f)
t.jw(u)}return t},
d3(d){return this.i7(d,null)},
tr(a0,a1,a2,a3,a4,a5,a6,a7){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=this,e=f.a,d=e.d
if(d===4)x=2
else if(d===2)x=3
else{d=d===6?4:1
x=d}w=x*e.c
v=D.c.L(w+7,3)
u=D.c.L(w*a6+7,3)
t=C.b([null,null],y.e)
s=C.b([0,0,0,0],y.t)
for(e=a4>1,r=a4-a2,q=a3,p=0,o=0;p<a7;++p,q+=a5,++f.e){n=B.wV[J.q(a0.a,a0.d++)]
m=a0.ft(u)
a0.d=a0.d+(m.c-m.d)
d=m.dR()
t[o]=d
o=1-o
f.a5Z(n,v,d,t[o])
f.c=f.b=0
l=new A.hs(d,0,d.length,0,!0)
for(d=r<=1,k=a2,j=0;j<a6;++j,k+=a4){f.a3w(l,s)
i=a1.a
i=i==null?null:i.dj(k,q,null)
f.Q9(i==null?new C.dU():i,s)
if(!d||e)for(h=0;h<a4;++h)for(i=q+h,g=0;g<r;++g)f.Q9(a1.h0(k+g,i),s)}}},
aC9(d,a0){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=g.a,e=f.d
if(e===4)x=2
else if(e===2)x=3
else{e=e===6?4:1
x=e}w=x*f.c
v=f.a
u=f.b
t=D.c.L(v*w+7,3)
s=D.c.L(w+7,3)
r=C.aT(t,0,!1,y.p)
q=C.b([r,r],y.S)
p=C.b([0,0,0,0],y.t)
f=a0.a
o=f.gR(f)
o.q()
for(n=0,m=0;n<u;++n,m=j){l=B.wV[J.q(d.a,d.d++)]
k=d.ft(t)
d.d=d.d+(k.c-k.d)
f=k.dR()
q[m]=f
j=1-m
g.a5Z(l,s,f,q[j])
g.c=g.b=0
f=q[m]
e=f.length
i=new A.hs(f,0,e,0,!0)
for(h=0;h<v;++h){g.a3w(i,p)
g.Q9(o.gK(),p)
o.q()}}},
a5Z(d,e,f,g){var x,w,v,u,t,s,r,q,p,o,n,m,l=f.length
switch(d.a){case 0:break
case 1:for(x=e;x<l;++x)f[x]=f[x]+f[x-e]&255
break
case 2:for(w=g!=null,x=0;x<l;++x){v=w?g[x]:0
f[x]=f[x]+v&255}break
case 3:for(w=g!=null,x=0;x<l;++x){u=x<e?0:f[x-e]
v=w?g[x]:0
f[x]=f[x]+D.c.L(u+v,1)&255}break
case 4:for(w=g==null,t=!w,x=0;x<l;++x){s=x<e
u=s?0:f[x-e]
v=t?g[x]:0
r=s||w?0:g[x-e]
q=u+v-r
p=Math.abs(q-u)
o=Math.abs(q-v)
n=Math.abs(q-r)
if(p<=o&&p<=n)m=u
else m=o<=n?v:r
f[x]=f[x]+m&255}break
default:throw C.f(C.aS("Invalid filter value: "+d.k(0)))}},
mq(d,e){var x,w,v,u,t,s=this
if(e===0)return 0
if(e===8)return d.bp()
if(e===16)return d.aQ()
for(x=d.c;w=s.c,w<e;){w=d.d
if(w>=x)throw C.f(C.aS("Invalid PNG data."))
v=d.a
d.d=w+1
u=J.q(v,w)
w=s.c
s.b=D.c.cv(u,w)
s.c=w+8}if(e===1)t=1
else if(e===2)t=3
else{if(e===4)x=15
else x=0
t=x}x=w-e
w=D.c.dl(s.b,x)
s.c=x
return w&t},
a3w(d,e){var x=this,w=x.a,v=w.d
switch(v){case 0:e[0]=x.mq(d,w.c)
return
case 2:e[0]=x.mq(d,w.c)
e[1]=x.mq(d,w.c)
e[2]=x.mq(d,w.c)
return
case 3:e[0]=x.mq(d,w.c)
return
case 4:e[0]=x.mq(d,w.c)
e[1]=x.mq(d,w.c)
return
case 6:e[0]=x.mq(d,w.c)
e[1]=x.mq(d,w.c)
e[2]=x.mq(d,w.c)
e[3]=x.mq(d,w.c)
return}throw C.f(C.aS("Invalid color type: "+v+"."))},
Q9(d,e){var x,w,v,u,t,s,r,q=this.a,p=q.d
switch(p){case 0:p=q.x
if(p!=null&&q.c>8){q=p[0]
p=p[1]
x=e[0]
d.e5(x,x,x,x!==((q&255)<<24|p&255)>>>0?d.gb6():0)
return}d.h2(e[0],0,0)
return
case 2:w=e[0]
x=e[1]
v=e[2]
q=q.x
if(q!=null){p=q[0]
u=q[1]
t=q[2]
s=q[3]
r=q[4]
q=q[5]
if(w!==((p&255)<<8|u&255)||x!==((t&255)<<8|s&255)||v!==((r&255)<<8|q&255)){d.e5(w,x,v,d.gb6())
return}}d.h2(w,x,v)
return
case 3:d.sce(e[0])
return
case 4:d.h2(e[0],e[1],0)
return
case 6:d.e5(e[0],e[1],e[2],e[3])
return}throw C.f(C.aS("Invalid color type: "+p+"."))}}
A.Bt.prototype={
I(){return"PngFilter."+this.b}}
A.a_l.prototype={
jw(d){var x,w,v,u,t,s,r,q,p,o=this,n=8192
if(!(d.gjH()&&d.gb9()!==D.bd))x=d.gi4()<8&&!d.glc()&&d.giI()>1
else x=!0
if(x)d=d.j8(D.x)
if(o.w==null){x=C.ij(!0,n)
o.w=x
x.fF(C.b([137,80,78,71,13,10,26,10],y.t))
w=C.ij(!0,n)
w.bE(d.gbJ())
w.bE(d.gaG())
w.a3(d.gi4())
if(d.glc())x=3
else if(d.giI()===1)x=0
else if(d.giI()===2)x=4
else x=d.giI()===3?2:6
w.a3(x)
w.a3(0)
w.a3(0)
w.a3(0)
x=o.w
x.toString
o.mu(x,"IHDR",J.c6(D.o.ga1(w.c),0,w.a))
x=d.c
if(x!=null){w=C.ij(!0,n)
w.fF(new C.eh(x.a))
w.a3(0)
w.a3(0)
w.fF(x.aKo())
x=o.w
x.toString
o.mu(x,"iCCP",J.c6(D.o.ga1(w.c),0,w.a))}if(d.glc()){x=o.a
if(x!=null){x=x.a
x===$&&C.a()
o.a79(x)}else{x=d.a
x=x==null?null:x.gc0()
x.toString
o.a79(x)}}if(o.r){w=C.ij(!0,n)
x=o.e
x===$&&C.a()
w.bE(x)
w.bE(o.c)
x=o.w
x.toString
o.mu(x,"acTL",J.c6(D.o.ga1(w.c),0,w.a))}}v=d.glc()?1:d.giI()
u=d.gb9()===D.bd?2:1
x=d.gbJ()
t=d.gaG()
s=d.gaG()
r=new Uint8Array(x*t*v*u+s)
o.aCa(0,d,r)
q=B.ta.a9G(r,o.d)
x=d.d
if(x!=null)for(x=new C.d6(x,x.r,x.e);x.q();){t=x.d
s=d.d.h(0,t)
s.toString
w=new C.ZN(!0,new Uint8Array(8192))
w.fF(D.p_.cH(t))
w.a3(0)
w.fF(D.p_.cH(s))
t=o.w
t.toString
o.mu(t,"tEXt",J.c6(D.o.ga1(w.c),0,w.a))}if(o.r){w=C.ij(!0,n)
w.bE(o.f)
w.bE(d.gbJ())
w.bE(d.gaG())
w.bE(0)
w.bE(0)
w.ee(d.y)
w.ee(1000)
w.a3(1)
w.a3(0)
x=o.w
x.toString
o.mu(x,"fcTL",J.c6(D.o.ga1(w.c),0,w.a));++o.f}if(o.f<=1){x=o.w
x.toString
o.mu(x,"IDAT",q)}else{p=C.ij(!0,n)
p.bE(o.f)
p.fF(q)
x=o.w
x.toString
o.mu(x,"fdAT",J.c6(D.o.ga1(p.c),0,p.a));++o.f}},
aNq(){var x,w=this,v=w.w
if(v==null)return null
w.mu(v,"IEND",C.b([],y.t))
w.f=0
v=w.w
x=J.c6(D.o.ga1(v.c),0,v.a)
w.w=null
return x},
Ir(d,e){var x,w,v,u,t,s=this,r=d.gfU().length
if(r<=1){s.e=1
s.r=!1
s.jw(d)}else{r=d.gfU().length
s.e=r
s.r=r>1
s.c=d.r
if(d.glc()){x=new A.atU(new Int32Array(256))
x.az6(256)
x.aIT(d)
s.a=x
for(r=d.gfU(),w=r.length,v=0;v<r.length;r.length===w||(0,C.G)(r),++v){u=r[v]
if(u!==d){x.a2k(u)
x.a08()
x.a28()
x.a_9()}}}for(r=d.gfU(),w=r.length,v=0;v<r.length;r.length===w||(0,C.G)(r),++v){u=r[v]
t=s.a
if(t!=null)s.jw(t.aeU(u))
else s.jw(u)}}r=s.aNq()
r.toString
return r},
l7(d){return this.Ir(d,!1)},
a79(d){var x,w,v,u=this
if(d.gb9()===D.x&&d.b===3&&d.a===256){x=u.w
x.toString
u.mu(x,"PLTE",J.c6(d.ga1(d),0,null))}else{x=d.a
w=C.ij(!0,x*3)
for(v=0;v<x;++v){w.a3(D.b.B(d.io(v)))
w.a3(D.b.B(d.im(v)))
w.a3(D.b.B(d.il(v)))}x=u.w
x.toString
u.mu(x,"PLTE",J.c6(D.o.ga1(w.c),0,w.a))}if(d.b===4){x=d.a
w=C.ij(!0,x)
for(v=0;v<x;++v)w.a3(D.b.B(d.jW(v)))
x=u.w
x.toString
u.mu(x,"tRNS",J.c6(D.o.ga1(w.c),0,w.a))}},
mu(d,e,f){d.bE(f.length)
d.fF(new C.eh(e))
d.fF(f)
d.bE(A.nu(f,A.nu(new C.eh(e),0)))},
aCa(d,e,f){var x,w,v=this,u=e.glc()?B.a8X:v.b,t=e.ga1(0),s=e.a.gkz(),r=e.glc()?1:e.giI(),q=D.c.L(r*e.gi4()+7,3),p=e.gi4()+7>>>3,o=u.a,n=J.hK(t),m=0,l=0,k=null,j=0
for(;;){x=e.a
x=x==null?null:x.b
if(!(j<(x==null?0:x)))break
w=n.AK(t,l,s)
l+=s
switch(o){case 1:m=v.arF(w,p,q,f,m)
break
case 2:m=v.arG(w,k,p,f,m)
break
case 3:m=v.arB(w,k,p,q,f,m)
break
case 4:m=v.arD(w,k,p,q,f,m)
break
default:m=v.arC(w,p,f,m)
break}++j
k=w}},
a73(d,e,f,g,h){var x,w,v;--d
for(x=g.$flags|0;d>=0;h=w){w=h+1
v=e[f+d]
x&2&&C.h(g)
g[h]=v;--d}return h},
arC(d,e,f,g){var x,w,v=g+1
f.$flags&2&&C.h(f)
f[g]=0
x=d.length
if(e===1)for(g=v,w=0;w<x;++w,g=v){v=g+1
f[g]=d[w]}else for(g=v,w=0;w<x;w+=e)g=this.a73(e,d,w,f,g)
return g},
arF(d,e,f,g,h){var x,w,v,u,t,s,r=h+1
g.$flags&2&&C.h(g)
g[h]=1
for(h=r,x=0;x<f;x+=e)h=this.a73(e,d,x,g,h)
w=d.length
for(v=e-1,x=f;x<w;x+=e)for(u=v,t=0;t<e;++t,--u,h=r){r=h+1
s=x+u
g[h]=d[s]-d[s-f]&255}return h},
arG(d,e,f,g,h){var x,w,v,u,t,s,r,q=h+1
g.$flags&2&&C.h(g)
g[h]=2
x=d.length
for(w=f-1,v=e!=null,h=q,u=0;u<x;u+=f)for(t=w,s=0;s<f;++s,--t,h=q){r=v?e[u+t]:0
q=h+1
g[h]=d[u+t]-r&255}return h},
arB(d,e,f,g,h,i){var x,w,v,u,t,s,r,q,p,o=i+1
h.$flags&2&&C.h(h)
h[i]=3
x=d.length
for(w=f-1,v=e==null,i=o,u=0;u<x;u+=f)for(t=w,s=0;s<f;++s,--t,i=o){r=u+t
q=r<g?0:d[r-g]
p=v?0:e[r]
o=i+1
h[i]=d[r]-(q+p>>>1)}return i},
aB0(d,e,f){var x=d+e-f,w=x>d?x-d:d-x,v=x>e?x-e:e-x,u=x>f?x-f:f-x
if(w<=v&&w<=u)return d
else if(v<=u)return e
return f},
arD(d,e,f,g,h,i){var x,w,v,u,t,s,r,q,p,o,n,m=i+1
h.$flags&2&&C.h(h)
h[i]=4
x=d.length
for(w=f-1,v=e==null,i=m,u=0;u<x;u+=f)for(t=w,s=0;s<f;++s,--t,i=m){r=u+t
q=r<g
p=q?0:d[r-g]
o=v?0:e[r]
n=q||v?0:e[r-g]
m=i+1
h[i]=d[r]-this.aB0(p,o,n)&255}return i}}
A.rs.prototype={
I(){return"PnmFormat."+this.b}}
A.wD.prototype={}
A.av5.prototype={
gb9(){return B.UV},
xv(d){var x
this.b=A.bv(d,!1,null,0)
x=this.Fn()
if(x==="P1"||x==="P2"||x==="P5"||x==="P3"||x==="P6")return!0
return!1},
i7(d,e){if(this.k5(d)==null)return null
return this.fv(0)},
k5(d){var x,w,v=this
v.b=A.bv(d,!1,null,0)
x=v.Fn()
if(x==="P1"){w=v.a=new A.wD(B.iO)
w.e=B.Gh}else if(x==="P2"){w=v.a=new A.wD(B.iO)
w.e=B.Gi}else if(x==="P5"){w=v.a=new A.wD(B.iO)
w.e=B.pY}else if(x==="P3"){w=v.a=new A.wD(B.iO)
w.e=B.Gj}else if(x==="P6"){w=v.a=new A.wD(B.iO)
w.e=B.pZ}else return v.b=null
w.a=v.A_()
w=v.a
w.toString
w.b=v.A_()
w=v.a
if(w.a===0||w.b===0)return v.a=v.b=null
return w},
fv(d){var x,w,v,u,t,s=this,r=null,q=s.a
if(q==null)return r
x=q.e
if(x===B.Gh){x=q.a
w=C.dS(r,r,D.co,0,D.aq,q.b,r,0,1,r,D.x,x,!1)
for(q=w.a,q=q.gR(q);q.q();){v=q.gK()
if(s.Fn()==="1")v.h2(1,1,1)
else v.h2(0,0,0)}return w}else if(x===B.Gi||x===B.pY){u=s.A_()
if(u===0)return r
q=s.a
x=q.a
q=q.b
w=C.dS(r,r,s.aao(u),0,D.aq,q,r,0,1,r,D.x,x,!1)
for(q=w.a,q=q.gR(q);q.q();){v=q.gK()
t=s.G9(s.a.e,u)
v.h2(t,t,t)}return w}else if(x===B.Gj||x===B.pZ){u=s.A_()
if(u===0)return r
q=s.a
x=q.a
q=q.b
w=C.dS(r,r,s.aao(u),0,D.aq,q,r,0,3,r,D.x,x,!1)
for(q=w.a,q=q.gR(q);q.q();)q.gK().h2(s.G9(s.a.e,u),s.G9(s.a.e,u),s.G9(s.a.e,u))
return w}return r},
aao(d){if(d>255)return D.bd
if(d>15)return D.x
if(d>3)return D.cp
if(d>1)return D.c9
return D.co},
G9(d,e){if(d===B.pY||d===B.pZ)return this.b.bp()
return this.A_()},
A_(){var x,w,v=this.Fn()
if(J.bZ(v)===0)return 0
try{x=C.fX(v,null)
return x}catch(w){return 0}},
Fn(){var x,w,v,u,t=this.b
if(t==null)return""
x=this.c
if(x.length!==0)return D.d.kw(x,0)
w=D.f.cL(t.aT8())
if(w.length===0)return""
while(D.f.c1(w,"#"))w=D.f.cL(this.b.ad6(70))
t=y.U
v=C.T(new C.aN(C.b(w.split(" "),y.s),new A.av6(),t),t.i("p.E"))
for(t=v.length,u=0;u<t;++u)if(D.f.c1(v[u],"#")){D.d.sC(v,u)
break}D.d.O(x,v)
if(x.length===0)return""
return D.d.kw(x,0)}}
A.Kr.prototype={
aT7(d,e,f,g,h,i,j){switch(h){case 0:g.toString
this.aCV(d,e,f,g)
break
case 1:if(i==null)i=this.aCS(d,f)
g.toString
this.aCU(d,e,f,g,i,j)
break
default:throw C.f(C.aS("Unsupported compression: "+h))}},
aCS(d,e){var x,w=new Uint16Array(e)
for(x=0;x<e;++x)w[x]=d.aQ()
return w},
aCV(d,e,f,g){var x,w=e*f
if(g===16)w*=2
if(w>d.c-d.d){x=new Uint8Array(w)
this.c=x
D.o.ic(x,0,w,255)
return}this.c=d.hd(w).dR()},
aCU(d,e,f,g,h,i){var x,w,v,u,t,s,r=e*f
if(g===16)r*=2
x=new Uint8Array(r)
this.c=x
w=i*f
if(w>=h.length){D.o.ic(x,0,r,255)
return}for(v=0,u=0;u<f;++u,w=t){t=w+1
s=d.ft(h[w])
d.d=d.d+(s.c-s.d)
this.aq0(s,this.c,v)
v+=e}},
aq0(d,e,f){var x,w,v,u,t,s,r,q,p
for(x=d.c,w=e.$flags|0,v=e.length;u=d.d,u<x;){t=d.a
d.d=u+1
u=J.q(t,u)
t=$.iC()
t.$flags&2&&C.h(t)
t[0]=u
s=$.jq()[0]
if(s<0){s=1-s
r=J.q(d.a,d.d++)
if(f+s>v)s=v-f
for(q=0;q<s;++q,f=p){p=f+1
w&2&&C.h(e)
e[f]=r}}else{++s
if(f+s>v)s=v-f
for(q=0;q<s;++q,f=p){p=f+1
u=J.q(d.a,d.d++)
w&2&&C.h(e)
e[f]=u}}}}}
A.lD.prototype={
I(){return"PsdColorMode."+this.b}}
A.avy.prototype={
gabY(){$===$&&C.a()
return $},
alZ(d){var x,w,v=this
v.as=A.bv(d,!0,null,0)
v.aCy()
if(v.c!==943870035)return
x=v.as.Y()
v.as.hd(x)
x=v.as.Y()
v.as.hd(x)
x=v.as.Y()
v.as.hd(x)
w=v.as
v.at=w.hd(w.c-w.d)},
p8(){var x,w=this
if(w.c===943870035){x=w.as
x===$&&C.a()
x=x==null}else x=!0
if(x)return!1
w.aCT()
w.at=w.as=null
return!0},
a95(){if(!this.p8())return null
return this.aTL()},
aTL(){var x,w=this,v=null,u=w.y
if(u!=null)return u
u=w.a
u=C.dS(v,v,D.x,0,D.aq,w.b,v,0,4,v,D.x,u,!1)
w.y=u
u.ae(0)
for(x=0;D.c.Wn(x,w.gabY().length);++x)w.gabY()
u=w.y
u.toString
return u},
aCy(){var x,w,v=this,u=v.as
u===$&&C.a()
v.c=u.Y()
u=v.as.aQ()
v.d=u
if(u!==1){v.c=0
return}x=v.as.hd(6)
for(w=0;w<6;++w)if(J.q(x.a,x.d+w)!==0){v.c=0
return}v.e=v.as.aQ()
v.b=v.as.Y()
v.a=v.as.Y()
v.f=v.as.aQ()
v.r=B.a3Q[v.as.aQ()]},
aCT(){var x,w,v,u,t,s,r=this,q=r.at
q===$&&C.a()
q.d=q.b
x=q.aQ()
if(x===1){q=r.b
w=r.e
w===$&&C.a()
v=q*w
u=new Uint16Array(v)
for(t=0;t<v;++t)u[t]=r.at.aQ()}else u=null
r.x=C.b([],y.bV)
t=0
for(;;){q=r.e
q===$&&C.a()
if(!(t<q))break
q=r.x
w=r.at
w.toString
s=t===3?-1:t
s=new A.Kr(s)
s.aT7(w,r.a,r.b,r.f,x,u,t)
q.push(s);++t}r.y=A.bn5(r.r,r.f,r.a,r.b,r.x)}}
A.avx.prototype={
gb9(){return B.UW},
i7(d,e){var x,w,v,u=null,t=A.b8H(d)
this.a=t
x=1
if(x===1){t=t.a95()
return t}for(w=u,v=0;v<x;++v){t=this.a
e=t==null?u:t.a95()
if(e==null)continue
if(w==null){e.w=B.S8
w=e}else w.jw(e)}return w}}
A.a_B.prototype={}
A.oT.prototype={
ao(d,e){return new A.oT(this.a*e,this.b*e,this.c*e)},
U(d,e){return new A.oT(this.a+e.a,this.b+e.b,this.c+e.c)},
Z(d,e){return new A.oT(this.a-e.a,this.b-e.b,this.c-e.c)}}
A.hy.prototype={
ao(d,e){var x=this
return new A.hy(x.a*e,x.b*e,x.c*e,x.d*e)},
U(d,e){var x=this
return new A.hy(x.a+e.a,x.b+e.b,x.c+e.c,x.d+e.d)},
Z(d,e){var x=this
return new A.hy(x.a-e.a,x.b-e.b,x.c-e.c,x.d-e.d)}}
A.Ks.prototype={
gaG(){return this.b}}
A.BH.prototype={
gaG(){return this.f}}
A.a_A.prototype={
gaG(){return this.b}}
A.kE.prototype={
sAR(d){var x=this.a,w=this.b
x.$flags&2&&C.h(x)
x[w+1]=d},
Ds(){var x=this.e,w=this.d
if(x)return new A.oT(B.dq[w>>>9],B.dq[w>>>4&31],B.cP[w&15])
else return new A.oT(B.cP[w>>>7&15],B.cP[w>>>3&15],B.l5[w&7])},
Du(){var x=this.e,w=this.d
if(x)return new A.hy(B.dq[w>>>9],B.dq[w>>>4&31],B.cP[w&15],255)
else return new A.hy(B.cP[w>>>7&15],B.cP[w>>>3&15],B.l5[w&7],B.l5[w>>>11&7])},
Dt(){var x=this.r,w=this.f
if(x)return new A.oT(B.dq[w>>>10],B.dq[w>>>5&31],B.dq[w&31])
else return new A.oT(B.cP[w>>>8&15],B.cP[w>>>4&15],B.cP[w&15])},
Dv(){var x=this.r,w=this.f
if(x)return new A.hy(B.dq[w>>>10],B.dq[w>>>5&31],B.dq[w&31],255)
else return new A.hy(B.cP[w>>>8&15],B.cP[w>>>4&15],B.cP[w&15],B.l5[w>>>12&7])},
zt(){var x=this,w=x.c?1:0,v=x.d,u=x.e?1:0,t=x.f,s=x.r?1:0
return(w|(v&16383)<<1|u<<15|(t&32767)<<16|s<<31)>>>0},
nr(){var x=this,w=x.a[x.b+1]
x.c=(w&1)===1
x.sAR(x.zt())
x.d=w>>>1&16383
x.sAR(x.zt())
x.e=(w>>>15&1)===1
x.sAR(x.zt())
x.f=w>>>16&32767
x.sAR(x.zt())
x.r=(w>>>31&1)===1
x.sAR(x.zt())}}
A.avz.prototype={
gb9(){return B.UX},
k5(d){var x,w=this,v=d.length,u=v-(v>>>1&1431655765)>>>0
u=(u&858993459)+(u>>>2&858993459)
if((u+(u>>>4)>>>0&252645135)*16843009>>>0>>>24===1){x=w.apL(d)
if(x!=null){w.a=d
return w.b=x}}x=w.aq_(d)
if(x!=null){w.a=d
return w.b=x}x=w.apY(d)
if(x!=null){w.a=d
return w.b=x}return null},
aq_(d){var x,w,v=A.bv(d,!1,null,0)
if(v.Y()!==52)return null
if(v.Y()!==55727696)return null
x=C.b([0,0,0,0],y.t)
w=new A.BH(x)
v.Y()
w.b=v.Y()
x[0]=v.bp()
x[1]=v.bp()
x[2]=v.bp()
x[3]=v.bp()
v.Y()
v.Y()
w.f=v.Y()
w.r=v.Y()
v.Y()
v.Y()
v.Y()
v.Y()
w.Q=v.Y()
return w},
apY(d){var x,w,v=A.bv(d,!1,null,0)
if(v.Y()!==52)return null
x=new A.Ks()
x.b=v.Y()
x.a=v.Y()
v.Y()
x.d=v.Y()
v.Y()
x.f=v.Y()
v.Y()
v.Y()
v.Y()
x.y=v.Y()
w=v.Y()
x.z=w
x.Q=v.Y()
if(w!==559044176)return null
return x},
apL(d){var x,w,v,u,t,s,r=null,q=d.length,p=A.bv(d,!1,r,0)
if(p.Y()!==0)return r
x=new A.a_A()
x.b=p.Y()
x.a=p.Y()
p.Y()
p.Y()
p.Y()
p.Y()
p.Y()
p.Y()
p.Y()
w=p.Y()
x.y=w
if(w===559044176)return r
v=0
u=8
if(!(q===32)){t=0
for(;;){if(!(t<10)){v=1
break}s=t<<1>>>0
if((D.c.c4(64,s)&q)>>>0!==0){u=D.c.c4(16,t)
v=1
break}if((D.c.c4(128,s)&q)>>>0!==0){u=D.c.c4(16,t)
break}++t}if(t===10)return r}if((v+1)*2===4)return r
x.b=x.a=u
return x},
fv(d){var x,w,v=this,u=v.b
if(u==null||v.a==null)return null
if(u instanceof A.a_A){u=u.a
x=v.b.gaG()
w=v.a
w.toString
return v.Nw(u,x,w)}else if(u instanceof A.Ks){u=v.a
u.toString
return v.apX(u)}else if(u instanceof A.BH){u=v.a
u.toString
return v.apZ(u)}return null},
i7(d,e){if(this.k5(d)==null)return null
return this.fv(0)},
apX(d){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j=d.length
if(j<52||l.b==null)return k
x=l.b
x.toString
y.ab.a(x)
w=A.bv(d,!1,k,0)
w.d+=52
v=x.Q
if(v<1)v=(x.d&4096)!==0?6:1
if(v!==1)return k
u=x.a
t=x.b
if(u*t*x.f/8>j-52)return k
switch(x.d&255){case 16:s=C.dS(k,k,D.x,0,D.aq,t,k,0,4,k,D.x,u,!1)
for(x=s.a,x=x.gR(x);x.q();){r=x.gK()
q=J.q(w.a,w.d++)
p=J.q(w.a,w.d++)
r.sa6(p&240)
r.sak((p&15)<<4)
r.sal(q&240)
r.san((q&15)<<4)}return s
case 17:s=C.dS(k,k,D.x,0,D.aq,t,k,0,4,k,D.x,u,!1)
for(x=s.a,x=x.gR(x);x.q();){r=x.gK()
o=w.aQ()
n=(o&1)!==0?255:0
r.sa6(o>>>8&248)
r.sak(o>>>3&248)
r.sal((o&62)<<2)
r.san(n)}return s
case 18:s=C.dS(k,k,D.x,0,D.aq,t,k,0,4,k,D.x,u,!1)
for(x=s.a,x=x.gR(x);x.q();){r=x.gK()
r.sa6(J.q(w.a,w.d++))
r.sak(J.q(w.a,w.d++))
r.sal(J.q(w.a,w.d++))
r.san(J.q(w.a,w.d++))}return s
case 19:s=C.dS(k,k,D.x,0,D.aq,t,k,0,3,k,D.x,u,!1)
for(x=s.a,x=x.gR(x);x.q();){r=x.gK()
o=w.aQ()
r.sa6(o>>>8&248)
r.sak(o>>>3&252)
r.sal((o&31)<<3)}return s
case 20:s=C.dS(k,k,D.x,0,D.aq,t,k,0,3,k,D.x,u,!1)
for(x=s.a,x=x.gR(x);x.q();){r=x.gK()
o=w.aQ()
r.sa6((o&31)<<3)
r.sak(o>>>2&248)
r.sal(o>>>7&248)}return s
case 21:s=C.dS(k,k,D.x,0,D.aq,t,k,0,3,k,D.x,u,!1)
for(x=s.a,x=x.gR(x);x.q();){r=x.gK()
r.sa6(J.q(w.a,w.d++))
r.sak(J.q(w.a,w.d++))
r.sal(J.q(w.a,w.d++))}return s
case 22:s=C.dS(k,k,D.x,0,D.aq,t,k,0,1,k,D.x,u,!1)
for(x=s.a,x=x.gR(x);x.q();)x.gK().sa6(J.q(w.a,w.d++))
return s
case 23:s=C.dS(k,k,D.x,0,D.aq,t,k,0,4,k,D.x,u,!1)
for(x=s.a,x=x.gR(x);x.q();){r=x.gK()
n=J.q(w.a,w.d++)
m=J.q(w.a,w.d++)
r.sa6(m)
r.sak(m)
r.sal(m)
r.san(n)}return s
case 24:return k
case 25:return x.y===0?l.a_p(u,t,w.dR()):l.Nw(u,t,w.dR())}return k},
apZ(d){var x,w,v,u=this
if(!(u.b instanceof A.BH))return null
x=A.bv(d,!1,null,0)
w=x.d+=52
v=y.aM.a(u.b)
x.d=w+v.Q
if(v.c[0]===0)switch(v.b){case 2:return u.a_p(v.r,v.f,x.dR())
case 3:return u.Nw(v.r,v.f,x.dR())}return null},
a_p(c5,c6,c7){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5=null,b6=C.dS(b5,b5,D.x,0,D.aq,c6,b5,0,3,b5,D.x,c5,!1),b7=c5/4|0,b8=b7-1,b9=J.iD(D.o.ga1(c7),0,null),c0=new A.kE(b9),c1=new A.kE(J.iD(D.o.ga1(c7),0,null)),c2=new A.kE(J.iD(D.o.ga1(c7),0,null)),c3=new A.kE(J.iD(D.o.ga1(c7),0,null)),c4=new A.kE(J.iD(D.o.ga1(c7),0,null))
for(x=0,w=0;x<b7;++x,w+=4)for(v=0,u=0;v<b7;++v,u+=4){c0.b=A.oU(v,x)<<1>>>0
c0.nr()
t=b9[c0.b]
s=c0.c?4:0
for(r=0,q=0;q<4;++q){p=(x+(q<2?-1:0)&b8)>>>0
o=(p+1&b8)>>>0
for(n=q+w,m=0;m<4;++m){l=(v+(m<2?-1:0)&b8)>>>0
k=(l+1&b8)>>>0
c1.b=A.oU(l,p)<<1>>>0
c1.nr()
c2.b=A.oU(k,p)<<1>>>0
c2.nr()
c3.b=A.oU(l,o)<<1>>>0
c3.nr()
c4.b=A.oU(k,o)<<1>>>0
c4.nr()
j=c1.Ds()
i=B.bW[r][0]
h=c2.Ds()
g=B.bW[r][1]
f=c3.Ds()
e=B.bW[r][2]
d=c4.Ds()
a0=B.bW[r][3]
a1=c1.Dt()
a2=B.bW[r][0]
a3=c2.Dt()
a4=B.bW[r][1]
a5=c3.Dt()
a6=B.bW[r][2]
a7=c4.Dt()
a8=B.bW[r][3]
a9=B.wJ[s+t&3]
b0=a9[0]
b1=a9[1]
b2=D.c.L((j.a*i+h.a*g+f.a*e+d.a*a0)*b0+(a1.a*a2+a3.a*a4+a5.a*a6+a7.a*a8)*b1,7)
b3=D.c.L((j.b*i+h.b*g+f.b*e+d.b*a0)*b0+(a1.b*a2+a3.b*a4+a5.b*a6+a7.b*a8)*b1,7)
b4=D.c.L((j.c*i+h.c*g+f.c*e+d.c*a0)*b0+(a1.c*a2+a3.c*a4+a5.c*a6+a7.c*a8)*b1,7)
b1=b6.a
if(b1!=null)b1.cE(m+u,n,b2,b3,b4)
t=t>>>2;++r}}}return b6},
Nw(b4,b5,b6){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4=null,a5=C.dS(a4,a4,D.x,0,D.aq,b5,a4,0,4,a4,D.x,b4,!1),a6=b4/4|0,a7=a6-1,a8=J.iD(D.o.ga1(b6),0,null),a9=new A.kE(a8),b0=new A.kE(J.iD(D.o.ga1(b6),0,null)),b1=new A.kE(J.iD(D.o.ga1(b6),0,null)),b2=new A.kE(J.iD(D.o.ga1(b6),0,null)),b3=new A.kE(J.iD(D.o.ga1(b6),0,null))
for(x=0,w=0;x<a6;++x,w+=4)for(v=0,u=0;v<a6;++v,u+=4){a9.b=A.oU(v,x)<<1>>>0
a9.nr()
t=a8[a9.b]
s=a9.c?4:0
for(r=0,q=0;q<4;++q){p=(x+(q<2?-1:0)&a7)>>>0
o=(p+1&a7)>>>0
for(n=q+w,m=0;m<4;++m){l=(v+(m<2?-1:0)&a7)>>>0
k=(l+1&a7)>>>0
b0.b=A.oU(l,p)<<1>>>0
b0.nr()
b1.b=A.oU(k,p)<<1>>>0
b1.nr()
b2.b=A.oU(l,o)<<1>>>0
b2.nr()
b3.b=A.oU(k,o)<<1>>>0
b3.nr()
j=b0.Du()
i=B.bW[r][0]
h=b1.Du()
g=B.bW[r][1]
g=new A.hy(j.a*i,j.b*i,j.c*i,j.d*i).U(0,new A.hy(h.a*g,h.b*g,h.c*g,h.d*g))
h=b2.Du()
i=B.bW[r][2]
i=g.U(0,new A.hy(h.a*i,h.b*i,h.c*i,h.d*i))
h=b3.Du()
g=B.bW[r][3]
f=i.U(0,new A.hy(h.a*g,h.b*g,h.c*g,h.d*g))
g=b0.Dv()
h=B.bW[r][0]
i=b1.Dv()
j=B.bW[r][1]
j=new A.hy(g.a*h,g.b*h,g.c*h,g.d*h).U(0,new A.hy(i.a*j,i.b*j,i.c*j,i.d*j))
i=b2.Dv()
h=B.bW[r][2]
h=j.U(0,new A.hy(i.a*h,i.b*h,i.c*h,i.d*h))
i=b3.Dv()
j=B.bW[r][3]
e=h.U(0,new A.hy(i.a*j,i.b*j,i.c*j,i.d*j))
d=B.wJ[s+t&3]
j=d[0]
i=d[1]
a0=D.c.L(f.a*j+e.a*i,7)
a1=D.c.L(f.b*j+e.b*i,7)
a2=D.c.L(f.c*j+e.c*i,7)
a3=D.c.L(f.d*d[2]+e.d*d[3],7)
i=a5.a
if(i!=null)i.h1(m+u,n,a0,a1,a2,a3)
t=t>>>2;++r}}}return a5}}
A.a2d.prototype={
m9(d){var x,w=this
if(d.c-d.d<18)return
w.a=d.bp()
w.b=d.bp()
x=d.bp()
w.c=x<12?B.a0l[x]:B.m2
d.aQ()
w.e=d.aQ()
w.f=d.bp()
d.aQ()
d.aQ()
w.x=d.aQ()
w.y=d.aQ()
w.z=d.bp()
w.Q=d.bp()},
abS(){var x=this,w=x.z
if(w!==8&&w!==16&&w!==24&&w!==32)return!1
w=x.c
if(w===B.es||w===B.et){if(x.e>256||x.b!==1)return!1
w=x.f
if(w!==16&&w!==24&&w!==32)return!1}else if(x.b===1)return!1
return!0}}
A.it.prototype={
I(){return"TgaImageType."+this.b}}
A.aCW.prototype={
gb9(){return B.UN},
i7(d,e){if(this.k5(d)==null)return null
return this.fv(0)},
k5(d){var x,w,v,u,t=this
t.a=new A.a2d(B.m2)
x=A.bv(d,!1,null,0)
t.b=x
w=x.hd(18)
t.a.m9(w)
x=t.a
if(!x.abS())return null
v=t.b
v.d+=x.a
u=x.c
if(u===B.es||u===B.et)x.as=v.hd(x.e*D.c.L(x.f,3)).dR()
x=t.a
x.ax=t.b.d
return x},
fv(d){var x=this,w=x.a
if(w==null)return null
w=w.c
if(w===B.IF)return x.a_o()
else if(w===B.IE||w===B.et)return x.aq2()
else if(w===B.es)return x.a_o()
return null},
a_k(d,e){var x,w,v,u,t,s,r,q=this,p=A.bv(d,!1,null,0),o=q.a.f
if(o===16){o=q.b
o===$&&C.a()
x=o.aQ()
w=x>>>7&248
v=x>>>2&248
u=(x&31)<<3
t=(x&32768)!==0?0:255
for(s=0;s<q.a.e;++s){e.nd(s,w)
e.nc(s,v)
e.nb(s,u)
e.na(s,t)}}else{r=o===32
for(s=0;s<q.a.e;++s){u=J.q(p.a,p.d++)
v=J.q(p.a,p.d++)
w=J.q(p.a,p.d++)
t=r?J.q(p.a,p.d++):255
e.nd(s,w)
e.nc(s,v)
e.nb(s,u)
e.na(s,t)}}},
aq2(){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=this,i=null,h=j.a,g=h.z,f=g===16,e=f||g===32,d=h.x,a0=h.y,a1=e?4:3
h=h.c
x=C.dS(i,i,D.x,0,D.aq,a0,i,0,a1,i,D.x,d,h===B.es||h===B.et)
h=x.a
if((h==null?i:h.gc0())!=null){h=j.a.as
h.toString
d=x.a
d=d==null?i:d.gc0()
d.toString
j.a_k(h,d)}w=x.gbJ()
v=x.gaG()-1
h=g===8
u=0
for(;;){d=j.b
d===$&&C.a()
a0=d.d
if(!(a0<d.c&&v>=0))break
a1=d.a
d.d=a0+1
t=J.q(a1,a0)
s=(t&127)+1
r=0
if((t&128)!==0)if(h){d=j.b
q=J.q(d.a,d.d++)
for(p=0;p<s;++p){o=u+1
d=x.a
if(d!=null)d.iR(u,v,q)
if(o>=w){--v
if(v<0){u=r
break}u=0}else u=o}}else{d=j.b
if(f){n=d.aQ()
q=n>>>7&248
m=n>>>2&248
l=(n&31)<<3
k=(n&32768)!==0?0:255
for(p=0;p<s;++p){o=u+1
d=x.a
if(d!=null)d.h1(u,v,q,m,l,k)
if(o>=w){--v
if(v<0){u=r
break}u=0}else u=o}}else{l=J.q(d.a,d.d++)
d=j.b
m=J.q(d.a,d.d++)
d=j.b
q=J.q(d.a,d.d++)
if(e){d=j.b
k=J.q(d.a,d.d++)}else k=255
for(p=0;p<s;++p){o=u+1
d=x.a
if(d!=null)d.h1(u,v,q,m,l,k)
if(o>=w){--v
if(v<0){u=r
break}u=0}else u=o}}}else if(h)for(p=0;p<s;++p){d=j.b
q=J.q(d.a,d.d++)
o=u+1
d=x.a
if(d!=null)d.iR(u,v,q)
if(o>=w){--v
if(v<0){u=r
break}u=0}else u=o}else if(f)for(p=0;p<s;++p){n=j.b.aQ()
k=(n&32768)!==0?0:255
o=u+1
d=x.a
if(d!=null)d.h1(u,v,n>>>7&248,n>>>2&248,(n&31)<<3,k)
d=j.b
if(d.d>=d.c){u=o
break}if(o>=w){--v
if(v<0){u=r
break}u=0}else u=o}else for(p=0;p<s;++p){d=j.b
l=J.q(d.a,d.d++)
d=j.b
m=J.q(d.a,d.d++)
d=j.b
q=J.q(d.a,d.d++)
if(e){d=j.b
k=J.q(d.a,d.d++)}else k=255
o=u+1
d=x.a
if(d!=null)d.h1(u,v,q,m,l,k)
if(o>=w){--v
if(v<0){u=r
break}u=0}else u=o}if(u>=w){--v
if(v<0)break
u=0}}return x},
a_o(){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=this,h=null,g=i.b
g===$&&C.a()
x=i.a
g.d=x.ax
w=x.z
g=w===16
v=!0
if(!g)if(w!==32){u=x.c
if(u===B.es||u===B.et){u=x.f
u=u===16||u===32}else u=!1
v=u}u=x.x
t=x.y
s=v?4:3
x=x.c
r=C.dS(h,h,D.x,0,D.aq,t,h,0,s,h,D.x,u,x===B.es||x===B.et)
x=i.a
u=x.c
if(u===B.es||u===B.et){x=x.as
x.toString
u=r.a
u=u==null?h:u.gc0()
u.toString
i.a_k(x,u)}if(w===8)for(q=r.gaG()-1;q>=0;--q){p=0
for(;;){g=r.a
g=g==null?h:g.a
if(!(p<(g==null?0:g)))break
g=i.b
o=J.q(g.a,g.d++)
g=r.a
if(g!=null)g.iR(p,q,o);++p}}else if(g)for(q=r.gaG()-1;q>=0;--q){p=0
for(;;){g=r.a
g=g==null?h:g.a
if(!(p<(g==null?0:g)))break
n=i.b.aQ()
m=(n&32768)!==0?0:255
g=r.a
if(g!=null)g.h1(p,q,n>>>7&248,n>>>2&248,(n&31)<<3,m);++p}}else for(q=r.gaG()-1;q>=0;--q){p=0
for(;;){g=r.a
g=g==null?h:g.a
if(!(p<(g==null?0:g)))break
g=i.b
l=J.q(g.a,g.d++)
g=i.b
k=J.q(g.a,g.d++)
g=i.b
j=J.q(g.a,g.d++)
if(v){g=i.b
m=J.q(g.a,g.d++)}else m=255
g=r.a
if(g!=null)g.h1(p,q,j,k,l,m);++p}}return r}}
A.aD2.prototype={
eL(d){var x,w,v,u,t=this
if(d===0)return 0
if(t.c===0){t.c=8
t.b=t.a.bp()}for(x=t.a,w=0;v=t.c,d>v;){w=D.c.cv(w,v)+(t.b&B.ip[v])
d-=v
t.c=8
t.b=J.q(x.a,x.d++)}if(d>0){if(v===0){t.c=8
t.b=x.bp()}x=D.c.cv(w,d)
v=t.b
u=t.c-d
w=x+(D.c.k0(v,u)&B.ip[d])
t.c=u}return w}}
A.a2g.prototype={
k(d){var x=this,w=x.a,v=$.b4B().h(0,w)
if(v!=null)return v.a+": "+x.b.k(0)+" "+x.c
return"<"+w+">: "+x.b.k(0)+" "+x.c},
kv(){var x,w,v,u=this,t=u.e
if(t!=null)return t
t=u.f
t.d=u.d
x=u.c
w=u.b
v=t.hd(x*(w!==D.z?D.f_[w.a]:0))
switch(w.a){case 1:return u.e=new C.ok(new Uint8Array(C.bB(v.hd(x).dR())))
case 2:return u.e=new C.vw(x===0?"":v.lm(x-1))
case 7:return u.e=new C.ok(new Uint8Array(C.bB(v.hd(x).dR())))
case 3:return u.e=C.b75(v,x)
case 4:return u.e=C.b70(v,x)
case 5:return u.e=C.b71(v,x)
case 11:return u.e=C.b76(v,x)
case 12:return u.e=C.b7_(v,x)
case 6:return u.e=new C.qO(new Int8Array(C.bB(J.b_r(D.o.ga1(v.dR()),0,x))))
case 8:return u.e=C.b74(v,x)
case 9:return u.e=C.b72(v,x)
case 10:return u.e=C.b73(v,x)
case 0:return null}}}
A.aD4.prototype={
aLZ(d,e,f,g){var x,w,v,u=this
u.r=e
u.x=u.w=0
x=D.c.bc(u.a+7,8)
for(w=0,v=0;v<g;++v){u.Nu(d,w,f)
w+=x}},
Nu(d,e,f){var x,w,v,u,t,s,r,q,p=this
p.d=0
for(x=p.a,w=!0;f<x;){while(w){v=p.ql(10)
u=B.wN[v]
t=D.c.L(u,1)&15
if(t===12){u=B.l2[(v<<2&12|p.kc(2))>>>0]
s=D.c.L(u,1)
f+=D.c.L(u,4)&4095
p.hB(4-(s&7))}else if(t===0)throw C.f(C.aS("TIFFFaxDecoder0"))
else if(t===15)throw C.f(C.aS("TIFFFaxDecoder1"))
else{f+=D.c.L(u,5)&2047
p.hB(10-t)
if((u&1)===0){p.f[p.d++]=f
w=!1}}}if(f===x){if(p.z===2)if(p.w!==0){x=p.x
x.toString
p.x=x+1
p.w=0}break}while(!w){u=B.wk[p.kc(4)]
r=u>>>5&2047
q=!0
if(r===100){u=B.ww[p.ql(9)]
t=D.c.L(u,1)&15
r=D.c.L(u,5)&2047
if(t===12){p.hB(5)
u=B.l2[p.kc(4)]
s=D.c.L(u,1)
r=D.c.L(u,4)&4095
p.kT(d,e,f,r)
f+=r
p.hB(4-(s&7))}else if(t===15)throw C.f(C.aS("TIFFFaxDecoder2"))
else{p.kT(d,e,f,r)
f+=r
p.hB(9-t)
if((u&1)===0){p.f[p.d++]=f
w=q}}}else{if(r===200){u=B.wj[p.kc(2)]
r=u>>>5&2047
p.kT(d,e,f,r)
f+=r
p.hB(2-(u>>>1&15))
p.f[p.d++]=f}else{p.kT(d,e,f,r)
f+=r
p.hB(4-(u>>>1&15))
p.f[p.d++]=f}w=q}}if(f===x){if(p.z===2)if(p.w!==0){x=p.x
x.toString
p.x=x+1
p.w=0}break}}p.f[p.d++]=f},
aM_(d,a0,a1,a2,a3){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this
e.r=a0
e.z=3
e.x=e.w=0
x=e.a
w=D.c.bc(x+7,8)
v=C.aT(2,null,!1,y.I)
e.at=a3&1
e.as=a3>>>2&1
if(e.a3t()!==1)throw C.f(C.aS("TIFFFaxDecoder3"))
e.Nu(d,0,a1)
for(u=w,t=1;t<a2;++t){if(e.a3t()===0){s=e.e
e.e=e.f
e.f=s
e.y=0
r=a1
q=-1
p=!0
o=0
for(;;){r.toString
if(!(r<x))break
e.a0G(q,p,v)
n=v[0]
m=v[1]
l=B.wK[e.kc(7)]&255
k=l>>>3&15
j=l&7
if(k===0){if(!p){m.toString
e.kT(d,u,r,m-r)}e.hB(7-j)
r=m
q=r}else if(k===1){e.hB(7-j)
i=o+1
h=i+1
if(p){r+=e.EU()
e.f[o]=r
g=e.ET()
e.kT(d,u,r,g)
r+=g
e.f[i]=r}else{g=e.ET()
e.kT(d,u,r,g)
r+=g
e.f[o]=r
r+=e.EU()
e.f[i]=r}o=h
q=r}else{if(k<=8){n.toString
f=n+(k-5)
i=o+1
e.f[o]=f
p=!p
if(p)e.kT(d,u,r,f-r)
e.hB(7-j)}else throw C.f(C.aS("TIFFFaxDecoder4"))
r=f
o=i
q=r}}e.f[o]=r
e.d=o+1}else e.Nu(d,u,a1)
u+=w}},
aM2(a3,a4,a5,a6,a7){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2=this
a2.r=a4
a2.z=4
a2.x=a2.w=0
x=a2.a
w=D.c.bc(x+7,8)
v=C.aT(2,null,!1,y.I)
u=a2.f
a2.d=0
a2.d=1
u[0]=x
a2.d=2
u[1]=x
for(t=0,s=0;s<a6;++s){r=a2.e
a2.e=a2.f
a2.f=r
a2.y=0
q=a5
p=-1
o=!0
n=0
for(;;){q.toString
if(!(q<x))break
a2.a0G(p,o,v)
m=v[0]
l=v[1]
k=B.wK[a2.kc(7)]&255
j=k>>>3&15
i=k&7
if(j===0){if(!o){l.toString
a2.kT(a3,t,q,l-q)}a2.hB(7-i)
q=l
p=q}else if(j===1){a2.hB(7-i)
h=n+1
g=h+1
if(o){q+=a2.EU()
r[n]=q
f=a2.ET()
a2.kT(a3,t,q,f)
q+=f
r[h]=q}else{f=a2.ET()
a2.kT(a3,t,q,f)
q+=f
r[n]=q
q+=a2.EU()
r[h]=q}n=g
p=q}else if(j<=8){m.toString
e=m+(j-5)
h=n+1
r[n]=e
o=!o
if(o)a2.kT(a3,t,q,e-q)
a2.hB(7-i)
q=e
n=h
p=q}else if(j===11){if(a2.kc(3)!==7)throw C.f(C.aS("TIFFFaxDecoder5"))
for(d=0,a0=!1;!a0;o=a1){while(a2.kc(1)!==1)++d
if(d>5){d-=6
if(!o&&d>0){h=n+1
r[n]=q
n=h}q+=d
if(d>0)o=!0
a1=a2.kc(1)===0
if(a1){if(!o){h=n+1
r[n]=q
n=h}}else if(o){h=n+1
r[n]=q
n=h}o=a1
a0=!0}a1=d===5
if(a1){if(!o){h=n+1
r[n]=q
n=h}q+=d}else{q+=d
h=n+1
r[n]=q
a2.kT(a3,t,q,1);++q
n=h}}}else throw C.f(C.aS("TIFFFaxDecoder5 "+j))}r[n]=q
a2.d=n+1
t+=w}},
EU(){var x,w,v,u,t,s,r=this
for(x=0,w=!0;w;){v=r.ql(10)
u=B.wN[v]
t=D.c.L(u,1)&15
if(t===12){u=B.l2[(v<<2&12|r.kc(2))>>>0]
s=D.c.L(u,1)
x+=D.c.L(u,4)&4095
r.hB(4-(s&7))}else if(t===0)throw C.f(C.aS("TIFFFaxDecoder0"))
else if(t===15)throw C.f(C.aS("TIFFFaxDecoder1"))
else{x+=D.c.L(u,5)&2047
r.hB(10-t)
if((u&1)===0)w=!1}}return x},
ET(){var x,w,v,u,t,s,r=this
for(x=0,w=!1;!w;){v=B.wk[r.kc(4)]
u=v>>>5&2047
if(u===100){v=B.ww[r.ql(9)]
t=D.c.L(v,1)&15
s=D.c.L(v,5)
if(t===12){r.hB(5)
v=B.l2[r.kc(4)]
s=D.c.L(v,1)
x+=D.c.L(v,4)&4095
r.hB(4-(s&7))}else if(t===15)throw C.f(C.aS("TIFFFaxDecoder2"))
else{x+=s&2047
r.hB(9-t)
if((v&1)===0)w=!0}}else{if(u===200){v=B.wj[r.kc(2)]
x+=v>>>5&2047
r.hB(2-(v>>>1&15))}else{x+=u
r.hB(4-(v>>>1&15))}w=!0}}return x},
a3t(){var x,w,v=this,u="TIFFFaxDecoder8",t=v.as
if(t===0){if(v.ql(12)!==1)throw C.f(C.aS("TIFFFaxDecoder6"))}else if(t===1){t=v.w
t.toString
x=8-t
if(v.ql(x)!==0)throw C.f(C.aS(u))
if(x<4)if(v.ql(8)!==0)throw C.f(C.aS(u))
while(w=v.ql(8),w!==1)if(w!==0)throw C.f(C.aS(u))}if(v.at===0)return 1
else return v.kc(1)},
a0G(d,e,f){var x,w=this,v=w.e,u=w.d,t=w.y,s=t>0?t-1:0
s=e?(s&4294967294)>>>0:(s|1)>>>0
for(x=s;x<u;x+=2){t=v[x]
t.toString
d.toString
if(t>d){w.y=x
f[0]=t
break}}t=x+1
if(t<u)f[1]=v[t]},
kT(d,e,f,g){var x,w,v,u,t,s=8*e+f,r=s+g,q=D.c.L(s,3),p=s&7
if(p>0){x=D.c.cv(1,7-p)
w=J.q(d.a,d.d+q)
for(;;){if(!(x>0&&s<r))break
w=(w|x)>>>0
x=x>>>1;++s}d.m(0,q,w)}q=D.c.L(s,3)
for(v=r-7;s<v;q=u){u=q+1
J.bD(d.a,d.d+q,255)
s+=8}while(s<r){q=D.c.L(s,3)
v=J.q(d.a,d.d+q)
t=D.c.cv(1,7-(s&7))
J.bD(d.a,d.d+q,(v|t)>>>0);++s}},
ql(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=this,j=k.r
j===$&&C.a()
x=j.d
w=j.c-x-1
v=k.x
u=k.c
t=0
s=0
if(u===1){v.toString
r=J.q(j.a,x+v)
if(!(v===w)){j=v+1
x=k.r
u=x.a
x=x.d
if(j===w)t=J.q(u,x+j)
else{t=J.q(u,x+j)
j=k.r
s=J.q(j.a,j.d+(v+2))}}}else if(u===2){v.toString
r=B.h4[J.q(j.a,x+v)&255]
if(!(v===w)){j=v+1
x=k.r
u=x.a
x=x.d
if(j===w)t=B.h4[J.q(u,x+j)&255]
else{t=B.h4[J.q(u,x+j)&255]
j=k.r
s=B.h4[J.q(j.a,j.d+(v+2))&255]}}}else throw C.f(C.aS("TIFFFaxDecoder7"))
j=k.w
j.toString
q=8-j
p=d-q
if(p>8){o=p-8
n=8}else{n=p
o=0}j=k.x
j.toString
j=k.x=j+1
m=D.c.cv(r&B.ip[q],p)
l=D.c.dl(t&B.pi[n],8-n)
if(o!==0){l=D.c.cv(l,o)|D.c.dl(s&B.pi[o],8-o)
k.x=j+1
k.w=o}else if(n===8){k.w=0
k.x=j+1}else k.w=n
return(m|l)>>>0},
kc(d){var x,w,v,u,t,s,r,q,p,o,n=this,m=n.r
m===$&&C.a()
x=m.d
w=m.c-x-1
v=n.x
u=n.c
t=0
if(u===1){v.toString
s=J.q(m.a,x+v)
if(!(v===w)){m=n.r
t=J.q(m.a,m.d+(v+1))}}else if(u===2){v.toString
s=B.h4[J.q(m.a,x+v)&255]
if(!(v===w)){m=n.r
t=B.h4[J.q(m.a,m.d+(v+1))&255]}}else throw C.f(C.aS("TIFFFaxDecoder7"))
m=n.w
m.toString
r=8-m
q=d-r
p=r-d
if(p>=0){o=D.c.dl(s&B.ip[r],p)
m+=d
n.w=m
if(m===8){n.w=0
m=n.x
m.toString
n.x=m+1}}else{o=(D.c.cv(s&B.ip[r],-p)|D.c.dl(t&B.pi[q],8-q))>>>0
m=n.x
m.toString
n.x=m+1
n.w=q}return o},
hB(d){var x,w=this,v=w.w
v.toString
x=v-d
if(x<0){v=w.x
v.toString
w.x=v-1
w.w=8+x}else w.w=x}}
A.a2h.prototype={
am7(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h=this,g=null,f=A.aY(d,g,0),e=d.aQ()
for(x=h.a,w=0;w<e;++w){v=d.aQ()
u=d.aQ()
t=D.wB[u]
s=D.f_[u]
r=d.Y()
if(r*s>4)q=d.Y()
else{q=d.d
d.d=q+4}p=new A.a2g(v,t,r,q,f)
x.m(0,v,p)
if(v===256){o=p.kv()
o=o==null?g:o.B(0)
h.b=o==null?0:o}else if(v===257){o=p.kv()
o=o==null?g:o.B(0)
h.c=o==null?0:o}else if(v===262){n=p.kv()
m=n==null?g:n.B(0)
if(m==null)m=17
if(m<17)h.d=B.a_m[m]
else h.d=B.r_}else if(v===259){o=p.kv()
o=o==null?g:o.B(0)
h.e=o==null?0:o}else if(v===258){o=p.kv()
o=o==null?g:o.B(0)
h.f=o==null?0:o}else if(v===277){o=p.kv()
o=o==null?g:o.B(0)
h.r=o==null?0:o}else if(v===317){o=p.kv()
o=o==null?g:o.B(0)
h.z=o==null?0:o}else if(v===339){o=p.kv()
n=o==null?g:o.B(0)
h.w=B.a_H[n==null?0:n]}else if(v===320){n=p.kv()
if(n!=null){o=J.bhe(D.o.ga1(n.n0()))
h.go=o
h.id=0
o=o.length/3|0
h.k1=o
h.k2=o*2}}}o=h.go
l=o!=null
if(l&&h.d===B.r0)h.r=1
if(h.b===0||h.c===0)return
if(l&&h.f===8){k=o.length
for(l=o.$flags|0,w=0;w<k;++w){j=o[w]
l&2&&C.h(o)
o[w]=j>>>8}}if(h.d===B.qZ)h.y=!0
if(x.aA(324)){h.ax=h.w9(322)
h.ay=h.w9(323)
h.ch=h.G8(324)
h.CW=h.G8(325)}else{h.ax=h.G7(322,h.b)
if(!x.aA(278))h.ay=h.G7(323,h.c)
else{i=h.w9(278)
if(i===-1)h.ay=h.c
else h.ay=i}h.ch=h.G8(273)
h.CW=h.G8(279)}o=h.b
l=h.ax
h.cx=D.c.dU(o+l-1,l)
l=h.c
o=h.ay
h.cy=D.c.dU(l+o-1,o)
h.dx=h.G7(266,1)
h.dy=h.w9(292)
h.fr=h.w9(293)
h.w9(338)
switch(h.d.a){case 0:case 1:x=h.f
if(x===1&&h.r===1)h.x=B.qY
else if(x===4&&h.r===1)h.x=B.ajF
else if(D.c.b5(x,8)===0){x=h.r
if(x===1)h.x=B.ajG
else if(x===2)h.x=B.ajH
else h.x=B.m4}break
case 2:if(D.c.b5(h.f,8)===0){x=h.r
if(x===3)h.x=B.IK
else if(x===4)h.x=B.ajJ
else h.x=B.m4}break
case 3:x=!1
if(h.r===1)if(h.go!=null){x=h.f
x=x===4||x===8||x===16}if(x)h.x=B.ajI
break
case 4:if(h.f===1&&h.r===1)h.x=B.qY
break
case 6:if(h.e===7&&h.f===8&&h.r===3)h.x=B.IK
else{if(x.aA(530)){n=x.h(0,530).kv()
h.Q=n.B(0)
x=h.as=n.eM(0,1)}else x=h.as=h.Q=2
o=h.Q
o===$&&C.a()
if(o*x===1)h.x=B.m4
else if(h.f===8&&h.r===3)h.x=B.ajK}break
default:if(D.c.b5(h.f,8)===0)h.x=B.m4
break}},
d3(a1){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=null,e=g.w,d=e===B.ja,a0=e===B.as
e=g.f
if(e===1)x=D.co
else if(e===2)x=D.c9
else{if(e===4)e=D.cp
else if(d&&e===16)e=D.dP
else if(d&&e===32)e=D.ee
else if(d&&e===64)e=D.eT
else if(a0&&e===8)e=D.eU
else if(a0&&e===16)e=D.eV
else if(a0&&e===32)e=D.eW
else if(e===16)e=D.bd
else e=e===32?D.ef:D.x
x=e}w=g.go!=null&&g.d===B.r0
v=w?3:g.r
e=g.b
u=C.dS(f,f,x,0,D.aq,g.c,f,0,v,f,x,e,w)
if(w){e=u.a
e=e==null?f:e.gc0()
e.toString
t=g.go
s=t.length
r=s/3|0
q=g.id
q===$&&C.a()
p=g.k1
p===$&&C.a()
o=g.k2
o===$&&C.a()
for(n=o,m=p,l=q,k=0;k<r;++k,++l,++m,++n){if(n>=s)break
e.jn(k,t[l],t[m],t[n])}}j=0
i=0
for(;;){e=g.cy
e===$&&C.a()
if(!(j<e))break
h=0
for(;;){e=g.cx
e===$&&C.a()
if(!(h<e))break
g.aq3(a1,u,h,j);++h;++i}++j}return u},
aq3(b0,b1,b2,b3){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8=this,a9=null
if(a8.x===B.qY){a8.apO(b0,b1,b2,b3)
return}u=a8.cx
u===$&&C.a()
t=b3*u+b2
b0.d=a8.ch[t]
u=a8.ax
s=b2*u
r=a8.ay
q=b3*r
x=a8.CW[t]
p=u*r*a8.r
u=a8.f
r=u===16
if(r)p*=2
else if(u===32)p*=4
w=null
if(u===8||r||u===32||u===64){u=a8.e
if(u===1)w=b0
else if(u===5){w=A.bv(new Uint8Array(p),!1,a9,0)
v=A.b7N()
try{v.a93(A.aY(b0,x,0),w.a)}catch(o){}if(a8.z===2)for(n=0;n<a8.ay;++n){m=a8.r
u=a8.ax
l=m*(n*u+1)
k=u*m
for(;m<k;++m){u=w
r=J.q(u.a,u.d+l)
j=w
i=a8.r
i=J.q(j.a,j.d+(l-i))
J.bD(u.a,u.d+l,r+i);++l}}}else if(u===32773){w=A.bv(new Uint8Array(p),!1,a9,0)
a8.a_n(b0,p,w.a)}else if(u===32946)w=A.bv(B.eI.u_(A.qT(b0.D2(0,0,x),1,a9,0),!1),!1,a9,0)
else if(u===8)w=A.bv(B.eI.u_(A.qT(b0.D2(0,0,x),1,a9,0),!1),!1,a9,0)
else if(u===6){a8.axY(new A.IB().d3(y.D.a(b0.D2(0,0,x))),b1,s,q,a8.ax,a8.ay)
return}else throw C.f(C.aS("Unsupported Compression Type: "+u))
for(h=q,g=0;g<a8.ay;++g,++h)for(f=s,e=0;e<a8.ax;++e,++f){u=w
if(u.d>=u.c)break
u=a8.r
if(u===1){u=a8.w
if(u===B.ja){u=a8.f
if(u===32){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
d=$.u1()[0]}else if(u===64)d=w.Kw()
else if(u===16){u=w.aQ()
r=$.dQ
d=(r!=null?r:C.em())[u]}else d=0
if(f<a8.b&&h<a8.c){u=b1.a
if(u!=null)u.iR(f,h,d)}}else{r=a8.f
if(r===8)if(u===B.as){u=w
u=J.q(u.a,u.d++)
r=$.iC()
r.$flags&2&&C.h(r)
r[0]=u
d=$.jq()[0]}else{u=w
d=J.q(u.a,u.d++)}else if(r===16)if(u===B.as){u=w.aQ()
r=$.k8()
r.$flags&2&&C.h(r)
r[0]=u
d=$.lb()[0]}else d=w.aQ()
else if(r===32)if(u===B.as){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
d=$.hM()[0]}else d=w.Y()
else d=0
if(a8.d===B.qZ){u=b1.a
a0=u==null?a9:u.gb6()
d=(a0==null?0:a0)-d}if(f<a8.b&&h<a8.c){u=b1.a
if(u!=null)u.iR(f,h,d)}}}else if(u===2){u=a8.f
if(u===8){if(a8.w===B.as){u=w
u=J.q(u.a,u.d++)
r=$.iC()
r.$flags&2&&C.h(r)
r[0]=u
a1=$.jq()[0]}else{u=w
a1=J.q(u.a,u.d++)}if(a8.w===B.as){u=w
u=J.q(u.a,u.d++)
r=$.iC()
r.$flags&2&&C.h(r)
r[0]=u
a2=$.jq()[0]}else{u=w
a2=J.q(u.a,u.d++)}}else if(u===16){if(a8.w===B.as){u=w.aQ()
r=$.k8()
r.$flags&2&&C.h(r)
r[0]=u
a1=$.lb()[0]}else a1=w.aQ()
if(a8.w===B.as){u=w.aQ()
r=$.k8()
r.$flags&2&&C.h(r)
r[0]=u
a2=$.lb()[0]}else a2=w.aQ()}else if(u===32){if(a8.w===B.as){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
a1=$.hM()[0]}else a1=w.Y()
if(a8.w===B.as){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
a2=$.hM()[0]}else a2=w.Y()}else{a1=0
a2=0}if(f<a8.b&&h<a8.c){u=b1.a
if(u!=null)u.cE(f,h,a1,a2,0)}}else if(u===3){u=a8.w
if(u===B.ja){u=a8.f
if(u===32){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
u=$.u1()
a3=u[0]
r[0]=w.Y()
a4=u[0]
r[0]=w.Y()
a5=u[0]}else{a4=0
a5=0
if(u===64)a3=w.Kw()
else if(u===16){u=w.aQ()
r=$.dQ
a3=(r!=null?r:C.em())[u]
u=w.aQ()
r=$.dQ
a4=(r!=null?r:C.em())[u]
u=w.aQ()
r=$.dQ
a5=(r!=null?r:C.em())[u]}else a3=0}if(f<a8.b&&h<a8.c){u=b1.a
if(u!=null)u.cE(f,h,a3,a4,a5)}}else{r=a8.f
if(r===8){if(u===B.as){u=w
u=J.q(u.a,u.d++)
r=$.iC()
r.$flags&2&&C.h(r)
r[0]=u
a3=$.jq()[0]}else{u=w
a3=J.q(u.a,u.d++)}if(a8.w===B.as){u=w
u=J.q(u.a,u.d++)
r=$.iC()
r.$flags&2&&C.h(r)
r[0]=u
a4=$.jq()[0]}else{u=w
a4=J.q(u.a,u.d++)}if(a8.w===B.as){u=w
u=J.q(u.a,u.d++)
r=$.iC()
r.$flags&2&&C.h(r)
r[0]=u
a5=$.jq()[0]}else{u=w
a5=J.q(u.a,u.d++)}}else if(r===16){if(u===B.as){u=w.aQ()
r=$.k8()
r.$flags&2&&C.h(r)
r[0]=u
a3=$.lb()[0]}else a3=w.aQ()
if(a8.w===B.as){u=w.aQ()
r=$.k8()
r.$flags&2&&C.h(r)
r[0]=u
a4=$.lb()[0]}else a4=w.aQ()
if(a8.w===B.as){u=w.aQ()
r=$.k8()
r.$flags&2&&C.h(r)
r[0]=u
a5=$.lb()[0]}else a5=w.aQ()}else if(r===32){if(u===B.as){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
a3=$.hM()[0]}else a3=w.Y()
if(a8.w===B.as){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
a4=$.hM()[0]}else a4=w.Y()
if(a8.w===B.as){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
a5=$.hM()[0]}else a5=w.Y()}else{a3=0
a4=0
a5=0}if(f<a8.b&&h<a8.c){u=b1.a
if(u!=null)u.cE(f,h,a3,a4,a5)}}}else if(u>=4){u=a8.w
if(u===B.ja){u=a8.f
if(u===32){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
u=$.u1()
a3=u[0]
r[0]=w.Y()
a4=u[0]
r[0]=w.Y()
a5=u[0]
r[0]=w.Y()
a6=u[0]}else{a4=0
a5=0
a6=0
if(u===64)a3=w.Kw()
else if(u===16){u=w.aQ()
r=$.dQ
a3=(r!=null?r:C.em())[u]
u=w.aQ()
r=$.dQ
a4=(r!=null?r:C.em())[u]
u=w.aQ()
r=$.dQ
a5=(r!=null?r:C.em())[u]
u=w.aQ()
r=$.dQ
a6=(r!=null?r:C.em())[u]}else a3=0}if(f<a8.b&&h<a8.c){u=b1.a
if(u!=null)u.h1(f,h,a3,a4,a5,a6)}}else{r=a8.f
if(r===8){if(u===B.as){u=w
u=J.q(u.a,u.d++)
r=$.iC()
r.$flags&2&&C.h(r)
r[0]=u
a3=$.jq()[0]}else{u=w
a3=J.q(u.a,u.d++)}if(a8.w===B.as){u=w
u=J.q(u.a,u.d++)
r=$.iC()
r.$flags&2&&C.h(r)
r[0]=u
a4=$.jq()[0]}else{u=w
a4=J.q(u.a,u.d++)}if(a8.w===B.as){u=w
u=J.q(u.a,u.d++)
r=$.iC()
r.$flags&2&&C.h(r)
r[0]=u
a5=$.jq()[0]}else{u=w
a5=J.q(u.a,u.d++)}if(a8.w===B.as){u=w
u=J.q(u.a,u.d++)
r=$.iC()
r.$flags&2&&C.h(r)
r[0]=u
a6=$.jq()[0]}else{u=w
a6=J.q(u.a,u.d++)}}else if(r===16){if(u===B.as){u=w.aQ()
r=$.k8()
r.$flags&2&&C.h(r)
r[0]=u
a3=$.lb()[0]}else a3=w.aQ()
if(a8.w===B.as){u=w.aQ()
r=$.k8()
r.$flags&2&&C.h(r)
r[0]=u
a4=$.lb()[0]}else a4=w.aQ()
if(a8.w===B.as){u=w.aQ()
r=$.k8()
r.$flags&2&&C.h(r)
r[0]=u
a5=$.lb()[0]}else a5=w.aQ()
if(a8.w===B.as){u=w.aQ()
r=$.k8()
r.$flags&2&&C.h(r)
r[0]=u
a6=$.lb()[0]}else a6=w.aQ()}else if(r===32){if(u===B.as){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
a3=$.hM()[0]}else a3=w.Y()
if(a8.w===B.as){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
a4=$.hM()[0]}else a4=w.Y()
if(a8.w===B.as){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
a5=$.hM()[0]}else a5=w.Y()
if(a8.w===B.as){u=w.Y()
r=$.e8()
r.$flags&2&&C.h(r)
r[0]=u
a6=$.hM()[0]}else a6=w.Y()}else{a3=0
a4=0
a5=0
a6=0}if(a8.d===B.IL){a7=A.bcA(a3,a4,a5,a6)
a3=a7[0]
a4=a7[1]
a5=a7[2]
u=b1.a
a6=u==null?a9:u.gb6()
if(a6==null)a6=0}if(f<a8.b&&h<a8.c){u=b1.a
if(u!=null)u.h1(f,h,a3,a4,a5,a6)}}}}}else throw C.f(C.aS("Unsupported bitsPerSample: "+u))},
axY(d,e,f,g,h,i){var x,w,v,u
for(x=0;x<i;++x)for(w=x+g,v=0;v<h;++v){u=d.a
u=u==null?null:u.dj(v,x,null)
if(u==null)u=new C.dU()
e.pU(v+f,w,u)}},
apO(a3,a4,a5,a6){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0=this,a1=null,a2=a0.cx
a2===$&&C.a()
w=a6*a2+a5
a3.d=a0.ch[w]
a2=a0.ax
v=a5*a2
u=a0.ay
t=a6*u
s=a0.CW[w]
x=null
r=a0.e
if(r===32773){q=D.c.b5(a2,8)===0?D.c.bc(a2,8)*u:(D.c.bc(a2,8)+1)*u
x=A.bv(new Uint8Array(a2*u),!1,a1,0)
a0.a_n(a3,q,x.a)}else if(r===5){x=A.bv(new Uint8Array(a2*u),!1,a1,0)
A.b7N().a93(A.aY(a3,s,0),x.a)
if(a0.z===2)for(p=0;p<a0.c;++p){o=a0.r
n=o*(p*a0.b+1)
for(;o<a0.b*a0.r;++o){a2=x
u=J.q(a2.a,a2.d+n)
r=x
m=a0.r
m=J.q(r.a,r.d+(n-m))
J.bD(a2.a,a2.d+n,u+m);++n}}}else if(r===2){x=A.bv(new Uint8Array(a2*u),!1,a1,0)
try{A.b1V(a0.dx,a0.ax,a0.ay).aLZ(x,a3,0,a0.ay)}catch(l){}}else if(r===3){x=A.bv(new Uint8Array(a2*u),!1,a1,0)
try{A.b1V(a0.dx,a0.ax,a0.ay).aM_(x,a3,0,a0.ay,a0.dy)}catch(l){}}else if(r===4){x=A.bv(new Uint8Array(a2*u),!1,a1,0)
try{A.b1V(a0.dx,a0.ax,a0.ay).aM2(x,a3,0,a0.ay,a0.fr)}catch(l){}}else if(r===8)x=A.bv(B.eI.u_(A.qT(a3.D2(0,0,s),1,a1,0),!1),!1,a1,0)
else if(r===32946)x=A.bv(B.eI.u_(A.qT(a3.D2(0,0,s),1,a1,0),!1),!1,a1,0)
else if(r===1)x=a3
else throw C.f(C.aS("Unsupported Compression Type: "+r))
k=new A.aD2(x)
j=a4.gb6()
a2=a0.y
i=a2?j:0
h=a2?0:j
for(g=t,f=0;f<a0.ay;++f,++g){for(e=v,d=0;d<a0.ax;++d,++e){a2=a4.a
u=a2==null
r=u?a1:a2.b
if(g<(r==null?0:r)){a2=u?a1:a2.a
a2=e>=(a2==null?0:a2)}else a2=!0
if(a2)break
a2=k.eL(1)
u=a4.a
if(a2===0){if(u!=null)u.cE(e,g,i,0,0)}else if(u!=null)u.cE(e,g,h,0,0)}k.c=0}},
a_n(d,e,f){var x,w,v,u,t,s,r,q,p,o
for(x=J.d1(f),w=0,v=0;v<e;){u=w+1
t=J.q(d.a,d.d+w)
s=$.iC()
s.$flags&2&&C.h(s)
s[0]=t
r=$.jq()[0]
if(r>=0&&r<=127)for(t=r+1,w=u,q=0;q<t;++q,v=p,w=u){p=v+1
u=w+1
x.m(f,v,J.q(d.a,d.d+w))}else{t=r<=-1&&r>=-127
w=u+1
if(t){o=J.q(d.a,d.d+u)
for(t=-r+1,q=0;q<t;++q,v=p){p=v+1
x.m(f,v,o)}}}}},
G7(d,e){var x=this.a
if(!x.aA(d))return e
x=x.h(0,d).kv()
x=x==null?null:x.B(0)
return x==null?0:x},
w9(d){return this.G7(d,0)},
G8(d){var x,w=this.a
if(!w.aA(d))return null
x=w.h(0,d)
w=x.kv()
w.toString
return C.vT(x.c,w.gpH(w),!0,y.p)}}
A.xD.prototype={
I(){return"TiffFormat."+this.b}}
A.fw.prototype={
I(){return"TiffPhotometricType."+this.b}}
A.kR.prototype={
I(){return"TiffImageType."+this.b}}
A.aD5.prototype={}
A.apN.prototype={
a93(d,e){var x,w,v,u,t,s,r=this
r.r=e
x=J.bZ(e)
r.w=0
w=y.D.a(d.a)
r.e=w
r.f=w.length
r.b=d.d
if(w[0]===0&&w[1]===1)throw C.f(C.aS("Invalid LZW Data"))
r.a23()
r.d=r.c=0
v=r.Ob()
w=r.x
u=0
for(;;){if(!(v!==257&&r.w<x))break
if(v===256){r.a23()
v=r.Ob()
r.as=0
if(v===257)break
J.bD(r.r,r.w++,v)
u=v}else{t=r.Q
t.toString
if(v<t){r.a0W(v)
t=r.as
t===$&&C.a()
s=t-1
for(;s>=0;--s)J.bD(r.r,r.w++,w[s])
r.Yt(u,w[r.as-1])}else{r.a0W(u)
t=r.as
t===$&&C.a()
s=t-1
for(;s>=0;--s)J.bD(r.r,r.w++,w[s])
J.bD(r.r,r.w++,w[r.as-1])
r.Yt(u,w[r.as-1])}u=v}v=r.Ob()}},
Yt(d,e){var x,w=this,v=w.y
v===$&&C.a()
x=w.Q
x.toString
v.$flags&2&&C.h(v)
v[x]=e
v=w.z
v===$&&C.a()
v.$flags&2&&C.h(v)
v[x]=d
x=w.Q=x+1
if(x===511)w.a=10
else if(x===1023)w.a=11
else if(x===2047)w.a=12},
a0W(d){var x,w,v,u,t,s,r=this
r.as=0
x=r.x
r.as=1
w=r.y
w===$&&C.a()
v=w[d]
x.$flags&2&&C.h(x)
x[0]=v
v=r.z
v===$&&C.a()
u=v[d]
for(t=1;u!==4098;t=s){s=t+1
r.as=s
x[t]=w[u]
u=v[u]}},
Ob(){var x,w,v,u,t=this,s=t.b,r=t.f
r===$&&C.a()
if(s>=r)return 257
for(;x=t.d,w=t.a,x<w;s=u){if(s>=r)return 257
w=t.c
v=t.e
v===$&&C.a()
u=s+1
t.b=u
t.c=(w<<8>>>0)+v[s]>>>0
t.d=x+8}s=x-w
t.d=s
return D.c.dl(t.c,s)&B.XB[w-9]},
a23(){var x,w,v=this
v.y=new Uint8Array(4096)
x=new Uint32Array(4096)
v.z=x
D.aU.ic(x,0,4096,4098)
for(x=v.y,w=0;w<256;++w){x.$flags&2&&C.h(x)
x[w]=w}v.a=9
v.Q=258}}
A.aD3.prototype={
gb9(){return B.UO},
fv(d){var x,w,v=this.a
if(v==null)return null
v=v.f[d]
x=this.c
x===$&&C.a()
w=v.d3(x)
return w},
i7(d,e){var x=this,w=A.bv(d,!1,null,0)
x.c=w
w=x.a3v(w)
x.a=w
if(w==null)return null
return x.fv(0)},
a3v(d){var x,w,v,u,t,s,r,q,p,o=null,n=C.b([],y.cp),m=new A.aD5(n),l=d.aQ()
if(l!==18761&&l!==19789)return o
if(l===19789)d.e=!0
else d.e=!1
v=d.aQ()
m.d=v
if(v!==42)return o
u=d.Y()
t=A.aY(d,o,0)
t.d=u
x=t
for(v=y.p,s=y.aL;u!==0;){w=null
try{r=new A.a2h(C.r(v,s),B.r_,B.IJ,B.ajL)
r.am7(x)
w=r
q=w
if(!(q.b!==0&&q.c!==0))break}catch(p){break}n.push(w)
if(n.length===1){q=n[0]
m.a=q.b
m.b=q.c}u=x.Y()
if(u!==0)x.d=u}return n.length!==0?m:o}}
A.aE5.prototype={
Bd(){var x,w=this.a,v=w.ma()
if((v&1)!==0)return!1
if((v>>>1&7)>3)return!1
if((v>>>4&1)===0)return!1
this.f.d=v>>>5
if(w.ma()!==2752925)return!1
x=this.b
x.a=w.aQ()
x.b=w.aQ()
return!0},
p8(){var x,w,v,u=this,t=null
if(!u.asJ())return t
x=u.b
w=x.a
u.d=C.dS(t,t,D.x,0,D.aq,x.b,t,0,4,t,D.x,w,!1)
u.axo()
if(!u.aBo())return t
x=x.w
if(x.length!==0){v=A.bv(new C.eh(x),!1,t,0)
x=u.d
x.toString
x.e=A.b6n(v)}return u.d},
asJ(){var x,w,v,u,t=this
if(!t.Bd())return!1
t.fr=A.bq6()
for(x=t.dy,w=0;w<4;++w){v=new Int32Array(2)
u=new Int32Array(2)
x[w]=new A.a2I(v,u,new Int32Array(2))}x=t.b
v=t.r.b=x.b
t.y=t.Q=0
x=x.a
t.z=x
t.as=v
t.at=x+15>>>4
t.ax=v+15>>>4
t.k1=0
v=t.a
x=t.f
u=x.d
u===$&&C.a()
u=A.ba2(v.ft(u))
t.c=u
v.d+=x.d
u.d7(1)
t.c.d7(1)
t.aBv(t.x,t.fr)
t.aBn()
if(!t.aBr(v))return!1
t.aBt()
t.c.d7(1)
t.aBs()
return!0},
aBv(d,e){var x,w,v,u=this,t=u.c
t===$&&C.a()
t=t.d7(1)!==0
d.a=t
if(t){d.b=u.c.d7(1)!==0
if(u.c.d7(1)!==0){d.c=u.c.d7(1)!==0
for(t=d.d,x=0;x<4;++x){if(u.c.d7(1)!==0){w=u.c
v=w.d7(7)
w=w.d7(1)===1?-v:v}else w=0
t.$flags&2&&C.h(t)
t[x]=w}for(t=d.e,x=0;x<4;++x){if(u.c.d7(1)!==0){w=u.c
v=w.d7(6)
w=w.d7(1)===1?-v:v}else w=0
t.$flags&2&&C.h(t)
t[x]=w}}if(d.b)for(x=0;x<3;++x){t=e.a
w=u.c.d7(1)!==0?u.c.d7(8):255
t.$flags&2&&C.h(t)
t[x]=w}}else d.b=!1
return!0},
aBn(){var x,w,v,u=this,t=u.w,s=u.c
s===$&&C.a()
t.a=s.d7(1)!==0
t.b=u.c.d7(6)
t.c=u.c.d7(3)
s=u.c.d7(1)!==0
t.d=s
if(s)if(u.c.d7(1)!==0){for(s=t.e,x=0;x<4;++x)if(u.c.d7(1)!==0){w=u.c
v=w.d7(6)
w=w.d7(1)===1?-v:v
s.$flags&2&&C.h(s)
s[x]=w}for(s=t.f,x=0;x<4;++x)if(u.c.d7(1)!==0){w=u.c
v=w.d7(6)
w=w.d7(1)===1?-v:v
s.$flags&2&&C.h(s)
s[x]=w}}if(t.b===0)s=0
else s=t.a?1:2
u.b_=s
return!0},
aBr(d){var x,w,v,u,t,s,r,q=d.c-d.d,p=this.c
p===$&&C.a()
p=D.c.c4(1,p.d7(2))
this.cy=p
x=p-1
w=x*3
if(q<w)return!1
for(p=this.db,v=0,u=0;u<x;++u,w=s){t=d.E8(3,v)
s=w+((J.q(t.a,t.d)|J.q(t.a,t.d+1)<<8|J.q(t.a,t.d+2)<<16)>>>0)
if(s>q)s=q
r=new A.Nk(d.rS(s-w,w))
r.b=254
r.c=0
r.d=-8
p[u]=r
v+=3}p[x]=A.ba2(d.rS(q-w,d.d-d.b+w))
return w<q},
aBt(){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=this,h=i.c
h===$&&C.a()
x=h.d7(7)
w=i.c.d7(1)!==0?i.c.yq(4):0
v=i.c.d7(1)!==0?i.c.yq(4):0
u=i.c.d7(1)!==0?i.c.yq(4):0
t=i.c.d7(1)!==0?i.c.yq(4):0
s=i.c.d7(1)!==0?i.c.yq(4):0
r=i.x
for(h=i.dy,q=r.a,p=!r.c,o=r.d,n=0;n<4;++n){if(q){m=o[n]
if(p)m+=x}else{if(n>0){h[n]=h[0]
continue}m=x}l=h[n]
k=l.a
j=m+w
if(j<0)j=0
else if(j>127)j=127
j=B.p6[j]
k.$flags&2&&C.h(k)
k[0]=j
if(m<0)j=0
else j=m>127?127:m
k[1]=B.p7[j]
j=l.b
k=m+v
if(k<0)k=0
else if(k>127)k=127
k=B.p6[k]
j.$flags&2&&C.h(j)
j[0]=k*2
k=m+u
if(k<0)k=0
else if(k>127)k=127
j[1]=B.p7[k]*101581>>>16
if(j[1]<8)j[1]=8
k=l.c
j=m+t
if(j<0)j=0
else if(j>117)j=117
j=B.p6[j]
k.$flags&2&&C.h(k)
k[0]=j
j=m+s
if(j<0)j=0
else if(j>127)j=127
k[1]=B.p7[j]}},
aBs(){var x,w,v,u,t,s,r=this,q=r.fr
for(x=0;x<4;++x)for(w=0;w<8;++w)for(v=0;v<3;++v)for(u=0;u<11;++u){t=r.c
t===$&&C.a()
s=t.eg(B.a2N[x][w][v][u])!==0?r.c.d7(8):B.Xx[x][w][v][u]
t=q.b[x][w].a[v]
t.$flags&2&&C.h(t)
t[u]=s}t=r.c
t===$&&C.a()
t=t.d7(1)!==0
r.fx=t
if(t)r.fy=r.c.d7(8)},
aCm(){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=l.b_
k.toString
if(k>0){x=l.w
for(k=x.e,w=x.f,v=l.x,u=v.e,t=0;t<4;++t){if(v.a){s=u[t]
if(!v.c){r=x.b
r.toString
s+=r}}else s=x.b
for(q=0;q<=1;++q){r=l.u
r===$&&C.a()
p=r[t][q]
r=x.d
r===$&&C.a()
if(r){s.toString
o=s+k[0]
if(q!==0)o+=w[0]}else o=s
o.toString
if(o<0)o=0
else if(o>63)o=63
if(o>0){r=x.c
r===$&&C.a()
if(r>0){n=r>4?D.c.L(o,2):D.c.L(o,1)
m=9-r
if(n>m)n=m}else n=o
if(n<1)n=1
p.b=n
p.a=2*o+n
if(o>=40)r=2
else r=o>=15?1:0
p.d=r}else p.a=0
p.c=q!==0}}}},
axo(){var x,w,v,u,t,s,r,q,p,o,n,m=this,l=null,k=m.b,j=k.at
if(j!=null)m.T=j
x=J.fJ(4,y.K)
for(j=y.cr,w=0;w<4;++w)x[w]=C.b([new A.xI(),new A.xI()],j)
m.u=x
j=m.at
j.toString
x=J.fJ(j,y.bt)
for(v=0;v<j;++v){u=new Uint8Array(16)
t=new Uint8Array(8)
x[v]=new A.a2J(u,t,new Uint8Array(8))}m.k2=x
m.ok=new Uint8Array(832)
j=m.at
j.toString
m.go=new Uint8Array(4*j)
u=m.p4=16*j
j=8*j
m.R8=j
t=m.b_
t.toString
s=B.p1[t]
r=s*u
q=(s/2|0)*j
m.p1=A.bv(new Uint8Array(16*u+r),!1,l,r)
j=m.R8
j.toString
m.p2=A.bv(new Uint8Array(8*j+q),!1,l,q)
j=m.R8
j.toString
m.p3=A.bv(new Uint8Array(8*j+q),!1,l,q)
j=k.a
m.RG=A.bv(new Uint8Array(j),!1,l,0)
p=k.a+1>>>1
m.rx=A.bv(new Uint8Array(p),!1,l,0)
m.ry=A.bv(new Uint8Array(p),!1,l,0)
k=m.b_
k.toString
o=B.p1[k]
if(k===2)m.ch=m.ay=0
else{k=m.y
k===$&&C.a()
k=D.c.bc(k-o,16)
m.ay=k
j=m.Q
j.toString
j=D.c.bc(j-o,16)
m.ch=j
if(k<0)m.ay=0
if(j<0)m.ch=0}k=m.as
k.toString
k=D.c.bc(k+15+o,16)
m.cx=k
j=m.z
j===$&&C.a()
j=D.c.bc(j+15+o,16)
m.CW=j
u=m.at
u.toString
if(j>u)m.CW=u
j=m.ax
j.toString
if(k>j)m.cx=j
n=u+1
x=J.fJ(n,y.bQ)
for(v=0;v<n;++v)x[v]=new A.a2G()
m.k3=x
k=m.at
k.toString
x=J.fJ(k,y.bl)
for(v=0;v<k;++v){j=new Int16Array(384)
x[v]=new A.a2H(j,new Uint8Array(16))}m.aS=x
k=m.at
k.toString
m.k4=C.aT(k,l,!1,y.B)
m.aCm()
A.bpy()
m.e=new A.aE6()
return!0},
aBo(){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=this
j.y2=0
x=j.id
w=j.x
v=j.db
u=0
for(;;){t=j.cx
t.toString
if(!(u<t))break
t=j.cy
t===$&&C.a()
s=v[(u&t-1)>>>0]
for(;;){u=j.y1
t=j.at
t.toString
if(!(u<t))break
t=j.k3
t===$&&C.a()
r=t[0]
q=t[1+u]
t=j.aS
t===$&&C.a()
p=t[u]
if(w.b){u=j.c
u===$&&C.a()
u=u.eg(j.fr.a[0])
t=j.c
o=j.fr
j.k1=u===0?t.eg(o.a[1]):2+t.eg(o.a[2])}u=j.fx
u===$&&C.a()
if(u){u=j.c
u===$&&C.a()
t=j.fy
t===$&&C.a()
n=u.eg(t)!==0}else n=!1
j.aBq()
if(!n)n=j.aBu(q,s)
else{r.a=q.a=0
u=p.b
u===$&&C.a()
if(!u)r.b=q.b=0
p.f=p.e=0}u=j.b_
u.toString
if(u>0){u=j.k4
u===$&&C.a()
t=j.y1
o=j.u
o===$&&C.a()
m=j.k1
m===$&&C.a()
m=o[m]
o=p.b
o===$&&C.a()
l=m[o?1:0]
u[t]=l
l.c=l.c||!n}++j.y1}u=j.k3
u===$&&C.a()
u=u[0]
u.b=u.a=0
D.o.ic(x,0,4,0)
j.y1=0
j.aD7()
u=j.b_
u.toString
k=!1
if(u>0){u=j.y2
t=j.ch
t===$&&C.a()
if(u>=t){t=j.cx
t.toString
t=u<=t
k=t}}if(!j.arU(k))return!1
u=++j.y2}return!0},
aD7(){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1=this,a2=null,a3=a1.y2,a4=a1.ok
a4===$&&C.a()
x=A.bv(a4,!1,a2,40)
w=A.bv(a1.ok,!1,a2,584)
v=A.bv(a1.ok,!1,a2,600)
a4=a3>0
u=0
for(;;){t=a1.at
t.toString
if(!(u<t))break
t=a1.aS
t===$&&C.a()
s=t[u]
if(u>0){for(r=-1;r<16;++r){t=r*32
x.m2(t-4,4,x,t+12)}for(r=-1;r<8;++r){t=r*32
q=t-4
t+=4
w.m2(q,4,w,t)
v.m2(q,4,v,t)}}else{for(r=0;r<16;++r)J.bD(x.a,x.d+(r*32-1),129)
for(r=0;r<8;++r){t=r*32-1
J.bD(w.a,w.d+t,129)
J.bD(v.a,v.d+t,129)}if(a4){J.bD(v.a,v.d+-33,129)
J.bD(w.a,w.d+-33,129)
J.bD(x.a,x.d+-33,129)}}t=a1.k2
t===$&&C.a()
p=t[u]
o=s.a
n=s.e
if(a4){x.rb(-32,16,p.a)
w.rb(-32,8,p.b)
v.rb(-32,8,p.c)}else if(u===0){t=x.a
q=x.d+-33
J.ma(t,q,q+21,127)
q=w.a
t=w.d+-33
J.ma(q,t,t+9,127)
t=v.a
q=v.d+-33
J.ma(t,q,q+9,127)}t=s.b
t===$&&C.a()
if(t){m=A.aY(x,a2,-16)
l=m.D5()
if(a4){t=a1.at
t.toString
if(u>=t-1){t=p.a[15]
q=m.a
k=m.d
J.ma(q,k,k+4,t)}else m.rb(0,4,a1.k2[u+1].a)}j=l[0]
l.$flags&2&&C.h(l)
l[96]=j
l[64]=j
l[32]=j
for(t=s.c,i=0;i<16;++i,n=n<<2>>>0){h=A.aY(x,a2,B.x2[i])
B.a0Q[t[i]].$1(h)
n.toString
q=i*16
a1.a_G(n,new A.hs(o,q,384,q,!1),h)}}else{t=A.ba5(u,a3,s.c[0])
t.toString
B.a3A[t].$1(x)
if(n!==0)for(i=0;i<16;++i,n=n<<2>>>0){h=A.aY(x,a2,B.x2[i])
n.toString
t=i*16
a1.a_G(n,new A.hs(o,t,384,t,!1),h)}}t=s.f
t===$&&C.a()
q=A.ba5(u,a3,s.d)
q.toString
B.wy[q].$1(w)
B.wy[q].$1(v)
g=new A.hs(o,256,384,256,!1)
if((t&255)!==0){q=a1.e
if((t&170)!==0){q===$&&C.a()
q.oi(g,w)
q.oi(A.aY(g,a2,16),A.aY(w,a2,4))
k=A.aY(g,a2,32)
f=A.aY(w,a2,128)
q.oi(k,f)
q.oi(A.aY(k,a2,16),A.aY(f,a2,4))}else{q===$&&C.a()
q.adV(g,w)}}e=new A.hs(o,320,384,320,!1)
t=t>>>8
if((t&255)!==0){q=a1.e
if((t&170)!==0){q===$&&C.a()
q.oi(e,v)
q.oi(A.aY(e,a2,16),A.aY(v,a2,4))
t=A.aY(e,a2,32)
k=A.aY(v,a2,128)
q.oi(t,k)
q.oi(A.aY(t,a2,16),A.aY(k,a2,4))}else{q===$&&C.a()
q.adV(e,v)}}t=a1.ax
t.toString
if(a3<t-1){D.o.cl(p.a,0,16,x.dR(),480)
D.o.cl(p.b,0,8,w.dR(),224)
D.o.cl(p.c,0,8,v.dR(),224)}d=u*16
a0=u*8
for(r=0;r<16;++r){t=a1.p4
t.toString
q=a1.p1
q===$&&C.a()
q.m2(d+r*t,16,x,r*32)}for(r=0;r<8;++r){t=a1.R8
t.toString
q=a1.p2
q===$&&C.a()
k=r*32
q.m2(a0+r*t,8,w,k)
t=a1.R8
t.toString
q=a1.p3
q===$&&C.a()
q.m2(a0+r*t,8,v,k)}++u}},
a_G(d,e,f){var x,w,v,u,t,s
switch(d>>>30){case 3:x=this.e
x===$&&C.a()
x.D8(e,f,!1)
break
case 2:this.e===$&&C.a()
w=J.q(e.a,e.d)+4
v=D.c.hf(D.c.L(J.q(e.a,e.d+4)*35468,16),32)
u=D.c.hf(D.c.L(J.q(e.a,e.d+4)*85627,16),32)
t=D.c.hf(D.c.L(J.q(e.a,e.d+1)*35468,16),32)
s=D.c.hf(D.c.L(J.q(e.a,e.d+1)*85627,16),32)
A.aE8(f,0,w+u,s,t)
A.aE8(f,1,w+v,s,t)
A.aE8(f,2,w-v,s,t)
A.aE8(f,3,w-u,s,t)
break
case 1:x=this.e
x===$&&C.a()
x.D9(e,f)
break
default:break}},
aqH(d,e){var x,w,v,u,t,s,r,q,p,o,n,m=this,l=null,k=m.p4,j=m.k4
j===$&&C.a()
j=j[d]
j.toString
x=m.p1
x===$&&C.a()
w=A.aY(x,l,d*16)
v=j.b
u=j.a
if(u===0)return
if(m.b_===1){if(d>0){x=m.e
x===$&&C.a()
k.toString
x.X_(w,k,u+4)}if(j.c){x=m.e
x===$&&C.a()
k.toString
x.agp(w,k,u)}if(e>0){x=m.e
x===$&&C.a()
k.toString
x.X0(w,k,u+4)}if(j.c){j=m.e
j===$&&C.a()
k.toString
j.agq(w,k,u)}}else{t=m.R8
x=m.p2
x===$&&C.a()
s=d*8
r=A.aY(x,l,s)
x=m.p3
x===$&&C.a()
q=A.aY(x,l,s)
p=j.d
if(d>0){x=m.e
x===$&&C.a()
k.toString
s=u+4
x.vP(w,1,k,16,s,v,p)
t.toString
x.vP(r,1,t,8,s,v,p)
x.vP(q,1,t,8,s,v,p)}if(j.c){x=m.e
x===$&&C.a()
k.toString
x.aNM(w,k,u,v,p)
t.toString
o=A.aY(r,l,4)
n=A.aY(q,l,4)
x.vO(o,1,t,8,u,v,p)
x.vO(n,1,t,8,u,v,p)}if(e>0){x=m.e
x===$&&C.a()
k.toString
s=u+4
x.vP(w,k,1,16,s,v,p)
t.toString
x.vP(r,t,1,8,s,v,p)
x.vP(q,t,1,8,s,v,p)}if(j.c){j=m.e
j===$&&C.a()
k.toString
j.aUQ(w,k,u,v,p)
t.toString
x=4*t
o=A.aY(r,l,x)
n=A.aY(q,l,x)
j.vO(o,t,1,8,u,v,p)
j.vO(n,t,1,8,u,v,p)}}},
arE(){var x,w=this,v=w.ay
v===$&&C.a()
x=v
for(;;){v=w.CW
v.toString
if(!(x<v))break
w.aqH(x,w.y2);++x}},
arU(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=null,e=g.b_
e.toString
x=B.p1[e]
e=g.p4
e.toString
w=x*e
e=g.R8
e.toString
v=(x/2|0)*e
e=g.p1
e===$&&C.a()
u=-w
t=A.aY(e,f,u)
e=g.p2
e===$&&C.a()
s=-v
r=A.aY(e,f,s)
e=g.p3
e===$&&C.a()
q=A.aY(e,f,s)
p=g.y2
e=g.cx
e.toString
o=p*16
n=(p+1)*16
if(d)g.arE()
if(p!==0){o-=x
g.to=A.aY(t,f,0)
g.x1=A.aY(r,f,0)
g.x2=A.aY(q,f,0)}else{g.to=A.aY(g.p1,f,0)
g.x1=A.aY(g.p2,f,0)
g.x2=A.aY(g.p3,f,0)}e=p<e-1
if(e)n-=x
m=g.as
m.toString
if(n>m)n=m
g.xr=null
if(g.T!=null&&o<n){m=g.xr=g.aq4(o,n-o)
if(m==null)return!1}else m=f
l=g.Q
l.toString
if(o<l){k=l-o
j=g.to
j===$&&C.a()
i=j.d
h=g.p4
h.toString
j.d=i+h*k
h=g.x1
h===$&&C.a()
i=h.d
j=g.R8
j.toString
j*=D.c.L(k,1)
h.d=i+j
i=g.x2
i===$&&C.a()
i.d+=j
if(m!=null)m.d=m.d+g.b.a*k
o=l}if(o<n){j=g.to
j===$&&C.a()
i=j.d
h=g.y
h===$&&C.a()
j.d=i+h
i=g.x1
i===$&&C.a()
j=h>>>1
i.d=i.d+j
i=g.x2
i===$&&C.a()
i.d+=j
if(m!=null)m.d+=h
m=g.z
m===$&&C.a()
g.aCA(o-l,m-h,n-o)}if(e){e=g.p1
m=g.p4
m.toString
e.m2(u,w,t,16*m)
m=g.p2
u=g.R8
u.toString
m.m2(s,v,r,8*u)
u=g.p3
m=g.R8
m.toString
u.m2(s,v,q,8*m)}return!0},
aCA(d,e,f){if(e<=0||f<=0)return!1
this.ara(d,e,f)
this.ar9(d,e,f)
return!0},
N6(d){var x
if((d&-4194304)>>>0===0)x=D.c.L(d,14)
else x=d<0?0:255
return x},
H9(d,e,f,g){var x=19077*d
g.m(0,0,this.N6(x+26149*f+-3644112))
g.m(0,1,this.N6(x-6419*e-13320*f+2229552))
g.m(0,2,this.N6(x+33050*e+-4527440))},
GQ(a5,a6,a7,a8,a9,b0,b1,b2,b3){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f=this,e=null,d=new A.aEi(),a0=b3-1,a1=D.c.L(a0,1),a2=d.$2(J.q(a7.a,a7.d),J.q(a8.a,a8.d)),a3=d.$2(J.q(a9.a,a9.d),J.q(b0.a,b0.d)),a4=D.c.L(3*a2+a3+131074,2)
f.H9(J.q(a5.a,a5.d),a4&255,a4>>>16,b1)
b1.m(0,3,255)
x=a6!=null
if(x){a4=D.c.L(3*a3+a2+131074,2)
w=J.q(a6.a,a6.d)
b2.toString
f.H9(w,a4&255,a4>>>16,b2)
b2.m(0,3,255)}for(v=1;v<=a1;++v,a3=t,a2=u){u=d.$2(J.q(a7.a,a7.d+v),J.q(a8.a,a8.d+v))
t=d.$2(J.q(a9.a,a9.d+v),J.q(b0.a,b0.d+v))
s=a2+u+a3+t+524296
r=D.c.L(s+2*(u+a3),3)
q=D.c.L(s+2*(a2+t),3)
a4=D.c.L(r+a2,1)
p=D.c.L(q+u,1)
w=2*v
o=w-1
n=J.q(a5.a,a5.d+o)
m=a4&255
l=a4>>>16
k=o*4
j=A.aY(b1,e,k)
n=19077*n
i=n+26149*l+-3644112
if((i&-4194304)>>>0===0)h=D.c.L(i,14)
else h=i<0?0:255
J.bD(j.a,j.d,h)
l=n-6419*m-13320*l+2229552
if((l&-4194304)>>>0===0)h=D.c.L(l,14)
else h=l<0?0:255
J.bD(j.a,j.d+1,h)
n=n+33050*m+-4527440
if((n&-4194304)>>>0===0)h=D.c.L(n,14)
else h=n<0?0:255
J.bD(j.a,j.d+2,h)
J.bD(j.a,j.d+3,255)
n=J.q(a5.a,a5.d+w)
m=p&255
l=p>>>16
j=w*4
i=A.aY(b1,e,j)
n=19077*n
g=n+26149*l+-3644112
if((g&-4194304)>>>0===0)h=D.c.L(g,14)
else h=g<0?0:255
J.bD(i.a,i.d,h)
l=n-6419*m-13320*l+2229552
if((l&-4194304)>>>0===0)h=D.c.L(l,14)
else h=l<0?0:255
J.bD(i.a,i.d+1,h)
n=n+33050*m+-4527440
if((n&-4194304)>>>0===0)h=D.c.L(n,14)
else h=n<0?0:255
J.bD(i.a,i.d+2,h)
J.bD(i.a,i.d+3,255)
if(x){a4=D.c.L(q+a3,1)
p=D.c.L(r+t,1)
o=J.q(a6.a,a6.d+o)
n=a4&255
m=a4>>>16
b2.toString
k=A.aY(b2,e,k)
o=19077*o
l=o+26149*m+-3644112
if((l&-4194304)>>>0===0)h=D.c.L(l,14)
else h=l<0?0:255
J.bD(k.a,k.d,h)
m=o-6419*n-13320*m+2229552
if((m&-4194304)>>>0===0)h=D.c.L(m,14)
else h=m<0?0:255
J.bD(k.a,k.d+1,h)
o=o+33050*n+-4527440
if((o&-4194304)>>>0===0)h=D.c.L(o,14)
else h=o<0?0:255
J.bD(k.a,k.d+2,h)
J.bD(k.a,k.d+3,255)
w=J.q(a6.a,a6.d+w)
o=p&255
n=p>>>16
j=A.aY(b2,e,j)
w=19077*w
m=w+26149*n+-3644112
if((m&-4194304)>>>0===0)h=D.c.L(m,14)
else h=m<0?0:255
J.bD(j.a,j.d,h)
n=w-6419*o-13320*n+2229552
if((n&-4194304)>>>0===0)h=D.c.L(n,14)
else h=n<0?0:255
J.bD(j.a,j.d+1,h)
w=w+33050*o+-4527440
if((w&-4194304)>>>0===0)h=D.c.L(w,14)
else h=w<0?0:255
J.bD(j.a,j.d+2,h)
J.bD(j.a,j.d+3,255)}}if((b3&1)===0){a4=D.c.L(3*a2+a3+131074,2)
w=J.q(a5.a,a5.d+a0)
o=a0*4
n=A.aY(b1,e,o)
f.H9(w,a4&255,a4>>>16,n)
n.m(0,3,255)
if(x){a4=D.c.L(3*a3+a2+131074,2)
a0=J.q(a6.a,a6.d+a0)
b2.toString
o=A.aY(b2,e,o)
f.H9(a0,a4&255,a4>>>16,o)
o.m(0,3,255)}}},
ar9(d,e,f){var x,w,v,u,t,s,r,q,p=this,o=p.xr
if(o==null)return
x=A.aY(o,null,0)
if(d===0){w=f-1
v=d}else{v=d-1
x.d=x.d-p.b.a
w=f}o=p.Q
o.toString
u=p.as
if(o+d+f===u){u.toString
w=u-o-v}for(o=p.b,t=0;t<w;++t){for(u=t+v,s=0;s<e;++s){r=J.q(x.a,x.d+s)
q=p.d.a
q=q==null?null:q.dj(s,u,null);(q==null?new C.dU():q).san(r)}x.d=x.d+o.a}},
ara(d,e,f){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=null,j=l.b,i=A.bv(J.c6(l.d.ga1(0),0,null),!1,k,d*j.a*4),h=l.to
h===$&&C.a()
x=A.aY(h,k,0)
h=l.x1
h===$&&C.a()
w=A.aY(h,k,0)
h=l.x2
h===$&&C.a()
v=A.aY(h,k,0)
u=d+f
t=D.c.L(e+1,1)
s=j.a*4
j=l.rx
j===$&&C.a()
r=A.aY(j,k,0)
j=l.ry
j===$&&C.a()
q=A.aY(j,k,0)
if(d===0){l.GQ(x,k,w,v,w,v,i,k,e)
p=f}else{j=l.RG
j===$&&C.a()
l.GQ(j,x,r,q,w,v,A.aY(i,k,-s),i,e)
p=f+1}r.a=w.a
q.a=v.a
for(j=2*s,h=-s,o=d;o+=2,o<u;){r.d=w.d
q.d=v.d
n=w.d
m=l.R8
m.toString
w.d=n+m
v.d+=m
i.d+=j
m=x.d
n=l.p4
n.toString
x.d=m+2*n
l.GQ(A.aY(x,k,-n),x,r,q,w,v,A.aY(i,k,h),i,e)}j=x.d
h=l.p4
h.toString
x.d=j+h
j=l.Q
j.toString
h=l.as
h.toString
if(j+u<h){j=l.RG
j===$&&C.a()
j.rb(0,e,x)
l.rx.rb(0,t,w)
l.ry.rb(0,t,v);--p}else if((u&1)===0)l.GQ(x,k,w,v,w,v,A.aY(i,k,s),k,e)
return p},
aq4(d,e){var x,w,v,u,t,s,r,q,p,o=this,n=o.b,m=n.a,l=n.b
if(d<0||e<=0||d+e>l)return null
if(d===0){n=m*l
o.a8=new Uint8Array(n)
x=o.T
w=new A.aEF(x,m,l)
v=x.bp()
u=w.d=v&3
w.e=D.c.L(v,2)&3
w.f=D.c.L(v,4)&3
w.r=D.c.L(v,6)&3
if(w.gc8())if(u===0){if(x.c-x.d<n)w.r=1}else if(u===1){t=new A.a2Q(B.je,C.b([],y.J))
t.a=m
t.b=l
n=C.b([],y.A)
u=C.b([],y.F)
s=new Uint32Array(2)
r=new A.a2E(x,s)
s=r.d=J.c6(D.aU.ga1(s),0,null)
q=x.bp()
s.$flags&2&&C.h(s)
s[0]=q
q=x.bp()
s.$flags&2&&C.h(s)
s[1]=q
q=x.bp()
s.$flags&2&&C.h(s)
s[2]=q
q=x.bp()
s.$flags&2&&C.h(s)
s[3]=q
q=x.bp()
s.$flags&2&&C.h(s)
s[4]=q
q=x.bp()
s.$flags&2&&C.h(s)
s[5]=q
q=x.bp()
s.$flags&2&&C.h(s)
s[6]=q
x=x.bp()
s.$flags&2&&C.h(s)
s[7]=x
u=new A.Y7(r,t,n,u)
u.db=m
w.x=u
u.z9(m,l,!0)
n=w.x
x=n.ax
if(x.length===1&&x[0].a===B.IX&&n.axG()){w.y=!0
n=w.x
x=n.c
p=x.a*x.b
n.cx=0
x=D.c.b5(p,4)
x=new Uint8Array(p+(4-x))
n.CW=x
n.ch=J.iD(D.o.ga1(x),0,null)}else{w.y=!1
w.x.YF()}}else w.r=1
o.S=w}n=o.S
n===$&&C.a()
if(!n.w){x=o.a8
x===$&&C.a()
if(!n.Bc(d,e,x))return null}n=o.a8
n===$&&C.a()
return A.bv(n,!1,null,d*m)},
aBu(a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1=this,a2=a1.fr.b,a3=a1.k1
a3===$&&C.a()
x=a1.dy[a3]
a3=a1.aS
a3===$&&C.a()
w=a3[a1.y1]
v=A.bv(w.a,!1,null,0)
a3=a1.k3
a3===$&&C.a()
u=a3[0]
v.aQM(0,v.c-v.d,0)
a3=w.b
a3===$&&C.a()
if(!a3){t=A.bv(new Int16Array(16),!1,null,0)
a3=a4.b
s=u.b
r=a1.O6(a5,a2[1],a3+s,x.b,0,t)
a4.b=u.b=r>0?1:0
if(r>1)a1.aGI(t,v)
else{q=D.c.L(J.q(t.a,t.d)+3,3)
for(p=0;p<256;p+=16)J.bD(v.a,v.d+p,q)}o=a2[0]
n=1}else{o=a2[3]
n=0}m=a4.a&15
l=u.a&15
for(k=0,j=0;j<4;++j){i=l&1
for(h=0,g=0;g<4;++g){r=a1.O6(a5,o,i+(m&1),x.a,n,v)
i=r>n?1:0
m=m>>>1|i<<7
a3=J.q(v.a,v.d)!==0?1:0
if(r>3)a3=3
else if(r>1)a3=2
h=h<<2|a3
v.d+=16}m=m>>>4
l=l>>>1|i<<7
k=(k<<8|h)>>>0}f=l>>>4
for(e=m,d=0,a0=0;a0<4;a0+=2){a3=4+a0
m=D.c.ev(a4.a,a3)
l=D.c.ev(u.a,a3)
for(h=0,j=0;j<2;++j){i=l&1
for(g=0;g<2;++g){r=a1.O6(a5,a2[2],i+(m&1),x.c,0,v)
i=r>0?1:0
m=m>>>1|i<<3
a3=J.q(v.a,v.d)!==0?1:0
if(r>3)a3=3
else if(r>1)a3=2
h=(h<<2|a3)>>>0
v.d+=16}m=m>>>2
l=l>>>1|i<<5}d=(d|D.c.c4(h,4*a0))>>>0
e=(e|D.c.c4(m<<4>>>0,a0))>>>0
f=(f|D.c.c4(l&240,a0))>>>0}a4.a=e
u.a=f
w.e=k
w.f=d
if((d&43690)===0)x.toString
return(k|d)>>>0===0},
aGI(d,e){var x,w,v,u,t,s,r,q,p,o,n=new Int32Array(16)
for(x=0;x<4;++x){w=12+x
v=J.q(d.a,d.d+x)+J.q(d.a,d.d+w)
u=4+x
t=8+x
s=J.q(d.a,d.d+u)+J.q(d.a,d.d+t)
r=J.q(d.a,d.d+u)-J.q(d.a,d.d+t)
q=J.q(d.a,d.d+x)-J.q(d.a,d.d+w)
n[x]=v+s
n[t]=v-s
n[u]=q+r
n[w]=q-r}for(p=0,x=0;x<4;++x){w=x*4
o=n[w]+3
u=n[3+w]
v=o+u
t=n[1+w]
w=n[2+w]
s=t+w
r=t-w
q=o-u
u=D.c.L(v+s,3)
J.bD(e.a,e.d+p,u)
u=D.c.L(q+r,3)
J.bD(e.a,e.d+(p+16),u)
u=D.c.L(v-s,3)
J.bD(e.a,e.d+(p+32),u)
u=D.c.L(q-r,3)
J.bD(e.a,e.d+(p+48),u)
p+=64}},
asO(d,e){var x,w,v,u,t,s
if(d.eg(e[3])===0)x=d.eg(e[4])===0?2:3+d.eg(e[5])
else if(d.eg(e[6])===0)x=d.eg(e[7])===0?5+d.eg(159):7+2*d.eg(165)+d.eg(145)
else{w=d.eg(e[8])
v=2*w+d.eg(e[9+w])
u=B.Yz[v]
t=u.length
for(x=0,s=0;s<t;++s)x+=x+d.eg(u[s])
x+=3+D.c.c4(8,v)}return x},
O6(d,e,f,g,h,i){var x,w,v,u,t,s,r,q,p=e[h].a[f]
for(;h<16;h=x){if(d.eg(p[0])===0)return h
while(d.eg(p[1])===0){++h
p=e[B.wU[h]].a[0]
if(h===16)return 16}x=h+1
w=e[B.wU[x]].a
if(d.eg(p[2])===0){p=w[1]
v=1}else{v=this.asO(d,p)
p=w[2]}u=B.a05[h]
t=d.b
t===$&&C.a()
s=d.YX(D.c.L(t,1))
t=d.b
r=B.wM[t]
d.b=B.wL[t]
t=d.d
t===$&&C.a()
d.d=t-r
t=s!==0?-v:v
q=g[h>0?1:0]
J.bD(i.a,i.d+u,t*q)}return 16},
aBq(){var x,w,v,u,t,s,r,q,p,o=this,n=o.y1,m=4*n,l=o.go,k=o.id,j=o.aS
j===$&&C.a()
x=j[n]
n=o.c
n===$&&C.a()
n=n.eg(145)===0
x.b=n
if(!n){if(o.c.eg(156)!==0)w=o.c.eg(128)!==0?1:3
else w=o.c.eg(163)!==0?2:0
n=x.c
n.$flags&2&&C.h(n)
n[0]=w
l.toString
D.o.ic(l,m,m+4,w)
D.o.ic(k,0,4,w)}else{v=x.c
for(n=k.$flags|0,u=0,t=0;t<4;++t,u=p){w=k[t]
for(s=0;s<4;++s){j=m+s
r=B.a0g[l[j]][w]
q=B.wH[o.c.eg(r[0])]
while(q>0)q=B.wH[2*q+o.c.eg(r[q])]
w=-q
l.$flags&2&&C.h(l)
l[j]=w}p=u+4
l.toString
D.o.cl(v,u,p,l,m)
n&2&&C.h(k)
k[t]=w}}if(o.c.eg(142)===0)n=0
else if(o.c.eg(114)===0)n=2
else n=o.c.eg(183)!==0?1:3
x.d=n}}
A.Nk.prototype={
d7(d){var x,w
for(x=0;w=d-1,d>0;d=w)x=(x|D.c.cv(this.eg(128),w))>>>0
return x},
yq(d){var x=this.d7(d)
return this.d7(1)===1?-x:x},
eg(d){var x,w=this,v=w.b
v===$&&C.a()
x=w.YX(D.c.L(v*d,8))
if(w.b<=126)w.aF7()
return x},
YX(d){var x,w,v,u,t,s=this,r=s.d
r===$&&C.a()
if(r<0){x=s.a
w=x.c
v=x.d
if(w-v>=1){u=x.bp()
r=s.c
r===$&&C.a()
s.c=(u|r<<8)>>>0
r=s.d+8
s.d=r
t=r}else{if(v<w){r=x.bp()
x=s.c
x===$&&C.a()
s.c=(r|x<<8)>>>0
x=s.d+8
s.d=x
r=x}else if(!s.e){x=s.c
x===$&&C.a()
s.c=x<<8>>>0
r+=8
s.d=r
s.e=!0}t=r}}else t=r
r=s.c
r===$&&C.a()
if(D.c.k0(r,t)>d){x=s.b
x===$&&C.a()
w=d+1
s.b=x-w
s.c=r-D.c.cv(w,t)
return 1}else{s.b=d
return 0}},
aF7(){var x,w=this,v=w.b
v===$&&C.a()
x=B.wM[v]
w.b=B.wL[v]
v=w.d
v===$&&C.a()
w.d=v-x}}
A.aE6.prototype={
X0(d,e,f){var x,w=A.aY(d,null,0)
for(x=0;x<16;++x){w.d=d.d+x
if(this.a2E(w,e,f))this.F2(w,e)}},
X_(d,e,f){var x,w=A.aY(d,null,0)
for(x=0;x<16;++x){w.d=d.d+x*e
if(this.a2E(w,1,f))this.F2(w,1)}},
agq(d,e,f){var x,w,v=A.aY(d,null,0)
for(x=4*e,w=3;w>0;--w){v.d+=x
this.X0(v,e,f)}},
agp(d,e,f){var x,w=A.aY(d,null,0)
for(x=3;x>0;--x){w.d+=4
this.X_(w,e,f)}},
aUQ(d,e,f,g,h){var x,w,v=A.aY(d,null,0)
for(x=4*e,w=3;w>0;--w){v.d+=x
this.vO(v,e,1,16,f,g,h)}},
aNM(d,e,f,g,h){var x,w=A.aY(d,null,0)
for(x=3;x>0;--x){w.d+=4
this.vO(w,1,e,16,f,g,h)}},
vP(d,e,f,g,a0,a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h=A.aY(d,null,0)
for(x=-3*e,w=-2*e,v=-e,u=2*e;t=g-1,g>0;g=t){if(this.a2F(h,e,a0,a1))if(this.a1L(h,e,a2))this.F2(h,e)
else{s=J.q(h.a,h.d+x)
r=J.q(h.a,h.d+w)
q=J.q(h.a,h.d+v)
p=J.q(h.a,h.d)
o=J.q(h.a,h.d+e)
n=J.q(h.a,h.d+u)
m=$.b_7()
l=m[1020+3*(p-q)+m[1020+r-o]]
m=D.c.L(27*l+63,7)
k=(m&2147483647)-((m&2147483648)>>>0)
m=D.c.L(18*l+63,7)
j=(m&2147483647)-((m&2147483648)>>>0)
m=D.c.L(9*l+63,7)
i=(m&2147483647)-((m&2147483648)>>>0)
m=$.jp()[255+s+i]
J.bD(h.a,h.d+x,m)
m=$.jp()[255+r+j]
J.bD(h.a,h.d+w,m)
m=$.jp()[255+q+k]
J.bD(h.a,h.d+v,m)
m=$.jp()[255+p-k]
J.bD(h.a,h.d,m)
m=$.jp()[255+o-j]
J.bD(h.a,h.d+e,m)
m=$.jp()[255+n-i]
J.bD(h.a,h.d+u,m)}h.d+=f}},
vO(d,e,f,g,h,i,j){var x,w,v,u,t,s,r,q,p,o,n,m,l,k=A.aY(d,null,0)
for(x=-2*e,w=-e;v=g-1,g>0;g=v){if(this.a2F(k,e,h,i))if(this.a1L(k,e,j))this.F2(k,e)
else{u=J.q(k.a,k.d+x)
t=J.q(k.a,k.d+w)
s=J.q(k.a,k.d)
r=J.q(k.a,k.d+e)
q=3*(s-t)
p=$.b_8()
o=D.c.L(q+4,3)
n=p[112+((o&2147483647)-((o&2147483648)>>>0))]
o=D.c.L(q+3,3)
m=p[112+((o&2147483647)-((o&2147483648)>>>0))]
o=D.c.L(n+1,1)
l=(o&2147483647)-((o&2147483648)>>>0)
o=$.jp()[255+u+l]
J.bD(k.a,k.d+x,o)
o=$.jp()[255+t+m]
J.bD(k.a,k.d+w,o)
o=$.jp()[255+s-n]
J.bD(k.a,k.d,o)
o=$.jp()[255+r-l]
J.bD(k.a,k.d+e,o)}k.d+=f}},
F2(d,e){var x=J.q(d.a,d.d+-2*e),w=-e,v=J.q(d.a,d.d+w),u=J.q(d.a,d.d),t=J.q(d.a,d.d+e),s=3*(u-v)+$.b_7()[1020+x-t],r=$.b_8(),q=r[112+D.c.hf(D.c.L(s+4,3),32)],p=r[112+D.c.hf(D.c.L(s+3,3),32)]
d.m(0,w,$.jp()[255+v+p])
d.m(0,0,$.jp()[255+u-q])},
a1L(d,e,f){var x=J.q(d.a,d.d+-2*e),w=J.q(d.a,d.d+-e),v=J.q(d.a,d.d),u=J.q(d.a,d.d+e),t=$.aez()
return t[255+x-w]>f||t[255+u-v]>f},
a2E(d,e,f){var x=J.q(d.a,d.d+-2*e),w=J.q(d.a,d.d+-e),v=J.q(d.a,d.d),u=J.q(d.a,d.d+e)
return 2*$.aez()[255+w-v]+$.b_6()[255+x-u]<=f},
a2F(d,e,f,g){var x=J.q(d.a,d.d+-4*e),w=J.q(d.a,d.d+-3*e),v=J.q(d.a,d.d+-2*e),u=J.q(d.a,d.d+-e),t=J.q(d.a,d.d),s=J.q(d.a,d.d+e),r=J.q(d.a,d.d+2*e),q=J.q(d.a,d.d+3*e),p=$.aez(),o=255+v
if(2*p[255+u-t]+$.b_6()[o-s]>f)return!1
return p[255+x-w]<=g&&p[255+w-v]<=g&&p[o-u]<=g&&p[255+q-r]<=g&&p[255+r-s]<=g&&p[255+s-t]<=g},
oi(d,e){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=new Int32Array(16)
for(x=0,w=0,v=0;v<4;++v){u=x+8
t=J.q(d.a,d.d+x)+J.q(d.a,d.d+u)
s=J.q(d.a,d.d+x)-J.q(d.a,d.d+u)
u=x+4
r=D.c.L(J.q(d.a,d.d+u)*35468,16)
q=x+12
p=D.c.L(J.q(d.a,d.d+q)*85627,16)
o=(r&2147483647)-((r&2147483648)>>>0)-((p&2147483647)-((p&2147483648)>>>0))
u=D.c.L(J.q(d.a,d.d+u)*85627,16)
q=D.c.L(J.q(d.a,d.d+q)*35468,16)
n=(u&2147483647)-((u&2147483648)>>>0)+((q&2147483647)-((q&2147483648)>>>0))
m=w+1
j[w]=t+n
w=m+1
j[m]=s+o
m=w+1
j[w]=s-o
w=m+1
j[m]=t-n;++x}for(l=0,w=0,v=0;v<4;++v){k=j[w]+4
u=j[w+8]
t=k+u
s=k-u
u=j[w+4]
r=D.c.L(u*35468,16)
q=j[w+12]
p=D.c.L(q*85627,16)
o=(r&2147483647)-((r&2147483648)>>>0)-((p&2147483647)-((p&2147483648)>>>0))
u=D.c.L(u*85627,16)
q=D.c.L(q*35468,16)
n=(u&2147483647)-((u&2147483648)>>>0)+((q&2147483647)-((q&2147483648)>>>0))
A.tc(e,l,0,0,t+n)
A.tc(e,l,1,0,s+o)
A.tc(e,l,2,0,s-o)
A.tc(e,l,3,0,t-n);++w
l+=32}},
D8(d,e,f){this.oi(d,e)
if(f)this.oi(A.aY(d,null,16),A.aY(e,null,4))},
D9(d,e){var x,w,v=J.q(d.a,d.d)+4
for(x=0;x<4;++x)for(w=0;w<4;++w)A.tc(e,0,w,x,v)},
adV(d,e){var x=this,w=null
if(J.q(d.a,d.d)!==0)x.D9(d,e)
if(J.q(d.a,d.d+16)!==0)x.D9(A.aY(d,w,16),A.aY(e,w,4))
if(J.q(d.a,d.d+32)!==0)x.D9(A.aY(d,w,32),A.aY(e,w,128))
if(J.q(d.a,d.d+48)!==0)x.D9(A.aY(d,w,48),A.aY(e,w,132))}}
A.aEb.prototype={}
A.aEf.prototype={}
A.aEh.prototype={}
A.Nj.prototype={}
A.aEg.prototype={}
A.aE7.prototype={}
A.xI.prototype={}
A.a2G.prototype={}
A.a2I.prototype={}
A.a2H.prototype={}
A.a2J.prototype={}
A.Nl.prototype={
Bd(){var x,w=this.b
if(w.eL(8)!==47)return!1
x=this.c
x.f=B.ma
x.a=w.eL(14)+1
x.b=w.eL(14)+1
x.d=w.eL(1)!==0
if(w.eL(3)!==0)return!1
return!0},
p8(){var x,w,v,u,t,s=this,r=null
s.e=0
if(!s.Bd())return r
x=s.c
s.z9(x.a,x.b,!0)
s.YF()
w=x.a
s.d=C.dS(r,r,D.x,0,D.aq,x.b,r,0,4,r,D.x,w,!1)
w=s.ch
w.toString
v=x.a
u=x.b
if(!s.Nt(w,v,u,u,s.gaCu()))return r
x=x.w
if(x.length!==0){t=A.bv(new C.eh(x),!1,r,0)
x=s.d
x.toString
x.e=A.b6n(t)}return s.d},
YF(){var x,w=this,v=w.c,u=v.a
v=u*v.b+u
x=new Uint32Array(v+u*16)
w.ch=x
w.CW=J.c6(D.aU.ga1(x),0,null)
w.cx=v
return!0},
aCZ(d){var x,w,v,u=this,t=u.b,s=t.eL(2),r=u.ay,q=D.c.c4(1,s)
if((r&q)>>>0!==0)return!1
u.ay=(r|q)>>>0
x=new A.a2F(B.IW)
u.ax.push(x)
r=B.a3d[s]
x.a=r
x.b=d[0]
x.c=d[1]
switch(r.a){case 0:case 1:t=t.eL(3)+2
x.e=t
x.d=u.z9(A.td(x.b,t),A.td(x.c,x.e),!1)
break
case 3:w=t.eL(8)+1
if(w>16)v=0
else if(w>4)v=1
else{t=w>2?2:3
v=t}d[0]=A.td(x.b,v)
x.e=v
x.d=u.z9(w,1,!1)
u.ars(w,x)
break
case 2:break
default:throw C.f(C.aS("Invalid WebP transform type: "+s))}return!0},
z9(d,e,f){var x,w,v,u,t,s,r,q,p=this
if(f)for(x=p.b,w=y.t,v=e,u=d;x.eL(1)!==0;){t=C.b([u,v],w)
if(!p.aCZ(t))throw C.f(C.aS("Invalid Transform"))
u=t[0]
v=t[1]}else{v=e
u=d}x=p.b
if(x.eL(1)!==0){s=x.eL(4)
if(!(s>=1&&s<=11))throw C.f(C.aS("Invalid Color Cache"))}else s=0
if(!p.aCQ(u,v,s,f))throw C.f(C.aS("Invalid Huffman Codes"))
if(s>0){x=D.c.c4(1,s)
p.r=x
p.w=new A.aEc(new Uint32Array(x),32-s)}else p.r=0
x=p.c
x.a=u
x.b=v
r=p.y
p.z=A.td(u,r)
p.x=r===0?4294967295:D.c.c4(1,r)-1
if(f){p.e=0
return null}q=new Uint32Array(u*v)
if(!p.Nt(q,u,v,v,null))throw C.f(C.aS("Failed to decode image data."))
p.e=0
return q},
Nt(a8,a9,b0,b1,b2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0=this,a1=a0.e,a2=D.c.dU(a1,a9),a3=D.c.b5(a1,a9),a4=a0.a0A(a3,a2),a5=a0.e,a6=a9*b0,a7=a9*b1
a1=a0.r
x=280+a1
w=a1>0?a0.w:null
v=a0.x
a1=a8.$flags|0
u=a0.b
t=b2!=null
s=a5
for(;;){r=u.b
q=r.c
if(!(!(r.d>=q&&u.a>=64)&&a5<a7))break
if((a3&v)>>>0===0){p=a0.zw(a0.Q,a0.z,a0.y,a3,a2)
a4=a0.at[p]}if(u.a>=32)u.tD()
r=a4.a
o=r[0].rk(u)
n=0
if(o<256){m=r[1].rk(u)
if(u.a>=32)u.tD()
l=C.bdm(r[2].rk(u),o,m,r[3].rk(u))
a1&2&&C.h(a8)
a8[a5]=l;++a5;++a3
if(a3>=a9){++a2
if(D.c.b5(a2,16)===0&&t)b2.$1(a2)
if(w!=null)for(r=w.b,q=w.a,k=q.$flags|0;s<a5;){j=a8[s]
i=D.c.dl(j*506832829>>>0,r)
k&2&&C.h(q)
q[i]=j;++s}a3=n}}else if(o<280){h=a0.Fg(o-256)
g=r[4].rk(u)
if(u.a>=32)u.tD()
f=a0.a3b(a9,a0.Fg(g))
if(a5<f||a6-a5<h)return!1
else{e=a5-f
for(d=0;d<h;++d){r=a8[e+d]
a1&2&&C.h(a8)
a8[a5+d]=r}a5+=h}a3+=h
while(a3>=a9){a3-=a9;++a2
if(D.c.b5(a2,16)===0&&t)b2.$1(a2)}if(a5<a7){if((a3&v)>>>0!==0){p=a0.zw(a0.Q,a0.z,a0.y,a3,a2)
a4=a0.at[p]}if(w!=null)for(r=w.b,q=w.a,k=q.$flags|0;s<a5;){j=a8[s]
i=D.c.dl(j*506832829>>>0,r)
k&2&&C.h(q)
q[i]=j;++s}}}else if(o<x){while(s<a5){r=a8[s]
i=D.c.dl(r*506832829>>>0,w.b)
q=w.a
q.$flags&2&&C.h(q)
q[i]=r;++s}r=w.a
q=r[o-280]
a1&2&&C.h(a8)
a8[a5]=q;++a5;++a3
if(a3>=a9){++a2
if(D.c.b5(a2,16)===0&&t)b2.$1(a2)
for(q=w.b,k=r.$flags|0;s<a5;){j=a8[s]
i=D.c.dl(j*506832829>>>0,q)
k&2&&C.h(r)
r[i]=j;++s}a3=n}}else return!1}if(t)b2.$1(a2)
if(r.d>=q&&u.a>=64&&a5<a6)return!1
a0.e=a5
return!0},
axG(){var x,w,v,u
if(this.r>0)return!1
for(x=this.as,w=this.at,v=0;v<x;++v){u=w[v].a
if(u[1].f>1)return!1
if(u[2].f>1)return!1
if(u[3].f>1)return!1}return!0},
arw(d){var x,w,v,u,t,s,r=this,q=r.f,p=d-q
if(p<=0)return
x=r.c
r.YL(p,x.a*q)
w=x.a
v=w*p
u=w*r.f
x=r.ch
x.toString
q=r.cx
q.toString
t=A.bv(x,!1,null,q)
for(s=0;s<v;++s){q=r.cy
q.toString
x=D.c.L(J.q(t.a,t.d+s),8)
q.$flags&2&&C.h(q)
q[u+s]=x&255}r.f=d},
apK(d,e,f){var x,w,v,u,t,s,r,q,p,o=this,n=o.e,m=D.c.dU(n,d),l=D.c.b5(n,d),k=o.a0A(l,m),j=o.e,i=d*e,h=d*f,g=o.x
n=o.b
for(;;){x=n.b
if(!(!(x.d>=x.c&&n.a>=64)&&j<h))break
if((l&g)>>>0===0){w=o.zw(o.Q,o.z,o.y,l,m)
k=o.at[w]}if(n.a>=32)n.tD()
x=k.a
v=x[0].rk(n)
if(v<256){x=o.CW
x===$&&C.a()
x.$flags&2&&C.h(x)
x[j]=v;++j;++l
if(l>=d){++m
if(D.c.b5(m,16)===0)o.NO(m)
l=0}}else if(v<280){u=o.Fg(v-256)
t=x[4].rk(n)
if(n.a>=32)n.tD()
s=o.a3b(d,o.Fg(t))
if(j>=s&&i-j>=u)for(x=o.CW,r=0;r<u;++r){x===$&&C.a()
q=j+r
p=x[q-s]
x.$flags&2&&C.h(x)
x[q]=p}else{o.e=j
return!0}j+=u
l+=u
while(l>=d){l-=d;++m
if(D.c.b5(m,16)===0)o.NO(m)}if(j<h&&(l&g)>>>0!==0){w=o.zw(o.Q,o.z,o.y,l,m)
k=o.at[w]}}else return!1}o.NO(m)
o.e=j
return!0},
NO(d){var x,w,v,u=this,t=u.f,s=d-t,r=u.CW
r===$&&C.a()
x=A.bv(r,!1,null,u.c.a*t)
if(s>0){w=u.f
t=u.cy
t.toString
r=u.db
r.toString
v=A.bv(t,!1,null,r*w)
u.ax[0].aKi(w,w+s,x,v)}u.f=d},
aCv(d){var x,w,v,u,t,s=this,r=s.c,q=r.a,p=s.f,o=d-p
if(o<=0)return
s.YL(o,q*p)
q=s.cx
q.toString
x=s.f
w=q
v=0
for(;v<o;++v,++x)for(u=0;u<r.a;++u,++w){t=s.ch[w]
q=s.d.a
if(q!=null)q.h1(u,x,t>>>16&255,t>>>8&255,t&255,t>>>24&255)}s.f=d},
YL(d,e){var x,w,v,u=this,t=u.ax,s=t.length,r=u.c.a,q=u.f,p=q+d,o=u.cx
o.toString
x=u.ch
x.toString
D.aU.cl(x,o,o+r*d,x,e)
for(w=e;v=s-1,s>0;w=o,s=v){r=t[v]
x=u.ch
x.toString
r.aPA(q,p,x,w,x,o)}},
aCQ(d,e,f,g){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=1
if(g&&l.b.eL(1)!==0){x=l.b.eL(3)+2
w=A.td(d,x)
v=A.td(e,x)
u=w*v
t=l.z9(w,v,!1)
l.y=x
for(s=0;s<u;++s){r=t[s]>>>8&65535
t.$flags&2&&C.h(t)
t[s]=r
if(r>=k)k=r+1}}else t=null
q=J.fJ(k,y.f)
for(p=0;p<k;++p)q[p]=A.bkK()
for(o=f>0,s=0;s<k;++s)for(n=0;n<5;++n){m=B.Zm[n]
if(n===0&&o)m+=D.c.c4(1,f)
if(!l.aCO(m,q[s].a[n]))return!1}l.Q=t
l.as=k
l.at=q
return!0},
aCO(d,e){var x,w,v,u,t,s,r,q,p,o=this.b
if(o.eL(1)!==0){x=y.t
w=C.b([0,0],x)
v=C.b([0,0],x)
u=C.b([0,0],x)
t=o.eL(1)+1
w[0]=o.eL(o.eL(1)===0?1:8)
v[0]=0
x=t-1
u[0]=x
if(t===2){w[1]=o.eL(8)
v[1]=1
u[1]=x}s=e.aJI(u,v,w,d,t)}else{r=new Int32Array(19)
q=o.eL(4)+4
if(q>19)return!1
u=new Int32Array(d)
for(p=0;p<q;++p)r[B.a_L[p]]=o.eL(3)
s=this.aCP(r,d,u)
if(s)s=e.a81(u,d)}return s},
aCP(d,e,f){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=A.b6W()
if(!j.a81(d,19))return!1
x=this.b
if(x.eL(1)!==0){w=2+x.eL(2+2*x.eL(3))
if(w>e)return!1}else w=e
for(v=f.$flags|0,u=0,t=8;u<e;w=s){s=w-1
if(w===0)break
if(x.a>=32)x.tD()
r=j.rk(x)
if(r<16){q=u+1
v&2&&C.h(f)
f[u]=r
if(r!==0)t=r
u=q}else{p=r-16
o=B.WI[p]
n=B.WU[p]
m=x.eL(o)+n
if(u+m>e)return!1
else{l=r===16?t:0
for(;k=m-1,m>0;m=k,u=q){q=u+1
v&2&&C.h(f)
f[u]=l}}}}return!0},
Fg(d){var x
if(d<4)return d+1
x=D.c.L(d-2,1)
return D.c.c4(2+(d&1),x)+this.b.eL(x)+1},
a3b(d,e){var x,w
if(e>120)return e-120
else{x=B.Zv[e-1]
w=(x>>>4)*d+(8-(x&15))
return w>=1?w:1}},
ars(d,e){var x,w,v,u,t,s,r=D.c.c4(1,D.c.ev(8,e.e)),q=new Uint32Array(r),p=e.d
p.toString
x=J.c6(D.aU.ga1(p),0,null)
w=J.c6(D.aU.ga1(q),0,null)
q[0]=e.d[0]
v=4*d
for(p=w.$flags|0,u=4;u<v;++u){t=x[u]
s=w[u-4]
p&2&&C.h(w)
w[u]=t+s&255}for(v=4*r;u<v;++u){p&2&&C.h(w)
w[u]=0}e.d=q
return!0},
zw(d,e,f,g,h){if(f===0)return 0
d.toString
return d[e*D.c.L(h,f)+D.c.L(g,f)]},
a0A(d,e){var x=this,w=x.zw(x.Q,x.z,x.y,d,e)
return x.at[w]}}
A.Y7.prototype={
aN2(d){return this.arw(d)}}
A.a2E.prototype={
acS(){var x,w,v=this.a
if(v<32){x=this.c
w=D.c.dl(x[0],v)+((x[1]&B.pj[v])>>>0)*(B.pj[32-v]+1)}else{x=this.c
w=v===32?x[1]:D.c.dl(x[1],v-32)}return w},
eL(d){var x,w=this,v=w.b
if(!(v.d>=v.c&&w.a>=64)&&d<25){v=w.acS()
x=B.pj[d]
w.a+=d
w.tD()
return(v&x)>>>0}else throw C.f(C.aS("Not enough data in input."))},
tD(){var x,w,v,u=this,t=u.b,s=u.c,r=s.$flags|0,q=t.c
for(;;){if(!(u.a>=8&&t.d<q))break
x=J.q(t.a,t.d++)
w=s[0]
v=s[1]
r&2&&C.h(s)
s[0]=(w>>>8)+(v&255)*16777216
s[1]=v>>>8
s[1]=(s[1]|x*16777216)>>>0
u.a-=8}}}
A.aEc.prototype={}
A.xJ.prototype={
I(){return"VP8LImageTransformType."+this.b}}
A.a2F.prototype={
aPA(d,e,f,g,h,i){var x,w,v,u,t=this,s=t.b
switch(t.a.a){case 2:t.aIS(h,i,i+(e-d)*s)
break
case 0:t.aSx(d,e,h,i)
if(e!==t.c){x=i-s
D.aU.cl(h,x,x+s,f,i+(e-d-1)*s)}break
case 1:t.aKj(d,e,h,i)
break
case 3:if(g===i&&t.e>0){w=e-d
v=w*A.td(s,t.e)
u=i+w*s-v
D.aU.cl(h,u,u+v,f,i)
t.a8o(d,e,f,u,h,i)}else t.a8o(d,e,f,g,h,i)
break}},
aKi(d,e,f,g){var x,w,v,u,t,s,r=this.e,q=D.c.ev(8,r),p=this.b,o=this.d
if(q<8){x=D.c.c4(1,r)-1
w=D.c.c4(1,q)-1
for(v=d;v<e;++v)for(u=0,t=0;t<p;++t){if((t&x)>>>0===0){u=J.q(f.a,f.d);++f.d}r=o[(u&w)>>>0]
J.bD(g.a,g.d,r>>>8&255);++g.d
u=D.c.L(u,q)}}else for(v=d;v<e;++v)for(t=0;t<p;++t){s=J.q(f.a,f.d);++f.d
r=o[s]
J.bD(g.a,g.d,r>>>8&255);++g.d}},
a8o(d,e,f,g,h,i){var x,w,v,u,t,s,r,q,p=this.e,o=D.c.ev(8,p),n=this.b,m=this.d
if(o<8){x=D.c.c4(1,p)-1
w=D.c.c4(1,o)-1
for(p=h.$flags|0,v=d;v<e;++v)for(u=0,t=0;t<n;++t,i=r){if((t&x)>>>0===0){s=g+1
u=f[g]>>>8&255
g=s}r=i+1
q=m[u&w]
p&2&&C.h(h)
h[i]=q
u=D.c.ev(u,o)}}else for(p=h.$flags|0,v=d;v<e;++v)for(t=0;t<n;++t,i=r,g=s){r=i+1
s=g+1
q=m[f[g]>>>8&255]
p&2&&C.h(h)
h[i]=q}},
aKj(a2,a3,a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g=this,f=g.b,e=g.e,d=D.c.c4(1,e)-1,a0=A.td(f,e),a1=D.c.L(a2,g.e)*a0
for(e=a4.$flags|0,x=a2;x<a3;){w=new Uint8Array(3)
for(v=a1,u=0;u<f;++u){if((u&d)>>>0===0){t=v+1
s=g.d[v]
w[0]=s&255
w[1]=s>>>8&255
w[2]=s>>>16&255
v=t}s=a5+u
r=a4[s]
q=r>>>8&255
p=w[0]
o=$.iC()
o.$flags&2&&C.h(o)
o[0]=p
p=$.jq()
n=p[0]
o[0]=q
m=p[0]
l=$.aeB()
l.$flags&2&&C.h(l)
l[0]=n*m
k=$.b_a()
j=(r>>>16&255)+(k[0]>>>5)>>>0&255
o[0]=w[1]
n=p[0]
o[0]=q
l[0]=n*p[0]
i=k[0]
o[0]=w[2]
n=p[0]
o[0]=j
l[0]=n*p[0]
h=k[0]
e&2&&C.h(a4)
a4[s]=(r&4278255360|j<<16|((r&255)+(i>>>5)>>>0)+(h>>>5)>>>0&255)>>>0}a5+=f;++x
if((x&d)>>>0===0)a1+=a0}},
aSx(d,e,f,g){var x,w,v,u,t,s,r,q,p,o=this,n=o.b
if(d===0){A.aEd(f,g,4278190080)
for(x=1;x<n;++x){w=g+x
A.aEd(f,w,f[w-1])}g+=n;++d}w=o.e
v=D.c.c4(1,w)-1
u=A.td(n,w)
t=D.c.L(d,o.e)*u
for(s=d;s<e;){A.aEd(f,g,f[g-n])
r=t+1
q=$.ba4[o.d[t]>>>8&15]
for(x=1;x<n;++x){if((x&v)>>>0===0){p=r+1
q=$.ba4[o.d[r]>>>8&15]
r=p}w=g+x
A.aEd(f,w,q.$3(f,f[w-1],w-n))}g+=n;++s
if((s&v)>>>0===0)t+=u}},
aIS(d,e,f){var x,w,v,u
for(x=d.$flags|0;e<f;e=u){w=d[e]
v=w>>>8&255
u=e+1
x&2&&C.h(d)
d[e]=(w&4278255360|(w&16711935)+(v<<16|v)&16711935)>>>0}}}
A.aEF.prototype={
gc8(){var x=this,w=x.d
if(w>1||x.e>=4||x.f>1||x.r!==0)return!1
return!0},
Bc(d,e,f){var x,w,v,u,t,s,r=this
if(!r.gc8())return!1
x=B.a3E[r.e]
if(r.d===0){w=r.b
v=d*w
u=r.a
D.o.cl(f,v,e*w,u.a,u.d-u.b+v)}else{w=d+e
u=r.x
u===$&&C.a()
u.cy=f
t=u.c
if(r.y)w=u.apK(t.a,t.b,w)
else{s=u.ch
s.toString
u=u.Nt(s,t.a,t.b,w,u.gaN1())
w=u}if(!w)return!1}if(x!=null){w=r.b
x.$6(w,r.c,w,d,e,f)}if(r.f===1)if(!r.aqg(f,r.b,r.c,d,e))return!1
if(d+e===r.c)r.w=!0
return!0},
aqg(d,e,f,g,h){if(e<=0||f<=0||g<0||h<0||g+h>f)return!1
return!0}}
A.Nq.prototype={
am9(d,e){var x=this,w=d.bp()
x.r=0
x.f=(w&1)!==0
x.w=d.d-d.b
x.x=e-16}}
A.Y8.prototype={}
A.Xq.prototype={
OQ(d){var x,w=this
if(d===0)return!1
x=(d<<1>>>0)-1
w.e=x
x=new Int32Array(x<<1>>>0)
w.d=x
x[1]=-1
w.f=1
D.o.ic(w.a,0,128,255)
return!0},
a81(d,e){var x,w,v,u,t,s=this
for(x=0,w=0,v=0;v<e;++v)if(d[v]>0){++x
w=v}if(!s.OQ(x))return!1
if(x===1){if(w<0||w>=e)return!1
return s.MC(w,0,0)}u=new Int32Array(e)
if(!s.axf(d,e,u))return!1
for(v=0;v<e;++v){t=d[v]
if(t>0)if(!s.MC(v,u[v],t))return!1}return s.f===s.e},
aJI(d,e,f,g,h){var x,w,v,u=this
if(!u.OQ(h))return!1
for(x=0;x<h;++x){w=e[x]
if(w!==-1){v=f[x]
if(v>=g)return u.f===u.e
if(!u.MC(v,w,d[x]))return u.f===u.e}}return u.f===u.e},
rk(d){var x,w,v=this,u=d.acS(),t=d.a,s=u&127,r=v.a[s]
if(r<=7){d.a=t+r
return v.b[s]}x=v.c[s]
t+=7
u=u>>>7
do{w=v.d
w===$&&C.a()
x=x+w[(x<<1>>>0)+1]+(u&1)
u=u>>>1;++t}while(v.a2I(x))
d.a=t
return v.d[x<<1>>>0]},
MC(d,e,f){var x,w,v,u,t,s,r,q,p,o,n,m,l=this
if(f<=7){x=l.a45(e,f)
for(w=D.c.cv(1,7-f),v=l.b,u=v.$flags|0,t=l.a,s=t.$flags|0,r=0;r<w;++r){q=(x|D.c.cv(r,f))>>>0
u&2&&C.h(v)
v[q]=d
s&2&&C.h(t)
t[q]=f}}else x=l.a45(D.c.k0(e,f-7),7)
for(w=l.c,v=w.$flags|0,p=7,o=0;n=f-1,f>0;f=n){u=l.e
if(o>=u)return!1
t=l.d
t===$&&C.a()
s=(o<<1>>>0)+1
m=t[s]
if(m<0){m=l.f
if(m===u)return!1
t.$flags&2&&C.h(t)
t[s]=m-o
l.f=m+2
t[(m<<1>>>0)+1]=-1
t[(m+1<<1>>>0)+1]=-1}else if(m===0)return!1
o+=t[s]+(D.c.k0(e,n)&1);--p
if(p===0){v&2&&C.h(w)
w[x]=o}}if(l.azc(o))l.azd(o,0)
else if(l.a2I(o))return!1
w=l.d
w===$&&C.a()
w.$flags&2&&C.h(w)
w[o<<1>>>0]=d
return!0},
a45(d,e){return D.c.dl((B.x3[d&15]<<4|B.x3[D.c.L(d,4)])>>>0,8-e)},
azd(d,e){var x=this.d
x===$&&C.a()
x.$flags&2&&C.h(x)
x[(d<<1>>>0)+1]=e},
a2I(d){var x=this.d
x===$&&C.a()
return x[(d<<1>>>0)+1]!==0},
azc(d){var x=this.d
x===$&&C.a()
return x[(d<<1>>>0)+1]<0},
axf(d,e,f){var x,w,v,u,t,s,r,q,p=new Int32Array(16),o=new Int32Array(16)
for(x=0,w=0;x<e;++x){v=d[x]
if(v>w)w=v}if(w>15)return!1
for(x=0;x<e;++x){u=d[x]
p[u]=p[u]+1}p[0]=0
o[0]=-1
for(t=1,s=0;t<=w;++t){s=s+p[t-1]<<1>>>0
o[t]=s}for(u=f.$flags|0,x=0;x<e;++x){r=d[x]
if(r>0){q=o[r]
o[r]=q+1
u&2&&C.h(f)
f[x]=q}else{u&2&&C.h(f)
f[x]=-1}}return!0}}
A.HY.prototype={
h(d,e){return this.a[e]}}
A.D4.prototype={
I(){return"WebPFormat."+this.b}}
A.a2Q.prototype={}
A.Y9.prototype={}
A.a2P.prototype={
gb9(){return B.UP},
xv(d){var x=A.bv(d,!1,null,0)
this.b=x
if(!this.a0x(x))return!1
return!0},
k5(d){var x,w=this,v=null,u=A.bv(d,!1,v,0)
w.b=u
if(!w.a0x(u))return v
u=new A.Y9(B.je,C.b([],y.J))
w.a=u
x=w.b
x.toString
if(!w.a70(x,u))return v
u=w.a
switch(u.f.a){case 3:u.as=u.z.length
return u
case 2:x=w.b
x.toString
x.d=u.ay
if(!A.b21(x,u).Bd())return v
u=w.a
u.as=u.z.length
return u
case 1:x=w.b
x.toString
x.d=u.ay
if(!A.b2_(x,u).Bd())return v
u=w.a
u.as=u.z.length
return u
case 0:throw C.f(C.aS("Unknown format for WebP"))}},
fv(d){var x,w,v,u,t=this,s=t.b
if(s==null||t.a==null)return null
x=t.a
if(x.e){x=x.z
w=x.length
if(d>=w)return null
v=x[d]
x=v.x
x===$&&C.a()
w=v.w
w===$&&C.a()
return t.a_l(s.rS(x,w),d)}w=x.f
if(w===B.ma){u=s.rS(x.ch,x.ay)
s=t.a
s.toString
return A.b21(u,s).p8()}else if(w===B.rg){u=s.rS(x.ch,x.ay)
s=t.a
s.toString
return A.b2_(u,s).p8()}return null},
i7(d,e){var x,w,v,u,t,s,r,q,p=this,o=null
if(p.k5(d)==null)return o
x=p.a.e
if(!x)return p.fv(0)
for(w=o,v=w,u=0;x=p.a,u<x.as;++u){e=x.z[u]
t=p.fv(u)
if(t==null)continue
t.y=e.e
if(v==null||w==null){x=p.a
s=x.a
x=x.b
r=t.giI()
q=t.a
q=q==null?o:q.gb9()
if(q==null)q=D.x
v=C.dS(o,o,q,t.y,D.aq,x,o,0,r,o,D.x,s,!1)
w=v}else{w=C.Av(w,!1,!1)
x=e.f
x===$&&C.a()
if(x){x=w.a
if(x!=null)x.j6(0,o)}}A.b3a(w,t,B.mO,o,o,e.a,e.b,o,o,o,o)
v.jw(w)}return v},
a_l(d,e){var x,w,v,u=null,t=C.b([],y.J),s=new A.Y9(B.je,t)
if(!this.a70(d,s))return u
if(s.f===B.je)return u
s.as=this.a.as
if(s.e){x=t.length
if(e>=x)return u
w=t[e]
t=w.x
t===$&&C.a()
x=w.w
x===$&&C.a()
return this.a_l(d.rS(t,x),e)}else{v=d.rS(s.ch,s.ay)
t=s.f
if(t===B.ma)return A.b21(v,s).p8()
else if(t===B.rg)return A.b2_(v,s).p8()}return u},
a0x(d){if(d.lm(4)!=="RIFF")return!1
d.Y()
if(d.lm(4)!=="WEBP")return!1
return!0},
a70(d,e){var x,w,v,u,t,s,r,q,p,o,n,m
for(x=d.c,w=d.b;d.d<x;){v=d.lm(4)
u=d.Y()
t=u+1>>>1<<1>>>0
s=d.d
r=s-w
switch(v){case"VP8X":if(!this.atb(d,e))return!1
break
case"VP8 ":e.ay=r
e.ch=u
e.f=B.rg
break
case"VP8L":e.ay=r
e.ch=u
e.f=B.ma
break
case"ALPH":e.toString
s=d.a
q=d.e
p=J.bZ(s)
s=new A.hs(s,0,p,0,q)
e.at=s
s.d=d.d
d.d+=t
break
case"ANIM":e.f=B.alI
o=d.Y()
s=new Uint8Array(4)
s[0]=o>>>8&255
s[1]=o>>>16&255
s[2]=o>>>24&255
s[3]=o&255
d.aQ()
break
case"ANMF":if(!this.aso(d,e,u))return!1
break
case"ICCP":e.toString
n=d.ft(u)
d.d=d.d+(n.c-n.d)
n.dR()
break
case"EXIF":e.toString
e.w=d.lm(u)
break
case"XMP ":e.toString
d.lm(u)
break
default:d.d=s+t
break}s=d.d
m=t-(s-w-r)
if(m>0)d.d=s+m}if(!e.d)e.d=e.at!=null
return e.f!==B.je},
atb(d,e){var x,w,v,u,t=d.bp()
if((t&192)!==0)return!1
x=D.c.L(t,4)
w=D.c.L(t,1)
if((t&1)!==0)return!1
if(d.ma()!==0)return!1
v=d.ma()
u=d.ma()
e.a=v+1
e.b=u+1
e.e=(w&1)!==0
e.d=(x&1)!==0
return!0},
aso(d,e,f){var x,w=d.ma(),v=d.ma()
d.ma()
x=new A.Y8(w*2,v*2,d.ma()+1,d.ma())
x.am9(d,f)
if(x.r!==0)return!1
e.z.push(x)
return!0}}
A.anN.prototype={
I(){return"IccProfileCompression."+this.b}}
A.I6.prototype={
bA(){return new A.I6(this.a,this.b,D.o.ir(this.c,0))},
aKo(){var x,w=this
if(w.b===B.oF)return w.c
x=y.D.a(B.ta.l7(w.c))
w.c=x
w.b=B.oF
return x}}
A.hs.prototype={
gC(d){return this.c-this.d},
h(d,e){return J.q(this.a,this.d+e)},
m(d,e,f){J.bD(this.a,this.d+e,f)
return f},
m2(d,e,f,g){var x=this.a,w=J.d1(x),v=this.d+d
if(f instanceof A.hs)w.cl(x,v,v+e,f.a,f.d+g)
else w.cl(x,v,v+e,y.L.a(f),g)},
rb(d,e,f){return this.m2(d,e,f,0)},
aQM(d,e,f){var x=this.a,w=this.d+d
J.ma(x,w,w+e,f)},
M0(d,e,f){var x=this,w=f!=null?x.b+f:x.d
return A.bv(x.a,x.e,d,w+e)},
ft(d){return this.M0(d,0,null)},
E8(d,e){return this.M0(d,e,null)},
rS(d,e){return this.M0(d,0,e)},
bp(){return J.q(this.a,this.d++)},
hd(d){var x=this.ft(d)
this.d=this.d+(x.c-x.d)
return x},
lm(d){var x,w,v,u,t,s=this
if(d==null){x=C.b([],y.t)
for(w=s.c;v=s.d,v<w;){u=s.a
s.d=v+1
t=J.q(u,v)
if(t===0)return C.fQ(x,0,null)
x.push(t)}throw C.f(C.aS("EOF reached without finding string terminator (length: "+C.m(d)+")"))}return C.fQ(s.hd(d).dR(),0,null)},
CM(){return this.lm(null)},
ad6(d){var x,w,v,u,t=this,s=C.b([],y.t)
for(x=t.c;w=t.d,w<x;){v=t.a
t.d=w+1
u=J.q(v,w)
s.push(u)
if(u===10||s.length>=d)return C.fQ(s,0,null)}return C.fQ(s,0,null)},
aT8(){return this.ad6(256)},
aT9(){var x,w,v,u,t=this,s=C.b([],y.t)
for(x=t.c;w=t.d,w<x;){v=t.a
t.d=w+1
u=J.q(v,w)
if(u===0)return new C.EA(!0).EP(s,0,null,!0)
s.push(u)}return D.a9.a94(s,!0)},
aQ(){var x=this,w=J.q(x.a,x.d++)&255,v=J.q(x.a,x.d++)&255
if(x.e)return w<<8|v
return v<<8|w},
aT3(){var x=this.aQ(),w=$.k8()
w.$flags&2&&C.h(w)
w[0]=x
return $.lb()[0]},
ma(){var x=this,w=J.q(x.a,x.d++)&255,v=J.q(x.a,x.d++)&255,u=J.q(x.a,x.d++)&255
if(x.e)return u|v<<8|w<<16
return w|v<<8|u<<16},
Y(){var x=this,w=J.q(x.a,x.d++)&255,v=J.q(x.a,x.d++)&255,u=J.q(x.a,x.d++)&255,t=J.q(x.a,x.d++)&255
if(x.e)return(w<<24|v<<16|u<<8|t)>>>0
return(t<<24|u<<16|v<<8|w)>>>0},
UQ(){var x=this.Y(),w=$.e8()
w.$flags&2&&C.h(w)
w[0]=x
return $.hM()[0]},
aT1(){var x=this.Y(),w=$.e8()
w.$flags&2&&C.h(w)
w[0]=x
return $.u1()[0]},
Kw(){return A.bxa(this.US())},
US(){var x=this,w=J.q(x.a,x.d++)&255,v=J.q(x.a,x.d++)&255,u=J.q(x.a,x.d++)&255,t=J.q(x.a,x.d++)&255,s=J.q(x.a,x.d++)&255,r=J.q(x.a,x.d++)&255,q=J.q(x.a,x.d++)&255,p=J.q(x.a,x.d++)&255
if(x.e)return(D.c.c4(w,56)|D.c.c4(v,48)|D.c.c4(u,40)|D.c.c4(t,32)|s<<24|r<<16|q<<8|p)>>>0
return(D.c.c4(p,56)|D.c.c4(q,48)|D.c.c4(r,40)|D.c.c4(s,32)|t<<24|u<<16|v<<8|w)>>>0},
D2(d,e,f){var x,w=this,v=w.a
if(y.D.b(v))return w.adS(e,f)
x=w.b+w.d+e
return J.aeJ(v,x,f<=0?w.c:x+f)},
adS(d,e){var x,w=this,v=e==null?w.c-w.d-d:e,u=w.a
if(y.D.b(u))return J.c6(D.o.ga1(u),u.byteOffset+w.d+d,v)
x=w.d+d
x=J.aeJ(u,x,x+v)
return new Uint8Array(C.bB(x))},
dR(){return this.adS(0,null)},
D5(){var x=this.a
if(y.D.b(x))return J.iD(D.o.ga1(x),x.byteOffset+this.d,null)
return J.iD(D.o.ga1(this.dR()),0,null)}}
A.atU.prototype={
aIT(d){var x=this
x.a2k(d)
x.a08()
x.a28()
x.a_9()},
az6(d){var x,w,v,u,t,s,r,q,p,o,n=this,m=n.c=Math.max(d,4)
n.f=m-n.d
n.r=m-1
x=D.b.bc(m,8)
n.w=x
n.x=x*256
n.Q=new C.K0(new Uint32Array(1024),256,4)
n.a=new C.kC(new Uint8Array(768),256,3)
n.d=3
n.e=2
x=D.b.L(m,3)
n.y=new Int32Array(x)
x=y.i
n.z=C.aT(m*3,0,!1,x)
n.at=C.aT(n.c,0,!1,x)
x=n.ax=C.aT(n.c,0,!1,x)
m=n.z
m[0]=0
m[1]=0
m[2]=0
m[3]=255
m[4]=255
m[5]=255
w=n.c
v=1/w
for(u=n.d,t=n.at,s=0;s<u;++s){x[s]=v
t[s]=0}for(r=u*3,q=n.f,s=u;s<w;++s,r=p){p=r+1
o=255*(s-u)/q
m[r]=o
r=p+1
m[p]=o
p=r+1
m[r]=o
x[s]=v
t[s]=0}},
a_9(){var x,w,v,u,t,s
for(x=0;x<this.c;++x){w=this.a
w===$&&C.a()
v=this.Q
v===$&&C.a()
u=v.b
t=2<u?v.c[x*u+2]:0
s=1<u?v.c[x*u+1]:0
v=0<u?v.c[x*u]:0
w.jn(x,Math.abs(t),Math.abs(s),Math.abs(v))}},
axF(d,e,f){var x,w,v,u=this.as[e],t=u-1,s=this.c,r=this.Q,q=1000,p=-1
for(;;){x=u<s
if(!(x||t>=0))break
if(x){r===$&&C.a()
x=r.b
w=(1<x?r.c[u*x+1]:0)-e
if(w>=q)u=s
else{if(w<0)w=-w
v=(0<x?r.c[u*x]:0)-d
w+=v<0?-v:v
if(w<q){v=(2<x?r.c[u*x+2]:0)-f
w+=v<0?-v:v
if(w<q){p=u
q=w}}++u}}if(t>=0){r===$&&C.a()
x=r.b
w=e-(1<x?r.c[t*x+1]:0)
if(w>=q)t=-1
else{if(w<0)w=-w
v=(0<x?r.c[t*x]:0)-d
w+=v<0?-v:v
if(w<q){v=(2<x?r.c[t*x+2]:0)-f
w+=v<0?-v:v
if(w<q){p=t
q=w}}--t}}}return p},
a08(){var x,w,v,u,t,s,r,q=this
for(x=0,w=0;x<q.c;++x){for(v=0;v<3;++v,++w){u=q.z
u===$&&C.a()
t=D.c.aw(D.b.B(0.5+u[w]),0,255)
u=q.Q
u===$&&C.a()
s=u.b
if(v<s){u=u.c
r=D.c.B(t)
u.$flags&2&&C.h(u)
u[x*s+v]=r}}u=q.Q
u===$&&C.a()
s=u.b
if(3<s){u=u.c
r=D.c.B(x)
u.$flags&2&&C.h(u)
u[x*s+3]=r}}},
a28(){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h=this
for(x=h.c,w=h.Q,v=h.as,u=v.$flags|0,t=0,s=0,r=0;r<x;r=n){w===$&&C.a()
q=w.b
p=1<q
o=p?w.c[r*q+1]:0
for(n=r+1,m=n,l=r;m<x;++m)if((p?w.c[m*q+1]:0)<o){o=p?w.c[m*q+1]:0
l=m}if(r!==l){k=0<q
m=k?w.c[l*q]:0
j=k?w.c[r*q]:0
if(k){i=w.c
j=D.c.B(j)
i.$flags&2&&C.h(i)
i[l*q]=j}if(k){k=w.c
j=D.c.B(m)
k.$flags&2&&C.h(k)
k[r*q]=j}m=p?w.c[l*q+1]:0
k=p?w.c[r*q+1]:0
if(p){j=w.c
k=D.c.B(k)
j.$flags&2&&C.h(j)
j[l*q+1]=k}if(p){p=w.c
k=D.c.B(m)
p.$flags&2&&C.h(p)
p[r*q+1]=k}p=2<q
m=p?w.c[l*q+2]:0
k=p?w.c[r*q+2]:0
if(p){j=w.c
k=D.c.B(k)
j.$flags&2&&C.h(j)
j[l*q+2]=k}if(p){p=w.c
k=D.c.B(m)
p.$flags&2&&C.h(p)
p[r*q+2]=k}p=3<q
m=p?w.c[l*q+3]:0
k=p?w.c[r*q+3]:0
if(p){j=w.c
k=D.c.B(k)
j.$flags&2&&C.h(j)
j[l*q+3]=k}if(p){p=w.c
k=D.c.B(m)
p.$flags&2&&C.h(p)
p[r*q+3]=k}}if(o!==t){u&2&&C.h(v)
v[t]=s+r>>>1
for(m=t+1;m<o;++m)v[m]=r
s=r
t=o}}x=h.r
x.toString
w=D.c.L(s+x,1)
u&2&&C.h(v)
v[t]=w
for(n=t+1;n<256;++n)v[n]=x},
a6z(d,e){var x,w,v,u
for(x=this.y,w=d*d,v=0;v<d;++v){x===$&&C.a()
u=D.b.B(e*((w-v*v)*256/w))
x.$flags&2&&C.h(x)
x[v]=u}},
a2k(a3){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1=this,a2=a1.x
a2===$&&C.a()
x=a1.b
w=30+D.c.bc(x-1,3)
v=a3.gbJ()*a3.gaG()
u=D.c.dU(v,x)
t=Math.max(D.c.bc(u,100),1)
if(t===0)t=1
s=D.c.L(a2,8)
if(s<=1)s=0
a1.a6z(s,1024)
if(v<1509)r=a1.b=1
else if(D.c.b5(v,499)!==0)r=499
else if(D.c.b5(v,491)!==0)r=491
else r=D.c.b5(v,487)!==0?487:503
q=a3.gbJ()
p=a3.gaG()
for(o=a2,n=1024,m=0,l=0,k=0,j=0;j<u;){a2=a3.a
i=a2==null?null:a2.dj(l,k,null)
if(i==null)i=new C.dU()
h=i.ga6()
g=i.gak()
f=i.gal()
if(j===0){a2=a1.z
a2===$&&C.a()
x=a1.e
x===$&&C.a()
x*=3
a2[x]=f
a2[x+1]=g
a2[x+2]=h}e=a1.aFC(f,g,h)
if(e<0)e=a1.apd(f,g,h)
if(e>=a1.d){d=n/1024
i=e*3
a2=a1.z
a2===$&&C.a()
x=a2[i]
a2[i]=x-d*(x-f)
x=i+1
a0=a2[x]
a2[x]=a0-d*(a0-g)
a0=i+2
x=a2[a0]
a2[a0]=x-d*(x-h)
if(s>0)a1.an1(d,s,e,f,g,h)}m+=r
l+=r
while(l>q){l-=q;++k}while(m>=v){m-=v
k-=p}++j
if(D.c.b5(j,t)===0){n-=D.c.dU(n,w)
o-=D.c.bc(o,30)
s=D.c.L(o,8)
if(s<=1)s=0
a1.a6z(s,n)}}},
an1(d,e,f,g,h,i){var x,w,v,u,t,s,r,q,p,o,n,m,l=this,k=f-e,j=l.d-1
if(k<j)k=j
x=f+e
w=l.c
if(x>w)x=w
v=f+1
u=f-1
t=l.y
s=l.z
r=1
for(;;){q=v<x
if(!(q||u>k))break
t===$&&C.a()
p=r+1
o=t[r]
if(q){n=v*3
s===$&&C.a()
q=s[n]
s[n]=q-o*(q-g)/262144
q=n+1
m=s[q]
s[q]=m-o*(m-h)/262144
m=n+2
q=s[m]
s[m]=q-o*(q-i)/262144;++v}if(u>k){n=u*3
s===$&&C.a()
q=s[n]
s[n]=q-o*(q-g)/262144
q=n+1
m=s[q]
s[q]=m-o*(m-h)/262144
m=n+2
q=s[m]
s[m]=q-o*(q-i)/262144;--u}r=p}},
apd(d,e,f){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h=this,g=1e30
for(x=h.d,w=x*3,v=h.c,u=h.ax,t=h.at,s=h.z,r=g,q=r,p=-1,o=-1;x<v;++x,w=n){s===$&&C.a()
n=w+1
m=s[w]-d
if(m<0)m=-m
w=n+1
l=s[n]-e
if(l<0)l=-l
n=w+1
k=s[w]-f
if(k<0)k=-k
m=m+l+k
if(m<q){p=x
q=m}t===$&&C.a()
j=m-t[x]
if(j<r){o=x
r=j}u===$&&C.a()
i=u[x]
i-=0.0009765625*i
u[x]=i
t[x]=t[x]+i}u===$&&C.a()
u[p]=u[p]+0.0009765625
t===$&&C.a()
t[p]=t[p]-1
return o},
aFC(d,e,f){var x,w,v,u,t,s
for(x=this.d,w=this.z,v=0,u=0;v<x;++v){w===$&&C.a()
t=u+1
s=!1
if(w[u]===d){u=t+1
if(w[t]===e){t=u+1
s=w[u]===f
u=t}}else u=t
if(s)return v}return-1}}
A.avA.prototype={
aeU(d){var x,w,v,u,t,s,r=d.gbJ(),q=d.gaG(),p=this.a
p===$&&C.a()
x=C.dS(null,null,D.x,0,D.aq,q,null,0,1,p,D.x,r,!1)
r=x.a
w=r.gR(r)
w.q()
x.z=d.z
x.w=d.w
x.y=d.y
for(r=d.a,r=r.gR(r);r.q();){v=r.gK()
u=w.gK()
t=D.b.B(v.ga6())
s=D.b.B(v.gak())
u.m(0,0,this.axF(D.b.B(v.gal()),s,t))
w.q()}return x}}
var z=a.updateTypes(["~(hs)","o(jZ,o,o)","~(r2,P<o>)","~(o,o,o,o,o,ce)","~(o)","ce(e4{outputFormat!h4?,size!C,topLeft!i})","ce(e4{center!i,outputFormat!h4?,radius!L})","h4(ce)","jF<e4>(ce{inputFormat:h4?})","as<~>(J)","~(h8)","be(jF<@>?)","uN(N)","~(uO)","~(uP)","r2(o)","jF<@>(P<@>)","ce/(P<@>)","ce(e4{filter:Bt,level:o,singleFrame:J})","ce(e4)","ce(e4{singleFrame:J})"])
A.aYC.prototype={
$3(d,e,f){var x,w,v=e.a,u=D.b.B(v),t=!0
if(!D.c.gkt(u)){x=D.b.B(e.b)
if(!D.c.gkt(x)){w=D.b.B(f.a)
if(!D.c.gkt(w)){t=D.b.B(f.b)
u=D.c.gkt(t)||u>d.gbJ()||x>d.gaG()||w>d.gbJ()||t>d.gaG()}else u=t}else u=t}else u=t
if(u)return new A.Ye()
if(v>f.a||e.b>f.b)return new A.Zu()
return null},
$S:774}
A.aYB.prototype={
$4$outputFormat$size$topLeft(d,e,f,g){var x=A.bsU(e),w=D.b.B(g.a),v=D.b.B(g.b),u=D.b.B(f.a)
return x.$1(A.bv2(d,D.b.B(f.b),u,w,v))},
$S:z+5}
A.aYz.prototype={
$4$center$outputFormat$radius(d,e,f,g){var x=d.giI()===4?d:d.AW(4)
return A.bsT(f).$1(A.bv3(x,D.b.B(e.a),D.b.B(e.b),D.b.B(g)))},
$S:z+6}
A.aYU.prototype={
$1(d){var x
switch(A.bvz(d).a){case 6:x=B.ik
break
case 5:x=B.kQ
break
case 12:x=B.vZ
break
case 0:x=B.kR
break
case 4:x=B.kS
break
default:x=B.ik
break}return x},
$S:z+7}
A.aYV.prototype={
$2$inputFormat(d,e){var x,w,v=C.cf()
try{v.scJ(A.bsB(d,e))}catch(x){if(C.Z(x) instanceof A.Iu)throw x
else throw x}w=v.bi()
w=w==null?null:w.gSO().h(0,"ifd0").b.h(0,"exif").gmQ()
switch(w==null?-1:w){case 3:w=v.bi()
w.toString
w=A.b3c(w,180)
break
case 6:w=v.bi()
w.toString
w=A.b3c(w,90)
break
case 8:w=v.bi()
w.toString
w=A.b3c(w,-90)
break
default:w=v.bi()
w.toString
break}return new A.jF(w,w.gbJ(),w.gaG())},
$1(d){return this.$2$inputFormat(d,null)},
$S:z+8}
A.ahD.prototype={
$2(d,e){var x=null,w=this.a
return C.mU(new A.Oe(w.c,w.d,w.e,w.f,!1,w.w,x,x,w.z,w.Q,w.as,0,x,D.w,!1,w.ch,!1,x,x,B.M9,w.fr,w.fx,0.05,x,D.ap,w.a),C.b0(d,x,y.w).w.AZ(new C.C(C.E(1/0,e.a,e.b),C.E(1/0,e.c,e.d))))},
$S:775}
A.aKf.prototype={
$1(d){var x=this.a,w=x.x,v=x.e
v===$&&C.a()
x.tH(y.P.a(v).aLO(d,w))},
$S:776}
A.aKe.prototype={
$1(d){var x,w=this.a
if(w.c==null)return
if(d!=null){x=w.e
x===$&&C.a()
if(x instanceof A.BB)w.N(new A.aKd(w,d))
w.aDy()
w.a.z.$1(B.i3)}},
$S:z+11}
A.aKd.prototype={
$0(){var x,w=this.a,v=w.e
v===$&&C.a()
x=this.b
w.e=y.dc.a(v).aSA(new C.C(x.b,x.c))},
$S:0}
A.aK2.prototype={
$0(){return this.a.e=this.b},
$S:0}
A.aK1.prototype={
$0(){var x=this.a,w=x.e
w===$&&C.a()
y.P.a(w)
x.e=w.aKQ(w.gqF().TD(w.a,w.e.gnC()))
x.a.toString},
$S:0}
A.aK0.prototype={
$0(){var x=this.a,w=x.e
w===$&&C.a()
x.e=y.P.a(w).afn(this.b,this.c)
x.a.toString},
$S:0}
A.aK3.prototype={
$1(d){var x=this.a,w=x.f
w===$&&C.a()
x=x.e
x===$&&C.a()
return w.xP(y.P.a(x))},
$S:26}
A.aK4.prototype={
$1(d){var x,w,v,u,t,s,r,q,p=this.a,o=p.e
o===$&&C.a()
y.P.a(o)
x=d.d
o.gqF()
w=o.f
v=x.a
u=x.b
x=o.r
t=w.a
s=x.a
if(t+v<s)v=(t-s)*-1
s=w.c
r=x.c
if(s+v>r)v=r-s
r=w.b
q=x.b
if(r+u<q)u=(r-q)*-1
w=w.d
x=x.d
if(w+u>x)u=x-w
x=t+v
q=r+u
return p.tH(o.tV(new C.y(x,q,x+(s-t),q+(w-r))))},
$S:15}
A.aK5.prototype={
$1(d){var x=this.a,w=x.f
w===$&&C.a()
x=x.e
x===$&&C.a()
return w.xP(y.P.a(x))},
$S:26}
A.aK6.prototype={
$1(d){var x,w=this.a,v=w.e
v===$&&C.a()
y.P.a(v)
x=d.d
return w.tH(v.tV(v.gqF().aR0(v.f,x.a,x.b,v.r,v.c)))},
$S:15}
A.aK7.prototype={
$1(d){var x=this.a,w=x.f
w===$&&C.a()
x=x.e
x===$&&C.a()
return w.xP(y.P.a(x))},
$S:26}
A.aK8.prototype={
$1(d){var x,w=this.a,v=w.e
v===$&&C.a()
y.P.a(v)
x=d.d
return w.tH(v.tV(v.gqF().aR1(v.f,x.a,x.b,v.r,v.c)))},
$S:15}
A.aK9.prototype={
$1(d){var x=this.a,w=x.f
w===$&&C.a()
x=x.e
x===$&&C.a()
return w.xP(y.P.a(x))},
$S:26}
A.aKa.prototype={
$1(d){var x,w=this.a,v=w.e
v===$&&C.a()
y.P.a(v)
x=d.d
return w.tH(v.tV(v.gqF().aQY(v.f,x.a,x.b,v.r,v.c)))},
$S:15}
A.aKb.prototype={
$1(d){var x=this.a,w=x.f
w===$&&C.a()
x=x.e
x===$&&C.a()
return w.xP(y.P.a(x))},
$S:26}
A.aKc.prototype={
$1(d){var x,w=this.a,v=w.e
v===$&&C.a()
y.P.a(v)
x=d.d
return w.tH(v.tV(v.gqF().aQZ(v.f,x.a,x.b,v.r,v.c)))},
$S:15}
A.aYv.prototype={
$1(d){var x=this
return new A.uN(x.a,x.b,x.c,x.d,null)},
$S:z+12}
A.aKg.prototype={
$0(){return this.a.f=B.i3},
$S:0}
A.aKh.prototype={
$0(){return this.a.e=this.b},
$S:0}
A.aKk.prototype={
$0(){C.bN(this.a,!1).e0(null)
return null},
$S:0}
A.aKl.prototype={
$2(d,e){var x,w,v,u,t,s,r=this.a,q=r.a.f
if(r.gQb().b!=null){r=r.gQb().b
r.toString
x=e.c-e.a
w=x/r
v=e.d-e.b
if(w>v){x=v*r
w=v}return C.b1q(e.gbg(),w,x)}if(q==null)return e
r=e.a
u=e.c-r
t=e.b
s=e.d-t
return new C.y(r+q.a*u,t+q.b*s,r+q.c*u,t+q.d*s)},
$S:777}
A.aKm.prototype={
$1(d){var x=this.a
return x.N(new A.aKj(x,d))},
$S:z+14}
A.aKj.prototype={
$0(){return this.a.f=this.b},
$S:0}
A.aKn.prototype={
$1(d){return this.a.aF0(this.b)},
$S:8}
A.aKo.prototype={
$1(d){return d.n(0,D.a_)?D.l:B.Or},
$S:7}
A.aKp.prototype={
$0(){var x=this.a.a.c
C.bN(this.b,!1).e0(x)
return null},
$S:0}
A.aKq.prototype={
$0(){var x=this.a
x.N(new A.aKi(x))
x=x.d.a
x===$&&C.a()
x.aRh(!1)},
$S:0}
A.aKi.prototype={
$0(){return this.a.f=B.k3},
$S:0}
A.ag_.prototype={
$4(d,e,f,g){var x,w,v=this,u=v.a
if(u.a<v.c){x=v.b.c&&v.d.ch!=null
w=v.e
if(x){x=v.d
w.e5(x.ch.io(d),x.ch.im(d),x.ch.il(d),x.ch.jW(d))}else w.e5(d,e,f,g)
w.q();++u.a}},
$S:778}
A.akY.prototype={
$1(d){var x,w,v,u,t=this.b,s=t.fy,r=this.a,q=r.b
s=s[q]
x=t.go
w=r.a
x=x[w]
v=new Uint32Array(s*x)
u=q+1
r.b=u
if(u===t.id){r.b=0
r.a=w+1}return v},
$S:779}
A.aoQ.prototype={
$1(d){var x,w,v,u,t=this.b,s=t.bp(),r=t.bp()
t=this.a
if(!t.d.y.aA(s))throw C.f(C.aS("Invalid Component in SOS block"))
x=t.d.y.h(0,s)
x.toString
w=D.c.L(r,4)&15
v=r&15
u=t.z
if(w<u.length){u=u[w]
u.toString
x.w=u}t=t.y
if(v<t.length){t=t[v]
t.toString
x.x=t}return x},
$S:z+15}
A.av6.prototype={
$1(d){return d!==""},
$S:36}
A.aEi.prototype={
$2(d,e){return(d|e<<16)>>>0},
$S:780};(function installTearOffs(){var x=a._static_1,w=a._instance_1u,v=a._instance_2u,u=a.installStaticTearOff
x(A,"bvg","btU",16)
x(A,"bvf","bsz",17)
var t
w(t=A.Of.prototype,"gapD","ES",9)
w(t,"gavx","avy",10)
w(A.Og.prototype,"gazl","azm",13)
v(t=A.Yi.prototype,"gapM","apN",2)
v(t,"gapP","apQ",2)
v(t,"gapR","apS",2)
v(t,"gapG","apH",2)
v(t,"gapI","apJ",2)
x(A,"bxm","bpE",0)
x(A,"bxf","bpw",0)
x(A,"bxd","bpu",0)
x(A,"bxk","bpC",0)
x(A,"bxl","bpD",0)
x(A,"bxj","bpB",0)
x(A,"bxi","bpA",0)
x(A,"bxh","bpz",0)
x(A,"bxo","bpG",0)
x(A,"bxn","bpF",0)
x(A,"bxg","bpx",0)
x(A,"bxe","bpv",0)
x(A,"bxz","bpR",0)
x(A,"bxx","bpP",0)
x(A,"bxp","bpH",0)
x(A,"bxr","bpJ",0)
x(A,"bxq","bpI",0)
x(A,"bxs","bpK",0)
x(A,"bxA","bpS",0)
x(A,"bxy","bpQ",0)
x(A,"bxt","bpL",0)
x(A,"bxu","bpM",0)
x(A,"bxv","bpN",0)
x(A,"bxw","bpO",0)
w(A.Nl.prototype,"gaCu","aCv",4)
w(A.Y7.prototype,"gaN1","aN2",4)
u(A,"b3I",3,null,["$3"],["bpT"],1,0)
u(A,"bxB",3,null,["$3"],["bpU"],1,0)
u(A,"bxG",3,null,["$3"],["bpZ"],1,0)
u(A,"bxH",3,null,["$3"],["bq_"],1,0)
u(A,"bxI",3,null,["$3"],["bq0"],1,0)
u(A,"bxJ",3,null,["$3"],["bq1"],1,0)
u(A,"bxK",3,null,["$3"],["bq2"],1,0)
u(A,"bxL",3,null,["$3"],["bq3"],1,0)
u(A,"bxM",3,null,["$3"],["bq4"],1,0)
u(A,"bxN",3,null,["$3"],["bq5"],1,0)
u(A,"bxC",3,null,["$3"],["bpV"],1,0)
u(A,"bxD",3,null,["$3"],["bpW"],1,0)
u(A,"bxE",3,null,["$3"],["bpX"],1,0)
u(A,"bxF",3,null,["$3"],["bpY"],1,0)
u(A,"aek",1,null,["$4$filter$level$singleFrame","$1"],["bcP",function(d){return A.bcP(d,B.Gg,6,!1)}],18,0)
x(A,"bcU","bvs",19)
u(A,"bcV",1,null,["$2$singleFrame","$1"],["bcN",function(d){return A.bcN(d,!1)}],20,0)
u(A,"bxP",6,null,["$6"],["bqh"],3,0)
u(A,"bxQ",6,null,["$6"],["bqi"],3,0)
u(A,"bxO",6,null,["$6"],["bqg"],3,0)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.U9,C.fb)
w(C.S,[A.aoA,A.auc,A.aEZ,A.aim,A.kX,A.aNK,A.aUI,A.anG,A.aot,A.aEY,A.aF_,A.Zu,A.Ye,A.AA,A.Iu,A.jF,A.agn,A.ahB,A.ahC,A.zG,A.uO,A.anv,A.aEQ,A.qm,A.ag1,A.ul,A.ai9,A.ai8,A.Wy,A.akV,A.Wz,A.WA,A.akX,A.Hp,A.a85,A.HS,A.HT,A.X7,A.anQ,A.XK,A.Vj,A.vr,A.aoO,A.r2,A.aoP,A.DK,A.Yh,A.aoR,A.Yi,A.Kg,A.av4,A.Kr,A.avy,A.a_B,A.Ks,A.BH,A.a_A,A.kE,A.a2d,A.aD2,A.a2g,A.aD4,A.a2h,A.aD5,A.apN,A.aE5,A.Nk,A.aE6,A.aEb,A.aEf,A.aEh,A.Nj,A.aEg,A.aE7,A.xI,A.a2G,A.a2I,A.a2H,A.a2J,A.Nl,A.a2E,A.aEc,A.a2F,A.aEF,A.Nq,A.Xq,A.HY,A.a2Q,A.I6,A.hs,A.avA])
x(A.aoz,A.aoA)
x(A.aub,A.auc)
x(A.aWV,A.aEZ)
w(C.nR,[A.aYC,A.aYB,A.aYz,A.aYU,A.aYV,A.aKf,A.aKe,A.aK3,A.aK4,A.aK5,A.aK6,A.aK7,A.aK8,A.aK9,A.aKa,A.aKb,A.aKc,A.aYv,A.aKm,A.aKn,A.aKo,A.ag_,A.akY,A.aoQ,A.av6])
x(A.XQ,A.AA)
w(C.a5I,[A.h4,A.XS,A.uP,A.Ux,A.hj,A.A6,A.v5,A.ll,A.Ap,A.id,A.Bs,A.Ke,A.rr,A.Bt,A.rs,A.lD,A.it,A.xD,A.fw,A.kR,A.xJ,A.D4,A.anN])
w(A.agn,[A.Xl,A.a2K])
w(C.a4,[A.Vr,A.W4])
w(C.Gk,[A.ahD,A.aKl,A.aEi])
w(C.X,[A.Oe,A.uN])
w(C.Y,[A.Of,A.Og])
w(C.Gj,[A.aKd,A.aK2,A.aK1,A.aK0,A.aKg,A.aKh,A.aKk,A.aKj,A.aKp,A.aKq,A.aKi])
w(A.zG,[A.BB,A.KD])
w(A.uO,[A.Gx,A.Gw])
x(A.Vs,C.zJ)
w(A.ai9,[A.FI,A.akW,A.amN,A.XJ,A.IB,A.Kf,A.av5,A.avx,A.avz,A.aCW,A.aD3,A.a2P])
x(A.ais,A.FI)
w(C.Wg,[A.ag0,A.aEN,A.a_l])
x(A.aoD,A.akV)
w(A.aoD,[A.Y2,A.aoE,A.aoF,A.aoG,A.Y4])
x(A.Y3,A.Hp)
x(A.Y5,A.HT)
x(A.anO,A.ul)
x(A.anP,A.aEN)
w(A.vr,[A.vs,A.I5])
x(A.Y6,A.Kg)
x(A.aoH,A.av4)
x(A.wD,A.ai8)
w(A.a_B,[A.oT,A.hy])
x(A.Y7,A.Nl)
x(A.Y8,A.Nq)
x(A.Y9,A.a2Q)
x(A.atU,A.avA)})()
C.bb3(b.typeUniverse,JSON.parse('{"U9":{"fb":[],"b8":[]},"Zu":{"b8":[]},"Ye":{"b8":[]},"XQ":{"AA":["e4"]},"Iu":{"b8":[]},"Oe":{"X":[],"e":[]},"Vr":{"a4":[],"e":[]},"Of":{"Y":["Oe"]},"BB":{"zG":[]},"KD":{"zG":[]},"Gx":{"uO":[]},"Gw":{"uO":[]},"W4":{"a4":[],"e":[]},"Vs":{"ah":[]},"uN":{"X":[],"e":[]},"Og":{"Y":["uN"]},"Y3":{"Hp":[]},"Y5":{"HT":[]},"vs":{"vr":[]},"I5":{"vr":[]},"Y6":{"Kg":[]},"Y8":{"Nq":[]}}'))
C.bb2(b.typeUniverse,JSON.parse('{"AA":1,"jF":1,"a_B":1}'))
var y=(function rtii(){var x=C.al
return{n:x("Wy"),X:x("WA"),f:x("HY"),x:x("Xq"),Y:x("XK"),d:x("iS"),z:x("AA<@>"),u:x("h3"),Z:x("jF<@>"),_:x("jF<@>(ce{inputFormat:h4?})"),O:x("h4"),k:x("Iq"),R:x("p<@>"),h:x("A<Vj>"),q:x("A<zG>"),E:x("A<qm>"),Q:x("A<Wz>"),m:x("A<Hp>"),b:x("A<HT>"),A:x("A<HY>"),g:x("A<e4>"),M:x("A<P<P<P<o>>>>"),o:x("A<P<P<o>>>"),S:x("A<P<o>>"),v:x("A<dt>"),af:x("A<Kg>"),bV:x("A<Kr>"),s:x("A<z>"),cp:x("A<a2h>"),a:x("A<ce>"),cr:x("A<xI>"),F:x("A<a2F>"),J:x("A<Nq>"),G:x("A<e>"),bd:x("A<DK>"),t:x("A<o>"),T:x("A<vr?>"),cB:x("A<Yh?>"),bh:x("A<jZ?>"),e:x("A<ce?>"),y:x("A<~(hs)>"),c:x("r2"),bp:x("P<Iq>"),cm:x("P<Nj>"),K:x("P<xI>"),j:x("P<@>"),L:x("P<o>"),W:x("P<S?>"),w:x("ih"),as:x("be"),C:x("rv"),dc:x("BB"),aG:x("Kr"),a2:x("bA0"),ab:x("Ks"),aM:x("BH"),P:x("KD"),bT:x("y"),N:x("z"),aL:x("a2g"),ah:x("eB"),bk:x("jZ"),D:x("ce"),V:x("Nj"),bQ:x("a2G"),bl:x("a2H"),bt:x("a2J"),U:x("aN<z>"),bc:x("a85"),cR:x("ba<H?>"),i:x("L"),p:x("o"),aH:x("jF<@>?"),H:x("h4?"),r:x("Y1?"),l:x("P<vr?>?"),ac:x("ce?"),ak:x("Nk?"),B:x("xI?"),aZ:x("a2I?"),I:x("o?"),b9:x("~")}})();(function constants(){var x=a.makeConstList
B.mN=new A.Ux(0,"direct")
B.mO=new A.Ux(1,"alpha")
B.mP=new A.hj(0,"none")
B.jv=new A.hj(3,"bitfields")
B.mQ=new A.hj(6,"alphaBitfields")
B.OO=new A.qm("ID card",1.585185185185185,D.vp)
B.Tl=new C.aa(63108,"MaterialIcons",!1)
B.u6=new A.qm("Free",null,B.Tl)
B.a3L=x([B.OO,B.u6],y.E)
B.LN=B.a3L
B.Tn=new C.aa(63114,"MaterialIcons",!1)
B.OQ=new A.qm("Square",1,B.Tn)
B.Tm=new C.aa(63109,"MaterialIcons",!1)
B.OR=new A.qm("4:3",1.3333333333333333,B.Tm)
B.Tk=new C.aa(63103,"MaterialIcons",!1)
B.OP=new A.qm("16:9",1.7777777777777777,B.Tk)
B.a1A=x([B.u6,B.OQ,B.OR,B.OP],y.E)
B.LO=B.a1A
B.M9=new A.XQ()
B.anF=new A.aEY()
B.ta=new A.aF_()
B.eI=new A.aWV()
B.Or=new C.H(1,0.16470588235294117,0.16470588235294117,0.16470588235294117,D.i)
B.OS=new A.uP(1,"loading")
B.i3=new A.uP(2,"ready")
B.k3=new A.uP(3,"cropping")
B.k8=new A.W4(null)
B.QM=new C.a_(16,12,16,16)
B.RF=new A.v5(0,"red")
B.RG=new A.v5(1,"green")
B.RH=new A.v5(2,"blue")
B.RI=new A.v5(3,"alpha")
B.RJ=new A.v5(4,"other")
B.uI=new A.A6(0,"uint")
B.ow=new A.A6(1,"half")
B.ox=new A.A6(2,"float")
B.uJ=new A.ll(0,"none")
B.S8=new C.WZ(1,"page")
B.oF=new A.anN(1,"deflate")
B.ve=new A.Ap(2,"cur")
B.U6=new C.bJ(D.kL,null,null,null,null)
B.ik=new A.h4(0,"png")
B.UM=new A.id(0,"bmp")
B.kQ=new A.h4(1,"jpeg")
B.UN=new A.id(10,"tga")
B.UO=new A.id(11,"tiff")
B.UP=new A.id(12,"webp")
B.vY=new A.id(14,"invalid")
B.vZ=new A.h4(2,"webp")
B.UQ=new A.id(2,"exr")
B.kR=new A.h4(3,"bmp")
B.UR=new A.id(3,"gif")
B.kS=new A.h4(4,"ico")
B.US=new A.id(4,"ico")
B.UT=new A.id(5,"jpg")
B.UU=new A.id(6,"png")
B.UV=new A.id(7,"pnm")
B.UW=new A.id(8,"psd")
B.UX=new A.id(9,"pvr")
B.V0=new A.XS(0,"rectangle")
B.V1=new A.XS(1,"circle")
B.p1=x([0,2,8],y.t)
B.Wf=x([0,4,2,1],y.t)
B.So=new A.Ap(0,"invalid")
B.Sp=new A.Ap(1,"ico")
B.Wh=x([B.So,B.Sp,B.ve],C.al("A<Ap>"))
B.wh=x([0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0],y.t)
B.a8R=new A.Bs(0,"none")
B.Ge=new A.Bs(1,"background")
B.Gf=new A.Bs(2,"previous")
B.WD=x([B.a8R,B.Ge,B.Gf],C.al("A<Bs>"))
B.wj=x([292,260,226,226],y.t)
B.WG=x([0,1,2,3,4,5,6,7,8,10,12,14,16,20,24,28,32,40,48,56,64,80,96,112,128,160,192,224,0],y.t)
B.WI=x([2,3,7],y.t)
B.wk=x([3226,6412,200,168,38,38,134,134,100,100,100,100,68,68,68,68],y.t)
B.WK=x([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,3,7],y.t)
B.WU=x([3,3,11],y.t)
B.pg=x([128,128,128,128,128,128,128,128,128,128,128],y.t)
B.wo=x([B.pg,B.pg,B.pg],y.S)
B.Yu=x([253,136,254,255,228,219,128,128,128,128,128],y.t)
B.ZU=x([189,129,242,255,227,213,255,219,128,128,128],y.t)
B.a__=x([106,126,227,252,214,209,255,255,128,128,128],y.t)
B.a17=x([B.Yu,B.ZU,B.a__],y.S)
B.a1h=x([1,98,248,255,236,226,255,255,128,128,128],y.t)
B.Xf=x([181,133,238,254,221,234,255,154,128,128,128],y.t)
B.WZ=x([78,134,202,247,198,180,255,219,128,128,128],y.t)
B.a26=x([B.a1h,B.Xf,B.WZ],y.S)
B.Yk=x([1,185,249,255,243,255,128,128,128,128,128],y.t)
B.a1b=x([184,150,247,255,236,224,128,128,128,128,128],y.t)
B.a3c=x([77,110,216,255,236,230,128,128,128,128,128],y.t)
B.a0w=x([B.Yk,B.a1b,B.a3c],y.S)
B.a0H=x([1,101,251,255,241,255,128,128,128,128,128],y.t)
B.Ys=x([170,139,241,252,236,209,255,255,128,128,128],y.t)
B.a0P=x([37,116,196,243,228,255,255,255,128,128,128],y.t)
B.Y4=x([B.a0H,B.Ys,B.a0P],y.S)
B.a_h=x([1,204,254,255,245,255,128,128,128,128,128],y.t)
B.a3H=x([207,160,250,255,238,128,128,128,128,128,128],y.t)
B.a3F=x([102,103,231,255,211,171,128,128,128,128,128],y.t)
B.Z5=x([B.a_h,B.a3H,B.a3F],y.S)
B.XM=x([1,152,252,255,240,255,128,128,128,128,128],y.t)
B.a3N=x([177,135,243,255,234,225,128,128,128,128,128],y.t)
B.a0k=x([80,129,211,255,194,224,128,128,128,128,128],y.t)
B.a16=x([B.XM,B.a3N,B.a0k],y.S)
B.wv=x([1,1,255,128,128,128,128,128,128,128,128],y.t)
B.a1E=x([246,1,255,128,128,128,128,128,128,128,128],y.t)
B.a_Y=x([255,128,128,128,128,128,128,128,128,128,128],y.t)
B.a42=x([B.wv,B.a1E,B.a_Y],y.S)
B.YV=x([B.wo,B.a17,B.a26,B.a0w,B.Y4,B.Z5,B.a16,B.a42],y.o)
B.a3i=x([198,35,237,223,193,187,162,160,145,155,62],y.t)
B.Yt=x([131,45,198,221,172,176,220,157,252,221,1],y.t)
B.a3h=x([68,47,146,208,149,167,221,162,255,223,128],y.t)
B.a_z=x([B.a3i,B.Yt,B.a3h],y.S)
B.a28=x([1,149,241,255,221,224,255,255,128,128,128],y.t)
B.a2u=x([184,141,234,253,222,220,255,199,128,128,128],y.t)
B.a_S=x([81,99,181,242,176,190,249,202,255,255,128],y.t)
B.a2W=x([B.a28,B.a2u,B.a_S],y.S)
B.a2M=x([1,129,232,253,214,197,242,196,255,255,128],y.t)
B.a3z=x([99,121,210,250,201,198,255,202,128,128,128],y.t)
B.a18=x([23,91,163,242,170,187,247,210,255,255,128],y.t)
B.a0_=x([B.a2M,B.a3z,B.a18],y.S)
B.Zu=x([1,200,246,255,234,255,128,128,128,128,128],y.t)
B.a2J=x([109,178,241,255,231,245,255,255,128,128,128],y.t)
B.WF=x([44,130,201,253,205,192,255,255,128,128,128],y.t)
B.a32=x([B.Zu,B.a2J,B.WF],y.S)
B.Xv=x([1,132,239,251,219,209,255,165,128,128,128],y.t)
B.Wj=x([94,136,225,251,218,190,255,255,128,128,128],y.t)
B.a2O=x([22,100,174,245,186,161,255,199,128,128,128],y.t)
B.a0F=x([B.Xv,B.Wj,B.a2O],y.S)
B.a2t=x([1,182,249,255,232,235,128,128,128,128,128],y.t)
B.a1_=x([124,143,241,255,227,234,128,128,128,128,128],y.t)
B.ZQ=x([35,77,181,251,193,211,255,205,128,128,128],y.t)
B.a_2=x([B.a2t,B.a1_,B.ZQ],y.S)
B.a43=x([1,157,247,255,236,231,255,255,128,128,128],y.t)
B.YR=x([121,141,235,255,225,227,255,255,128,128,128],y.t)
B.a2K=x([45,99,188,251,195,217,255,224,128,128,128],y.t)
B.XZ=x([B.a43,B.YR,B.a2K],y.S)
B.Wk=x([1,1,251,255,213,255,128,128,128,128,128],y.t)
B.WN=x([203,1,248,255,255,128,128,128,128,128,128],y.t)
B.a2x=x([137,1,177,255,224,255,128,128,128,128,128],y.t)
B.XO=x([B.Wk,B.WN,B.a2x],y.S)
B.a2i=x([B.a_z,B.a2W,B.a0_,B.a32,B.a0F,B.a_2,B.XZ,B.XO],y.o)
B.Zd=x([253,9,248,251,207,208,255,192,128,128,128],y.t)
B.a1F=x([175,13,224,243,193,185,249,198,255,255,128],y.t)
B.a40=x([73,17,171,221,161,179,236,167,255,234,128],y.t)
B.a1r=x([B.Zd,B.a1F,B.a40],y.S)
B.a2e=x([1,95,247,253,212,183,255,255,128,128,128],y.t)
B.a07=x([239,90,244,250,211,209,255,255,128,128,128],y.t)
B.a3b=x([155,77,195,248,188,195,255,255,128,128,128],y.t)
B.a2s=x([B.a2e,B.a07,B.a3b],y.S)
B.a_k=x([1,24,239,251,218,219,255,205,128,128,128],y.t)
B.a2_=x([201,51,219,255,196,186,128,128,128,128,128],y.t)
B.a06=x([69,46,190,239,201,218,255,228,128,128,128],y.t)
B.a2b=x([B.a_k,B.a2_,B.a06],y.S)
B.ZX=x([1,191,251,255,255,128,128,128,128,128,128],y.t)
B.a0O=x([223,165,249,255,213,255,128,128,128,128,128],y.t)
B.a1e=x([141,124,248,255,255,128,128,128,128,128,128],y.t)
B.a2L=x([B.ZX,B.a0O,B.a1e],y.S)
B.a_C=x([1,16,248,255,255,128,128,128,128,128,128],y.t)
B.YP=x([190,36,230,255,236,255,128,128,128,128,128],y.t)
B.Yv=x([149,1,255,128,128,128,128,128,128,128,128],y.t)
B.Xw=x([B.a_C,B.YP,B.Yv],y.S)
B.a1a=x([1,226,255,128,128,128,128,128,128,128,128],y.t)
B.a1v=x([247,192,255,128,128,128,128,128,128,128,128],y.t)
B.a3a=x([240,128,255,128,128,128,128,128,128,128,128],y.t)
B.WQ=x([B.a1a,B.a1v,B.a3a],y.S)
B.a31=x([1,134,252,255,255,128,128,128,128,128,128],y.t)
B.a0Z=x([213,62,250,255,255,128,128,128,128,128,128],y.t)
B.a3K=x([55,93,255,128,128,128,128,128,128,128,128],y.t)
B.a19=x([B.a31,B.a0Z,B.a3K],y.S)
B.Yf=x([B.a1r,B.a2s,B.a2b,B.a2L,B.Xw,B.WQ,B.a19,B.wo],y.o)
B.a10=x([202,24,213,235,186,191,220,160,240,175,255],y.t)
B.Yr=x([126,38,182,232,169,184,228,174,255,187,128],y.t)
B.Xy=x([61,46,138,219,151,178,240,170,255,216,128],y.t)
B.a2o=x([B.a10,B.Yr,B.Xy],y.S)
B.a0j=x([1,112,230,250,199,191,247,159,255,255,128],y.t)
B.XW=x([166,109,228,252,211,215,255,174,128,128,128],y.t)
B.a0L=x([39,77,162,232,172,180,245,178,255,255,128],y.t)
B.a2k=x([B.a0j,B.XW,B.a0L],y.S)
B.a0r=x([1,52,220,246,198,199,249,220,255,255,128],y.t)
B.Z2=x([124,74,191,243,183,193,250,221,255,255,128],y.t)
B.ZP=x([24,71,130,219,154,170,243,182,255,255,128],y.t)
B.a2j=x([B.a0r,B.Z2,B.ZP],y.S)
B.ZN=x([1,182,225,249,219,240,255,224,128,128,128],y.t)
B.a3J=x([149,150,226,252,216,205,255,171,128,128,128],y.t)
B.a49=x([28,108,170,242,183,194,254,223,255,255,128],y.t)
B.a3s=x([B.ZN,B.a3J,B.a49],y.S)
B.a4a=x([1,81,230,252,204,203,255,192,128,128,128],y.t)
B.a2G=x([123,102,209,247,188,196,255,233,128,128,128],y.t)
B.a38=x([20,95,153,243,164,173,255,203,128,128,128],y.t)
B.a2H=x([B.a4a,B.a2G,B.a38],y.S)
B.a_N=x([1,222,248,255,216,213,128,128,128,128,128],y.t)
B.a0Y=x([168,175,246,252,235,205,255,255,128,128,128],y.t)
B.ZS=x([47,116,215,255,211,212,255,255,128,128,128],y.t)
B.YI=x([B.a_N,B.a0Y,B.ZS],y.S)
B.a_J=x([1,121,236,253,212,214,255,255,128,128,128],y.t)
B.a0s=x([141,84,213,252,201,202,255,219,128,128,128],y.t)
B.a1p=x([42,80,160,240,162,185,255,205,128,128,128],y.t)
B.a_6=x([B.a_J,B.a0s,B.a1p],y.S)
B.a3U=x([244,1,255,128,128,128,128,128,128,128,128],y.t)
B.Wg=x([238,1,255,128,128,128,128,128,128,128,128],y.t)
B.a1x=x([B.wv,B.a3U,B.Wg],y.S)
B.Wy=x([B.a2o,B.a2k,B.a2j,B.a3s,B.a2H,B.YI,B.a_6,B.a1x],y.o)
B.Xx=x([B.YV,B.a2i,B.Yf,B.Wy],y.M)
B.XB=x([511,1023,2047,4095],y.t)
B.Yx=x([8,8,4,2],y.t)
B.Wt=x([173,148,140],y.t)
B.Wu=x([176,155,140,135],y.t)
B.Wr=x([180,157,141,134,130],y.t)
B.WL=x([254,254,243,230,196,177,153,140,133,130,129],y.t)
B.Yz=x([B.Wt,B.Wu,B.Wr,B.WL],y.S)
B.YC=x([0,1,2,3,4,6,8,12,16,24,32,48,64,96,128,192,256,384,512,768,1024,1536,2048,3072,4096,6144,8192,12288,16384,24576],y.t)
B.YK=x([5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5],y.t)
B.YY=x([0,1,3,7,15,31,63,127,255,511,1023,2047,4095],y.t)
B.ws=x([0,1,2,3,4,4,5,5,6,6,6,6,7,7,7,7,8,8,8,8,8,8,8,8,9,9,9,9,9,9,9,9,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,15,0,0,16,17,18,18,19,19,20,20,20,20,21,21,21,21,22,22,22,22,22,22,22,22,23,23,23,23,23,23,23,23,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29,29],y.t)
B.Zm=x([280,256,256,256,40],y.t)
B.ww=x([62,62,30,30,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,3225,588,588,588,588,588,588,588,588,1680,1680,20499,22547,24595,26643,1776,1776,1808,1808,-24557,-22509,-20461,-18413,1904,1904,1936,1936,-16365,-14317,782,782,782,782,814,814,814,814,-12269,-10221,10257,10257,12305,12305,14353,14353,16403,18451,1712,1712,1744,1744,28691,30739,-32749,-30701,-28653,-26605,2061,2061,2061,2061,2061,2061,2061,2061,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,424,750,750,750,750,1616,1616,1648,1648,1424,1424,1456,1456,1488,1488,1520,1520,1840,1840,1872,1872,1968,1968,8209,8209,524,524,524,524,524,524,524,524,556,556,556,556,556,556,556,556,1552,1552,1584,1584,2000,2000,2032,2032,976,976,1008,1008,1040,1040,1072,1072,1296,1296,1328,1328,718,718,718,718,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,456,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,326,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,358,490,490,490,490,490,490,490,490,490,490,490,490,490,490,490,490,4113,4113,6161,6161,848,848,880,880,912,912,944,944,622,622,622,622,654,654,654,654,1104,1104,1136,1136,1168,1168,1200,1200,1232,1232,1264,1264,686,686,686,686,1360,1360,1392,1392,12,12,12,12,12,12,12,12,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390,390],y.t)
B.p6=x([4,5,6,7,8,9,10,10,11,12,13,14,15,16,17,17,18,19,20,20,21,21,22,22,23,23,24,25,25,26,27,28,29,30,31,32,33,34,35,36,37,37,38,39,40,41,42,43,44,45,46,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,76,77,78,79,80,81,82,83,84,85,86,87,88,89,91,93,95,96,98,100,101,102,104,106,108,110,112,114,116,118,122,124,126,128,130,132,134,136,138,140,143,145,148,151,154,157],y.t)
B.Zv=x([24,7,23,25,40,6,39,41,22,26,38,42,56,5,55,57,21,27,54,58,37,43,72,4,71,73,20,28,53,59,70,74,36,44,88,69,75,52,60,3,87,89,19,29,86,90,35,45,68,76,85,91,51,61,104,2,103,105,18,30,102,106,34,46,84,92,67,77,101,107,50,62,120,1,119,121,83,93,17,31,100,108,66,78,118,122,33,47,117,123,49,63,99,109,82,94,0,116,124,65,79,16,32,98,110,48,115,125,81,95,64,114,126,97,111,80,113,127,96,112],y.t)
B.p7=x([4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,60,62,64,66,68,70,72,74,76,78,80,82,84,86,88,90,92,94,96,98,100,102,104,106,108,110,112,114,116,119,122,125,128,131,134,137,140,143,146,149,152,155,158,161,164,167,170,173,177,181,185,189,193,197,201,205,209,213,217,221,225,229,234,239,245,249,254,259,264,269,274,279,284],y.t)
B.wx=x([0,1,2,3,4,5,6,7,8,8,9,9,10,10,11,11,12,12,12,12,13,13,13,13,14,14,14,14,15,15,15,15,16,16,16,16,16,16,16,16,17,17,17,17,17,17,17,17,18,18,18,18,18,18,18,18,19,19,19,19,19,19,19,19,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,21,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,23,23,23,23,23,23,23,23,23,23,23,23,23,23,23,23,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,25,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,27,28],y.t)
B.ZJ=x([B.uI,B.ow,B.ox],C.al("A<A6>"))
B.l_=x([0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13],y.t)
B.l0=x([12,8,140,8,76,8,204,8,44,8,172,8,108,8,236,8,28,8,156,8,92,8,220,8,60,8,188,8,124,8,252,8,2,8,130,8,66,8,194,8,34,8,162,8,98,8,226,8,18,8,146,8,82,8,210,8,50,8,178,8,114,8,242,8,10,8,138,8,74,8,202,8,42,8,170,8,106,8,234,8,26,8,154,8,90,8,218,8,58,8,186,8,122,8,250,8,6,8,134,8,70,8,198,8,38,8,166,8,102,8,230,8,22,8,150,8,86,8,214,8,54,8,182,8,118,8,246,8,14,8,142,8,78,8,206,8,46,8,174,8,110,8,238,8,30,8,158,8,94,8,222,8,62,8,190,8,126,8,254,8,1,8,129,8,65,8,193,8,33,8,161,8,97,8,225,8,17,8,145,8,81,8,209,8,49,8,177,8,113,8,241,8,9,8,137,8,73,8,201,8,41,8,169,8,105,8,233,8,25,8,153,8,89,8,217,8,57,8,185,8,121,8,249,8,5,8,133,8,69,8,197,8,37,8,165,8,101,8,229,8,21,8,149,8,85,8,213,8,53,8,181,8,117,8,245,8,13,8,141,8,77,8,205,8,45,8,173,8,109,8,237,8,29,8,157,8,93,8,221,8,61,8,189,8,125,8,253,8,19,9,275,9,147,9,403,9,83,9,339,9,211,9,467,9,51,9,307,9,179,9,435,9,115,9,371,9,243,9,499,9,11,9,267,9,139,9,395,9,75,9,331,9,203,9,459,9,43,9,299,9,171,9,427,9,107,9,363,9,235,9,491,9,27,9,283,9,155,9,411,9,91,9,347,9,219,9,475,9,59,9,315,9,187,9,443,9,123,9,379,9,251,9,507,9,7,9,263,9,135,9,391,9,71,9,327,9,199,9,455,9,39,9,295,9,167,9,423,9,103,9,359,9,231,9,487,9,23,9,279,9,151,9,407,9,87,9,343,9,215,9,471,9,55,9,311,9,183,9,439,9,119,9,375,9,247,9,503,9,15,9,271,9,143,9,399,9,79,9,335,9,207,9,463,9,47,9,303,9,175,9,431,9,111,9,367,9,239,9,495,9,31,9,287,9,159,9,415,9,95,9,351,9,223,9,479,9,63,9,319,9,191,9,447,9,127,9,383,9,255,9,511,9,0,7,64,7,32,7,96,7,16,7,80,7,48,7,112,7,8,7,72,7,40,7,104,7,24,7,88,7,56,7,120,7,4,7,68,7,36,7,100,7,20,7,84,7,52,7,116,7,3,8,131,8,67,8,195,8,35,8,163,8,99,8,227,8],y.t)
B.wy=x([A.bxt(),A.bxl(),A.bxA(),A.bxy(),A.bxv(),A.bxu(),A.bxw()],y.y)
B.wz=x([0,5,16,5,8,5,24,5,4,5,20,5,12,5,28,5,2,5,18,5,10,5,26,5,6,5,22,5,14,5,30,5,1,5,17,5,9,5,25,5,5,5,21,5,13,5,29,5,3,5,19,5,11,5,27,5,7,5,23,5],y.t)
B.qZ=new A.fw(0,"whiteIsZero")
B.ajM=new A.fw(1,"blackIsZero")
B.ajT=new A.fw(2,"rgb")
B.r0=new A.fw(3,"palette")
B.ajU=new A.fw(4,"transparencyMask")
B.IL=new A.fw(5,"cmyk")
B.ajV=new A.fw(6,"yCbCr")
B.ajW=new A.fw(7,"reserved7")
B.ajX=new A.fw(8,"cieLab")
B.ajY=new A.fw(9,"iccLab")
B.ajN=new A.fw(10,"ituLab")
B.ajO=new A.fw(11,"logL")
B.ajP=new A.fw(12,"logLuv")
B.ajQ=new A.fw(13,"colorFilterArray")
B.ajR=new A.fw(14,"linearRaw")
B.ajS=new A.fw(15,"depth")
B.r_=new A.fw(16,"unknown")
B.a_m=x([B.qZ,B.ajM,B.ajT,B.r0,B.ajU,B.IL,B.ajV,B.ajW,B.ajX,B.ajY,B.ajN,B.ajO,B.ajP,B.ajQ,B.ajR,B.ajS,B.r_],C.al("A<fw>"))
B.Gc=new A.Ke(0,"source")
B.Gd=new A.Ke(1,"over")
B.a_E=x([B.Gc,B.Gd],C.al("A<Ke>"))
B.ajE=new A.xD(0,"invalid")
B.IJ=new A.xD(1,"uint")
B.as=new A.xD(2,"int")
B.ja=new A.xD(3,"float")
B.a_H=x([B.ajE,B.IJ,B.as,B.ja],C.al("A<xD>"))
B.a_L=x([17,18,0,1,2,3,4,5,16,6,7,8,9,10,11,12,13,14,15],y.t)
B.wH=x([-0.0,1,-1,2,-2,3,4,6,-3,5,-4,-5,-6,7,-7,8,-8,-9],y.t)
B.a05=x([0,1,4,8,5,2,3,6,9,12,13,10,7,11,14,15],y.t)
B.RK=new A.ll(1,"rle")
B.RL=new A.ll(2,"zips")
B.RM=new A.ll(3,"zip")
B.RN=new A.ll(4,"piz")
B.RO=new A.ll(5,"pxr24")
B.RP=new A.ll(6,"b44")
B.RQ=new A.ll(7,"b44a")
B.a08=x([B.uJ,B.RK,B.RL,B.RM,B.RN,B.RO,B.RP,B.RQ],C.al("A<ll>"))
B.a1l=x([231,120,48,89,115,113,120,152,112],y.t)
B.Wz=x([152,179,64,126,170,118,46,70,95],y.t)
B.a04=x([175,69,143,80,85,82,72,155,103],y.t)
B.Xn=x([56,58,10,171,218,189,17,13,152],y.t)
B.a0I=x([114,26,17,163,44,195,21,10,173],y.t)
B.a0W=x([121,24,80,195,26,62,44,64,85],y.t)
B.a0D=x([144,71,10,38,171,213,144,34,26],y.t)
B.a2Q=x([170,46,55,19,136,160,33,206,71],y.t)
B.Zw=x([63,20,8,114,114,208,12,9,226],y.t)
B.a_j=x([81,40,11,96,182,84,29,16,36],y.t)
B.Wl=x([B.a1l,B.Wz,B.a04,B.Xn,B.a0I,B.a0W,B.a0D,B.a2Q,B.Zw,B.a_j],y.S)
B.YO=x([134,183,89,137,98,101,106,165,148],y.t)
B.a2A=x([72,187,100,130,157,111,32,75,80],y.t)
B.a14=x([66,102,167,99,74,62,40,234,128],y.t)
B.WP=x([41,53,9,178,241,141,26,8,107],y.t)
B.a_d=x([74,43,26,146,73,166,49,23,157],y.t)
B.ZG=x([65,38,105,160,51,52,31,115,128],y.t)
B.ZK=x([104,79,12,27,217,255,87,17,7],y.t)
B.a02=x([87,68,71,44,114,51,15,186,23],y.t)
B.a2m=x([47,41,14,110,182,183,21,17,194],y.t)
B.a1D=x([66,45,25,102,197,189,23,18,22],y.t)
B.a39=x([B.YO,B.a2A,B.a14,B.WP,B.a_d,B.ZG,B.ZK,B.a02,B.a2m,B.a1D],y.S)
B.a1k=x([88,88,147,150,42,46,45,196,205],y.t)
B.a0M=x([43,97,183,117,85,38,35,179,61],y.t)
B.ZR=x([39,53,200,87,26,21,43,232,171],y.t)
B.a_W=x([56,34,51,104,114,102,29,93,77],y.t)
B.a0z=x([39,28,85,171,58,165,90,98,64],y.t)
B.ZC=x([34,22,116,206,23,34,43,166,73],y.t)
B.Wm=x([107,54,32,26,51,1,81,43,31],y.t)
B.a2T=x([68,25,106,22,64,171,36,225,114],y.t)
B.YN=x([34,19,21,102,132,188,16,76,124],y.t)
B.a3o=x([62,18,78,95,85,57,50,48,51],y.t)
B.Za=x([B.a1k,B.a0M,B.ZR,B.a_W,B.a0z,B.ZC,B.Wm,B.a2T,B.YN,B.a3o],y.S)
B.a0t=x([193,101,35,159,215,111,89,46,111],y.t)
B.Ye=x([60,148,31,172,219,228,21,18,111],y.t)
B.Xu=x([112,113,77,85,179,255,38,120,114],y.t)
B.a3k=x([40,42,1,196,245,209,10,25,109],y.t)
B.a_F=x([88,43,29,140,166,213,37,43,154],y.t)
B.ZE=x([61,63,30,155,67,45,68,1,209],y.t)
B.ZZ=x([100,80,8,43,154,1,51,26,71],y.t)
B.WS=x([142,78,78,16,255,128,34,197,171],y.t)
B.a0i=x([41,40,5,102,211,183,4,1,221],y.t)
B.Zi=x([51,50,17,168,209,192,23,25,82],y.t)
B.Z7=x([B.a0t,B.Ye,B.Xu,B.a3k,B.a_F,B.ZE,B.ZZ,B.WS,B.a0i,B.Zi],y.S)
B.ZO=x([138,31,36,171,27,166,38,44,229],y.t)
B.Z3=x([67,87,58,169,82,115,26,59,179],y.t)
B.a25=x([63,59,90,180,59,166,93,73,154],y.t)
B.a35=x([40,40,21,116,143,209,34,39,175],y.t)
B.WX=x([47,15,16,183,34,223,49,45,183],y.t)
B.Yq=x([46,17,33,183,6,98,15,32,183],y.t)
B.a4b=x([57,46,22,24,128,1,54,17,37],y.t)
B.a_1=x([65,32,73,115,28,128,23,128,205],y.t)
B.a13=x([40,3,9,115,51,192,18,6,223],y.t)
B.a_a=x([87,37,9,115,59,77,64,21,47],y.t)
B.a0h=x([B.ZO,B.Z3,B.a25,B.a35,B.WX,B.Yq,B.a4b,B.a_1,B.a13,B.a_a],y.S)
B.a3T=x([104,55,44,218,9,54,53,130,226],y.t)
B.XV=x([64,90,70,205,40,41,23,26,57],y.t)
B.a24=x([54,57,112,184,5,41,38,166,213],y.t)
B.ZD=x([30,34,26,133,152,116,10,32,134],y.t)
B.a1s=x([39,19,53,221,26,114,32,73,255],y.t)
B.Zg=x([31,9,65,234,2,15,1,118,73],y.t)
B.a0f=x([75,32,12,51,192,255,160,43,51],y.t)
B.ZF=x([88,31,35,67,102,85,55,186,85],y.t)
B.a_q=x([56,21,23,111,59,205,45,37,192],y.t)
B.a_x=x([55,38,70,124,73,102,1,34,98],y.t)
B.a3Z=x([B.a3T,B.XV,B.a24,B.ZD,B.a1s,B.Zg,B.a0f,B.ZF,B.a_q,B.a_x],y.S)
B.a_p=x([125,98,42,88,104,85,117,175,82],y.t)
B.ZI=x([95,84,53,89,128,100,113,101,45],y.t)
B.a0R=x([75,79,123,47,51,128,81,171,1],y.t)
B.XR=x([57,17,5,71,102,57,53,41,49],y.t)
B.a1Z=x([38,33,13,121,57,73,26,1,85],y.t)
B.a3I=x([41,10,67,138,77,110,90,47,114],y.t)
B.a09=x([115,21,2,10,102,255,166,23,6],y.t)
B.YQ=x([101,29,16,10,85,128,101,196,26],y.t)
B.ZW=x([57,18,10,102,102,213,34,20,43],y.t)
B.a_D=x([117,20,15,36,163,128,68,1,26],y.t)
B.a01=x([B.a_p,B.ZI,B.a0R,B.XR,B.a1Z,B.a3I,B.a09,B.YQ,B.ZW,B.a_D],y.S)
B.a_7=x([102,61,71,37,34,53,31,243,192],y.t)
B.a3C=x([69,60,71,38,73,119,28,222,37],y.t)
B.a_b=x([68,45,128,34,1,47,11,245,171],y.t)
B.Wq=x([62,17,19,70,146,85,55,62,70],y.t)
B.a46=x([37,43,37,154,100,163,85,160,1],y.t)
B.a3u=x([63,9,92,136,28,64,32,201,85],y.t)
B.a2F=x([75,15,9,9,64,255,184,119,16],y.t)
B.Z0=x([86,6,28,5,64,255,25,248,1],y.t)
B.a1z=x([56,8,17,132,137,255,55,116,128],y.t)
B.XD=x([58,15,20,82,135,57,26,121,40],y.t)
B.a0C=x([B.a_7,B.a3C,B.a_b,B.Wq,B.a46,B.a3u,B.a2F,B.Z0,B.a1z,B.XD],y.S)
B.a0U=x([164,50,31,137,154,133,25,35,218],y.t)
B.Z_=x([51,103,44,131,131,123,31,6,158],y.t)
B.a3r=x([86,40,64,135,148,224,45,183,128],y.t)
B.a03=x([22,26,17,131,240,154,14,1,209],y.t)
B.Yi=x([45,16,21,91,64,222,7,1,197],y.t)
B.a36=x([56,21,39,155,60,138,23,102,213],y.t)
B.a3W=x([83,12,13,54,192,255,68,47,28],y.t)
B.a15=x([85,26,85,85,128,128,32,146,171],y.t)
B.a_Z=x([18,11,7,63,144,171,4,4,246],y.t)
B.Zb=x([35,27,10,146,174,171,12,26,128],y.t)
B.a_O=x([B.a0U,B.Z_,B.a3r,B.a03,B.Yi,B.a36,B.a3W,B.a15,B.a_Z,B.Zb],y.S)
B.a2h=x([190,80,35,99,180,80,126,54,45],y.t)
B.a2P=x([85,126,47,87,176,51,41,20,32],y.t)
B.a20=x([101,75,128,139,118,146,116,128,85],y.t)
B.a2y=x([56,41,15,176,236,85,37,9,62],y.t)
B.XL=x([71,30,17,119,118,255,17,18,138],y.t)
B.a0B=x([101,38,60,138,55,70,43,26,142],y.t)
B.a_U=x([146,36,19,30,171,255,97,27,20],y.t)
B.a1i=x([138,45,61,62,219,1,81,188,64],y.t)
B.a3l=x([32,41,20,117,151,142,20,21,163],y.t)
B.a2R=x([112,19,12,61,195,128,48,4,24],y.t)
B.a2a=x([B.a2h,B.a2P,B.a20,B.a2y,B.XL,B.a0B,B.a_U,B.a1i,B.a3l,B.a2R],y.S)
B.a0g=x([B.Wl,B.a39,B.Za,B.Z7,B.a0h,B.a3Z,B.a01,B.a0C,B.a_O,B.a2a],y.o)
B.m2=new A.it(0,"none")
B.es=new A.it(1,"palette")
B.IF=new A.it(2,"rgb")
B.ajv=new A.it(3,"gray")
B.ajw=new A.it(4,"reserved4")
B.ajx=new A.it(5,"reserved5")
B.ajy=new A.it(6,"reserved6")
B.ajz=new A.it(7,"reserved7")
B.ajA=new A.it(8,"reserved8")
B.et=new A.it(9,"paletteRle")
B.IE=new A.it(10,"rgbRle")
B.aju=new A.it(11,"grayRle")
B.a0l=x([B.m2,B.es,B.IF,B.ajv,B.ajw,B.ajx,B.ajy,B.ajz,B.ajA,B.et,B.IE,B.aju],C.al("A<it>"))
B.a0Q=x([A.bxd(),A.bxk(),A.bxm(),A.bxf(),A.bxi(),A.bxo(),A.bxh(),A.bxn(),A.bxe(),A.bxg()],y.y)
B.p4=x([8,0,8,0],y.t)
B.XT=x([5,3,5,3],y.t)
B.WV=x([3,5,3,5],y.t)
B.wf=x([0,8,0,8],y.t)
B.wl=x([4,4,4,4],y.t)
B.Xs=x([4,4,0,0],y.t)
B.wJ=x([B.p4,B.XT,B.WV,B.wf,B.p4,B.wl,B.Xs,B.wf],y.S)
B.wK=x([80,88,23,71,30,30,62,62,4,4,4,4,4,4,4,4,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,11,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,51,51,51,51,51,51,51,51,51,51,51,51,51,51,51,51,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41,41],y.t)
B.l1=x([0,1,4,5,16,17,20,21,64,65,68,69,80,81,84,85,256,257,260,261,272,273,276,277,320,321,324,325,336,337,340,341,1024,1025,1028,1029,1040,1041,1044,1045,1088,1089,1092,1093,1104,1105,1108,1109,1280,1281,1284,1285,1296,1297,1300,1301,1344,1345,1348,1349,1360,1361,1364,1365,4096,4097,4100,4101,4112,4113,4116,4117,4160,4161,4164,4165,4176,4177,4180,4181,4352,4353,4356,4357,4368,4369,4372,4373,4416,4417,4420,4421,4432,4433,4436,4437,5120,5121,5124,5125,5136,5137,5140,5141,5184,5185,5188,5189,5200,5201,5204,5205,5376,5377,5380,5381,5392,5393,5396,5397,5440,5441,5444,5445,5456,5457,5460,5461,16384,16385,16388,16389,16400,16401,16404,16405,16448,16449,16452,16453,16464,16465,16468,16469,16640,16641,16644,16645,16656,16657,16660,16661,16704,16705,16708,16709,16720,16721,16724,16725,17408,17409,17412,17413,17424,17425,17428,17429,17472,17473,17476,17477,17488,17489,17492,17493,17664,17665,17668,17669,17680,17681,17684,17685,17728,17729,17732,17733,17744,17745,17748,17749,20480,20481,20484,20485,20496,20497,20500,20501,20544,20545,20548,20549,20560,20561,20564,20565,20736,20737,20740,20741,20752,20753,20756,20757,20800,20801,20804,20805,20816,20817,20820,20821,21504,21505,21508,21509,21520,21521,21524,21525,21568,21569,21572,21573,21584,21585,21588,21589,21760,21761,21764,21765,21776,21777,21780,21781,21824,21825,21828,21829,21840,21841,21844,21845],y.t)
B.wL=x([127,127,191,127,159,191,223,127,143,159,175,191,207,223,239,127,135,143,151,159,167,175,183,191,199,207,215,223,231,239,247,127,131,135,139,143,147,151,155,159,163,167,171,175,179,183,187,191,195,199,203,207,211,215,219,223,227,231,235,239,243,247,251,127,129,131,133,135,137,139,141,143,145,147,149,151,153,155,157,159,161,163,165,167,169,171,173,175,177,179,181,183,185,187,189,191,193,195,197,199,201,203,205,207,209,211,213,215,217,219,221,223,225,227,229,231,233,235,237,239,241,243,245,247,249,251,253,127],y.t)
B.wM=x([7,6,6,5,5,5,5,4,4,4,4,4,4,4,4,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0],y.t)
B.l2=x([28679,28679,31752,-32759,-31735,-30711,-29687,-28663,29703,29703,30727,30727,-27639,-26615,-25591,-24567],y.t)
B.wN=x([6430,6400,6400,6400,3225,3225,3225,3225,944,944,944,944,976,976,976,976,1456,1456,1456,1456,1488,1488,1488,1488,718,718,718,718,718,718,718,718,750,750,750,750,750,750,750,750,1520,1520,1520,1520,1552,1552,1552,1552,428,428,428,428,428,428,428,428,428,428,428,428,428,428,428,428,654,654,654,654,654,654,654,654,1072,1072,1072,1072,1104,1104,1104,1104,1136,1136,1136,1136,1168,1168,1168,1168,1200,1200,1200,1200,1232,1232,1232,1232,622,622,622,622,622,622,622,622,1008,1008,1008,1008,1040,1040,1040,1040,44,44,44,44,44,44,44,44,44,44,44,44,44,44,44,44,396,396,396,396,396,396,396,396,396,396,396,396,396,396,396,396,1712,1712,1712,1712,1744,1744,1744,1744,846,846,846,846,846,846,846,846,1264,1264,1264,1264,1296,1296,1296,1296,1328,1328,1328,1328,1360,1360,1360,1360,1392,1392,1392,1392,1424,1424,1424,1424,686,686,686,686,686,686,686,686,910,910,910,910,910,910,910,910,1968,1968,1968,1968,2000,2000,2000,2000,2032,2032,2032,2032,16,16,16,16,10257,10257,10257,10257,12305,12305,12305,12305,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,330,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,362,878,878,878,878,878,878,878,878,1904,1904,1904,1904,1936,1936,1936,1936,-18413,-18413,-16365,-16365,-14317,-14317,-10221,-10221,590,590,590,590,590,590,590,590,782,782,782,782,782,782,782,782,1584,1584,1584,1584,1616,1616,1616,1616,1648,1648,1648,1648,1680,1680,1680,1680,814,814,814,814,814,814,814,814,1776,1776,1776,1776,1808,1808,1808,1808,1840,1840,1840,1840,1872,1872,1872,1872,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,6157,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,-12275,14353,14353,14353,14353,16401,16401,16401,16401,22547,22547,24595,24595,20497,20497,20497,20497,18449,18449,18449,18449,26643,26643,28691,28691,30739,30739,-32749,-32749,-30701,-30701,-28653,-28653,-26605,-26605,-24557,-24557,-22509,-22509,-20461,-20461,8207,8207,8207,8207,8207,8207,8207,8207,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,72,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,104,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,4107,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,266,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,298,524,524,524,524,524,524,524,524,524,524,524,524,524,524,524,524,556,556,556,556,556,556,556,556,556,556,556,556,556,556,556,556,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,136,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,168,460,460,460,460,460,460,460,460,460,460,460,460,460,460,460,460,492,492,492,492,492,492,492,492,492,492,492,492,492,492,492,492,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,2059,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,200,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232,232],y.t)
B.wU=x([0,1,2,3,6,4,5,6,6,6,6,6,6,6,6,7,0],y.t)
B.a8S=new A.rr(0,"none")
B.a8T=new A.rr(1,"sub")
B.a8U=new A.rr(2,"up")
B.a8V=new A.rr(3,"average")
B.a8W=new A.rr(4,"paeth")
B.wV=x([B.a8S,B.a8T,B.a8U,B.a8V,B.a8W],C.al("A<rr>"))
B.dR=x([0,1996959894,3993919788,2567524794,124634137,1886057615,3915621685,2657392035,249268274,2044508324,3772115230,2547177864,162941995,2125561021,3887607047,2428444049,498536548,1789927666,4089016648,2227061214,450548861,1843258603,4107580753,2211677639,325883990,1684777152,4251122042,2321926636,335633487,1661365465,4195302755,2366115317,997073096,1281953886,3579855332,2724688242,1006888145,1258607687,3524101629,2768942443,901097722,1119000684,3686517206,2898065728,853044451,1172266101,3705015759,2882616665,651767980,1373503546,3369554304,3218104598,565507253,1454621731,3485111705,3099436303,671266974,1594198024,3322730930,2970347812,795835527,1483230225,3244367275,3060149565,1994146192,31158534,2563907772,4023717930,1907459465,112637215,2680153253,3904427059,2013776290,251722036,2517215374,3775830040,2137656763,141376813,2439277719,3865271297,1802195444,476864866,2238001368,4066508878,1812370925,453092731,2181625025,4111451223,1706088902,314042704,2344532202,4240017532,1658658271,366619977,2362670323,4224994405,1303535960,984961486,2747007092,3569037538,1256170817,1037604311,2765210733,3554079995,1131014506,879679996,2909243462,3663771856,1141124467,855842277,2852801631,3708648649,1342533948,654459306,3188396048,3373015174,1466479909,544179635,3110523913,3462522015,1591671054,702138776,2966460450,3352799412,1504918807,783551873,3082640443,3233442989,3988292384,2596254646,62317068,1957810842,3939845945,2647816111,81470997,1943803523,3814918930,2489596804,225274430,2053790376,3826175755,2466906013,167816743,2097651377,4027552580,2265490386,503444072,1762050814,4150417245,2154129355,426522225,1852507879,4275313526,2312317920,282753626,1742555852,4189708143,2394877945,397917763,1622183637,3604390888,2714866558,953729732,1340076626,3518719985,2797360999,1068828381,1219638859,3624741850,2936675148,906185462,1090812512,3747672003,2825379669,829329135,1181335161,3412177804,3160834842,628085408,1382605366,3423369109,3138078467,570562233,1426400815,3317316542,2998733608,733239954,1555261956,3268935591,3050360625,752459403,1541320221,2607071920,3965973030,1969922972,40735498,2617837225,3943577151,1913087877,83908371,2512341634,3803740692,2075208622,213261112,2463272603,3855990285,2094854071,198958881,2262029012,4057260610,1759359992,534414190,2176718541,4139329115,1873836001,414664567,2282248934,4279200368,1711684554,285281116,2405801727,4167216745,1634467795,376229701,2685067896,3608007406,1308918612,956543938,2808555105,3495958263,1231636301,1047427035,2932959818,3654703836,1088359270,936918e3,2847714899,3736837829,1202900863,817233897,3183342108,3401237130,1404277552,615818150,3134207493,3453421203,1423857449,601450431,3009837614,3294710456,1567103746,711928724,3020668471,3272380065,1510334235,755167117],y.t)
B.ip=x([0,1,3,7,15,31,63,127,255],y.t)
B.ph=x([16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15],y.t)
B.cO=x([255,255,255,255,255,255,255,255,255,255,255],y.t)
B.h3=x([B.cO,B.cO,B.cO],y.S)
B.a_V=x([176,246,255,255,255,255,255,255,255,255,255],y.t)
B.a3M=x([223,241,252,255,255,255,255,255,255,255,255],y.t)
B.YG=x([249,253,253,255,255,255,255,255,255,255,255],y.t)
B.a0e=x([B.a_V,B.a3M,B.YG],y.S)
B.a_l=x([255,244,252,255,255,255,255,255,255,255,255],y.t)
B.a_4=x([234,254,254,255,255,255,255,255,255,255,255],y.t)
B.wZ=x([253,255,255,255,255,255,255,255,255,255,255],y.t)
B.YX=x([B.a_l,B.a_4,B.wZ],y.S)
B.a3q=x([255,246,254,255,255,255,255,255,255,255,255],y.t)
B.a1u=x([239,253,254,255,255,255,255,255,255,255,255],y.t)
B.wW=x([254,255,254,255,255,255,255,255,255,255,255],y.t)
B.a2C=x([B.a3q,B.a1u,B.wW],y.S)
B.wA=x([255,248,254,255,255,255,255,255,255,255,255],y.t)
B.Zr=x([251,255,254,255,255,255,255,255,255,255,255],y.t)
B.a0V=x([B.wA,B.Zr,B.cO],y.S)
B.p3=x([255,253,254,255,255,255,255,255,255,255,255],y.t)
B.a0T=x([251,254,254,255,255,255,255,255,255,255,255],y.t)
B.Zz=x([B.p3,B.a0T,B.wW],y.S)
B.Xl=x([255,254,253,255,254,255,255,255,255,255,255],y.t)
B.a_g=x([250,255,254,255,254,255,255,255,255,255,255],y.t)
B.l4=x([254,255,255,255,255,255,255,255,255,255,255],y.t)
B.a_G=x([B.Xl,B.a_g,B.l4],y.S)
B.ZV=x([B.h3,B.a0e,B.YX,B.a2C,B.a0V,B.Zz,B.a_G,B.h3],y.o)
B.Wx=x([217,255,255,255,255,255,255,255,255,255,255],y.t)
B.a_R=x([225,252,241,253,255,255,254,255,255,255,255],y.t)
B.a23=x([234,250,241,250,253,255,253,254,255,255,255],y.t)
B.a2S=x([B.Wx,B.a_R,B.a23],y.S)
B.pl=x([255,254,255,255,255,255,255,255,255,255,255],y.t)
B.YJ=x([223,254,254,255,255,255,255,255,255,255,255],y.t)
B.Yj=x([238,253,254,254,255,255,255,255,255,255,255],y.t)
B.a1q=x([B.pl,B.YJ,B.Yj],y.S)
B.a_9=x([249,254,255,255,255,255,255,255,255,255,255],y.t)
B.a3n=x([B.wA,B.a_9,B.cO],y.S)
B.a2V=x([255,253,255,255,255,255,255,255,255,255,255],y.t)
B.a0S=x([247,254,255,255,255,255,255,255,255,255,255],y.t)
B.a0G=x([B.a2V,B.a0S,B.cO],y.S)
B.Yd=x([252,255,255,255,255,255,255,255,255,255,255],y.t)
B.WR=x([B.p3,B.Yd,B.cO],y.S)
B.x_=x([255,254,254,255,255,255,255,255,255,255,255],y.t)
B.Yh=x([B.x_,B.wZ,B.cO],y.S)
B.a1o=x([255,254,253,255,255,255,255,255,255,255,255],y.t)
B.wE=x([250,255,255,255,255,255,255,255,255,255,255],y.t)
B.Yb=x([B.a1o,B.wE,B.l4],y.S)
B.Xo=x([B.a2S,B.a1q,B.a3n,B.a0G,B.WR,B.Yh,B.Yb,B.h3],y.o)
B.a2c=x([186,251,250,255,255,255,255,255,255,255,255],y.t)
B.Zj=x([234,251,244,254,255,255,255,255,255,255,255],y.t)
B.a2E=x([251,251,243,253,254,255,254,255,255,255,255],y.t)
B.Zx=x([B.a2c,B.Zj,B.a2E],y.S)
B.Zt=x([236,253,254,255,255,255,255,255,255,255,255],y.t)
B.a1n=x([251,253,253,254,254,255,255,255,255,255,255],y.t)
B.a_y=x([B.p3,B.Zt,B.a1n],y.S)
B.a2g=x([254,254,254,255,255,255,255,255,255,255,255],y.t)
B.Zp=x([B.x_,B.a2g,B.cO],y.S)
B.a2I=x([254,254,255,255,255,255,255,255,255,255,255],y.t)
B.Zs=x([B.pl,B.a2I,B.l4],y.S)
B.x0=x([B.cO,B.l4,B.cO],y.S)
B.Xm=x([B.Zx,B.a_y,B.Zp,B.Zs,B.x0,B.h3,B.h3,B.h3],y.o)
B.a_f=x([248,255,255,255,255,255,255,255,255,255,255],y.t)
B.ZH=x([250,254,252,254,255,255,255,255,255,255,255],y.t)
B.Zh=x([248,254,249,253,255,255,255,255,255,255,255],y.t)
B.a_A=x([B.a_f,B.ZH,B.Zh],y.S)
B.X_=x([255,253,253,255,255,255,255,255,255,255,255],y.t)
B.a30=x([246,253,253,255,255,255,255,255,255,255,255],y.t)
B.Zy=x([252,254,251,254,254,255,255,255,255,255,255],y.t)
B.a3_=x([B.X_,B.a30,B.Zy],y.S)
B.a44=x([255,254,252,255,255,255,255,255,255,255,255],y.t)
B.Zf=x([248,254,253,255,255,255,255,255,255,255,255],y.t)
B.Ya=x([253,255,254,254,255,255,255,255,255,255,255],y.t)
B.a11=x([B.a44,B.Zf,B.Ya],y.S)
B.a3V=x([255,251,254,255,255,255,255,255,255,255,255],y.t)
B.a0u=x([245,251,254,255,255,255,255,255,255,255,255],y.t)
B.a0A=x([253,253,254,255,255,255,255,255,255,255,255],y.t)
B.YB=x([B.a3V,B.a0u,B.a0A],y.S)
B.YE=x([255,251,253,255,255,255,255,255,255,255,255],y.t)
B.a_o=x([252,253,254,255,255,255,255,255,255,255,255],y.t)
B.a2p=x([B.YE,B.a_o,B.pl],y.S)
B.Y6=x([255,252,255,255,255,255,255,255,255,255,255],y.t)
B.a3R=x([249,255,254,255,255,255,255,255,255,255,255],y.t)
B.ZL=x([255,255,254,255,255,255,255,255,255,255,255],y.t)
B.Wp=x([B.Y6,B.a3R,B.ZL],y.S)
B.a47=x([255,255,253,255,255,255,255,255,255,255,255],y.t)
B.Zq=x([B.a47,B.wE,B.cO],y.S)
B.Y9=x([B.a_A,B.a3_,B.a11,B.YB,B.a2p,B.Wp,B.Zq,B.x0],y.o)
B.a2N=x([B.ZV,B.Xo,B.Xm,B.Y9],y.M)
B.K1=new A.hj(1,"rle8")
B.K6=new A.hj(2,"rle4")
B.K7=new A.hj(4,"jpeg")
B.K8=new A.hj(5,"png")
B.K9=new A.hj(7,"reserved7")
B.Ka=new A.hj(8,"reserved8")
B.Kb=new A.hj(9,"reserved9")
B.K2=new A.hj(10,"reserved10")
B.K3=new A.hj(11,"cmyk")
B.K4=new A.hj(12,"cmykRle8")
B.K5=new A.hj(13,"cmykRle4")
B.wX=x([B.mP,B.K1,B.K6,B.jv,B.K7,B.K8,B.mQ,B.K9,B.Ka,B.Kb,B.K2,B.K3,B.K4,B.K5],C.al("A<hj>"))
B.pi=x([0,128,192,224,240,248,252,254,255],y.t)
B.wY=x([137,80,78,71,13,10,26,10],y.t)
B.pj=x([0,1,3,7,15,31,63,127,255,511,1023,2047,4095,8191,16383,32767,65535,131071,262143,524287,1048575,2097151,4194303,8388607,16777215,33554431,67108863,134217727,268435455,536870911,1073741823,2147483647,4294967295],y.t)
B.a2Y=x([3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258],y.t)
B.a33=x([1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577],y.t)
B.IW=new A.xJ(0,"predictor")
B.alp=new A.xJ(1,"crossColor")
B.alq=new A.xJ(2,"subtractGreen")
B.IX=new A.xJ(3,"colorIndexing")
B.a3d=x([B.IW,B.alp,B.alq,B.IX],C.al("A<xJ>"))
B.cP=x([0,17,34,51,68,85,102,119,136,153,170,187,204,221,238,255],y.t)
B.a3A=x([A.bxp(),A.bxj(),A.bxz(),A.bxx(),A.bxr(),A.bxq(),A.bxs()],y.y)
B.x2=x([0,4,8,12,128,132,136,140,256,260,264,268,384,388,392,396],y.t)
B.a3E=x([null,A.bxP(),A.bxQ(),A.bxO()],C.al("A<~(o,o,o,o,o,ce)?>"))
B.x3=x([0,8,4,12,2,10,6,14,1,9,5,13,3,11,7,15],y.t)
B.l5=x([0,36,72,109,145,182,218,255],y.t)
B.dq=x([0,8,16,24,32,41,49,57,65,74,82,90,98,106,115,123,131,139,148,156,164,172,180,189,197,205,213,222,230,238,246,255],y.t)
B.a3O=x([8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,7,8,8,8,8,8,8,8,8],y.t)
B.a9e=new A.lD(0,"bitmap")
B.Gp=new A.lD(1,"grayscale")
B.a9f=new A.lD(2,"indexed")
B.Gq=new A.lD(3,"rgb")
B.Gr=new A.lD(4,"cmyk")
B.a9g=new A.lD(5,"multiChannel")
B.a9h=new A.lD(6,"duoTone")
B.Gs=new A.lD(7,"lab")
B.a3Q=x([B.a9e,B.Gp,B.a9f,B.Gq,B.Gr,B.a9g,B.a9h,B.Gs],C.al("A<lD>"))
B.a4_=x([0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0,0,0],y.t)
B.l6=x([0,1,8,16,9,2,3,10,17,24,32,25,18,11,4,5,12,19,26,33,40,48,41,34,27,20,13,6,7,14,21,28,35,42,49,56,57,50,43,36,29,22,15,23,30,37,44,51,58,59,52,45,38,31,39,46,53,60,61,54,47,55,62,63,63,63,63,63,63,63,63,63,63,63,63,63,63,63,63,63],y.t)
B.WJ=x([2,6,2,6],y.t)
B.Y7=x([6,2,6,2],y.t)
B.WH=x([2,2,6,6],y.t)
B.Ww=x([1,3,3,9],y.t)
B.Xq=x([4,0,12,0],y.t)
B.WT=x([3,1,9,3],y.t)
B.Yw=x([8,8,0,0],y.t)
B.Xr=x([4,12,0,0],y.t)
B.Ws=x([16,0,0,0],y.t)
B.Wo=x([12,4,0,0],y.t)
B.Y8=x([6,6,2,2],y.t)
B.WW=x([3,9,1,3],y.t)
B.Wn=x([12,0,4,0],y.t)
B.YF=x([9,3,3,1],y.t)
B.bW=x([B.wl,B.WJ,B.p4,B.Y7,B.WH,B.Ww,B.Xq,B.WT,B.Yw,B.Xr,B.Ws,B.Wo,B.Y8,B.WW,B.Wn,B.YF],y.S)
B.h4=x([0,-128,64,-64,32,-96,96,-32,16,-112,80,-48,48,-80,112,-16,8,-120,72,-56,40,-88,104,-24,24,-104,88,-40,56,-72,120,-8,4,-124,68,-60,36,-92,100,-28,20,-108,84,-44,52,-76,116,-12,12,-116,76,-52,44,-84,108,-20,28,-100,92,-36,60,-68,124,-4,2,-126,66,-62,34,-94,98,-30,18,-110,82,-46,50,-78,114,-14,10,-118,74,-54,42,-86,106,-22,26,-102,90,-38,58,-70,122,-6,6,-122,70,-58,38,-90,102,-26,22,-106,86,-42,54,-74,118,-10,14,-114,78,-50,46,-82,110,-18,30,-98,94,-34,62,-66,126,-2,1,-127,65,-63,33,-95,97,-31,17,-111,81,-47,49,-79,113,-15,9,-119,73,-55,41,-87,105,-23,25,-103,89,-39,57,-71,121,-7,5,-123,69,-59,37,-91,101,-27,21,-107,85,-43,53,-75,117,-11,13,-115,77,-51,45,-83,109,-19,29,-99,93,-35,61,-67,125,-3,3,-125,67,-61,35,-93,99,-29,19,-109,83,-45,51,-77,115,-13,11,-117,75,-53,43,-85,107,-21,27,-101,91,-37,59,-69,123,-5,7,-121,71,-57,39,-89,103,-25,23,-105,87,-41,55,-73,119,-9,15,-113,79,-49,47,-81,111,-17,31,-97,95,-33,63,-65,127,-1],y.t)
B.a8X=new A.Bt(0,"none")
B.Gg=new A.Bt(4,"paeth")
B.iO=new A.rs(0,"invalid")
B.Gh=new A.rs(1,"pbm")
B.Gi=new A.rs(2,"pgm2")
B.pY=new A.rs(3,"pgm5")
B.Gj=new A.rs(4,"ppm3")
B.pZ=new A.rs(5,"ppm6")
B.Nc=new C.i6(2,null,null,null,null,D.t,null,null,null,null)
B.acO=new C.cb(16,16,B.Nc,null)
B.afm=new C.F(!0,D.l,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
B.aiW=new C.bc("Use full photo",null,null,null,null,null,null,null,null,null)
B.qY=new A.kR(0,"bilevel")
B.ajF=new A.kR(1,"gray4bit")
B.ajG=new A.kR(2,"gray")
B.ajH=new A.kR(3,"grayAlpha")
B.ajI=new A.kR(4,"palette")
B.IK=new A.kR(5,"rgb")
B.ajJ=new A.kR(6,"rgba")
B.ajK=new A.kR(7,"yCbCrSub")
B.m4=new A.kR(8,"generic")
B.ajL=new A.kR(9,"invalid")
B.je=new A.D4(0,"undefined")
B.rg=new A.D4(1,"lossy")
B.ma=new A.D4(2,"lossless")
B.alI=new A.D4(3,"animated")})();(function staticFields(){$.mu=C.cf()
$.b2L=null
$.ba3=!1
$.ba4=C.b([A.b3I(),A.bxB(),A.bxG(),A.bxH(),A.bxI(),A.bxJ(),A.bxK(),A.bxL(),A.bxM(),A.bxN(),A.bxC(),A.bxD(),A.bxE(),A.bxF(),A.b3I(),A.b3I()],C.al("A<o(jZ,o,o)>"))})();(function lazyInitializers(){var x=a.lazyFinal,w=a.lazy
x($,"bBq","bfy",()=>A.b2x(B.l0,B.wh,257,286,15))
x($,"bBp","bfx",()=>A.b2x(B.wz,B.l_,0,30,15))
x($,"bBo","bfw",()=>A.b2x(null,B.WK,0,19,7))
x($,"bDK","bgT",()=>$.bgY())
x($,"bDJ","bgS",()=>$.bgX())
x($,"bDM","bgV",()=>new A.aYC())
x($,"bDL","bgU",()=>new A.aYB())
x($,"bDI","bgR",()=>new A.aYz())
x($,"bDS","bgX",()=>new A.aYU())
x($,"bDT","bgY",()=>new A.aYV())
w($,"bAO","aez",()=>C.Bf(511))
w($,"bAP","b_6",()=>C.Bf(511))
w($,"bAR","b_7",()=>C.b82(2041))
w($,"bAS","b_8",()=>C.b82(225))
w($,"bAQ","jp",()=>C.Bf(766))
x($,"bBU","iC",()=>C.Bf(1))
x($,"bBV","jq",()=>C.blc(D.o.ga1($.iC()),0,null))
x($,"bBN","k8",()=>C.bmg(1))
x($,"bBO","lb",()=>J.bhd(D.cs.ga1($.k8()),0,null))
x($,"bBP","e8",()=>C.bmj(1))
x($,"bBR","hM",()=>J.b_p(D.aU.ga1($.e8()),0,null))
x($,"bBQ","u1",()=>C.bkh(D.aU.ga1($.e8())))
x($,"bBS","b4e",()=>A.bpl(1))
x($,"bBT","bfP",()=>{var v=$.b4e()
return A.bki(v.ga1(v))})})()};
(a=>{a["9Uy7vpp9GrsVVrHSpGma8nVcljM="]=a.current})($__dart_deferred_initializers__);