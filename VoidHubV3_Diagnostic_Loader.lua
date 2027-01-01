-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$lzkViqbLbECS@#i!@p=/h2ivRMVo-/;ODtB!iBOXSF,u`KX%%=&LwyStkrs6a)tFqIJuwW6#g,$wz>hta@+OrI#W?g2+Ua%eMrZJRGxI?@#v@J$U10%jgBtHTXVWF>a5+Q;If"NV"jy;GH@+WBL!+bY;zv+abdjiFHMba4gMhJs+26pOun/k:8%pT7rP@kO;h27U=gOE<$3#g$QQeKj&BsuA_%0Q14m5xw"::bWthuHA%+Wf5_?X$`?gg,X3-q9!/D?o$9P*"m"(C(L!N.*>ELPY"v6Nyk$=lQXqvnM#ZUBO`o<#"Vz&suA/E2K5D2f&j()!Bc_VO0.?t1,2ITkVh0sG0g6a7kJxgm9*)A`NTVuPuSz"_%E`Ve%deaB0oHsnBJ"SJSAkbdIp9pVeUX7Q(E/T@_6=4)TeWV3KMb,`>JR3-46=lBsjeR=5lVn@M?ZbRD#S+<#ZmRNGE4Cy_.Yi>/v)nM8sw4BEHBOq;(QDU<jbl7)m>)8":2:zO+@RK2t<MGeRgLCs6ZzqJ2hS@EfH(UU$J-UZ-zA=fvzkKMXS(6q1_*-H3k2nVtBlgvZjhOT:R$ER)IP#YiI1UsRn$OG@_RA#="Dh0iG8iMd::V/3.owLqR:ixpmG0PHdm:hF+-E(wV!Lka#`1e5E2/A"!M=2g6DR0NrCcU"Gp_c>_BRAQd7:"kScl!+,+n$pt3h;Zer-o/%-d$4EXGito8aQt_?a2G>6ZZ1Jl4uhL6f7e:zY8%99&(,$Gngds*zsQ2ker>a=5?%l7t:ZKc>70dh-k4z99cuc%=`s=<#n@zW`%6;LwAvyMxscw<Ys:K`r@#:z+3P32?uLXN+%(P"rc.!#3-i#5l$$Bz(eB/t#!Y&k:eaC*TY1T_,(AXF*(sGL`aX:dxX8;WoI#wYJ_KGe2KS&Ij.+,oTb=)cZ0_H_JvlwtRZ2d5mBY<3Fxbad0yA$7KbE((".syBwiYKGMv6%V"1"YhsPLY7JWfT5mc;NWI6>?N/,k@OMBRBF<a:,+P!oWu.DV#5&k;VrH($$UqisJ&+4vQO-jIZKs&2m1:Phmj/Te<iIj$A-m-$%$/sb!lq<jBMp:2/.;t?ZCCXZ0bn-@i`#r$qUoKi7&towm#/dJ<iR`<KtF,RM?MwczDRV:rm&j#wI7pmY;AMi)#fz(MrDp@O=*9gKd!lBW1tW-?vCKX+:zoZM;<VJz*DYG>2Ctv<NNbZ4Z!$<M5rn$:Um+f9;l"giYZ-7ZuQ"3`3-cm:#IXQDkx<-xn<Vny<vKWW)#"HfPR$F*BtDlXwh&bt&4;IZTE,(LV6*g6C)LTA#(H7?lWj,#_0iiFb?qU9(3O<%#:zn?fFyc$!I1!tBS,De=cBoCn1MWSPDj1PV:-11!=-N=ZwjNStVBG#?T5/!CqTrGbeBeQdb99qJWx?YDZ<Z1.K7F1hVVCOa<CM+$Pas>QeTHuBR14Bf0nopm.nm>(,T9qi/`.$d",h15xDN3TGlHs"y<*&,B?hM2e#$E"I;B/t#!X*qI3Uuxc/FL$Iz0KmKYW6GyB_ByC=E(?,2"Y#P!iEPzXV%QW3<0D_K(k8nwk$>(gQg8kU@rUh+Vk1V"axK0_J`#b%)++V*`%VC"YRQy0EM`My928<&kBQl4bY"7a"g)hK;nUpeRAq.3k_FuN97D"dp6iN,a)9r:E41PNDg_#Hto;JC_-yTD&mb@+6<#KPN!HIOLxr*-8Y.HH#caA.mZ@PSTY7%R:+b$@#U6bjn/;flB"&MO-_`IeYAQJ!sCC6P2o?MP3Cq(nuzF6dLw4NA%6CF!$ToQ(LeDkdLYzz4?"Y+N$5)k!idgyA=rT)R$x.*Ob./<"r_nJ8K!9xhG?$R_wQ:Lbs?"`r<Kd@<1JKWYMzaJHP0vR!)nx0W)Dde?k#`rbOr%%R21TG,oW2$HK<vKB:9kDE!zH.hk@pwzc#z$H)+b@+%X?I<gIureT@ia%7UagH#vLrmf-CbcMqT;/7w$M+wdJdz`zq:EByH7a-:$t<o(6?5VtN6J@y-orA=OQuj@<WBrd-PP#XG+a"#vw-Q/1bja$vb_D2:)v8RE3&r_6#dDQUj-,`t;Ax&1AhU`vtyDmCR1<KrSSbX65.R,Qk/6tGLp*J5PpmYu%Qcb!=K?xx$a>;8&=l6EwkCU0xnB.gZIr0sGmr$Y5+BEg3t.:"5hZn$@-Z-LJ"GG1%$:idz$hNnh.T?+eh@_SRb!"d%3mtZtrd4PqU3,bscr1=ZWpex7hAa02SF$#R,u_<IBs?!vF?xz.F2)#);U#&ZwN8CSO@?p,`;hLSxdT_7DS?amV+duqtUNKOyUyz?hBvhHC.wo%Wt,2y*bBvgeGdK2D4AAf/hl5y)Mv:sJ?$-7v""@4XPK9qlS"EUK>%gdp#U-eSWsw..C8Spy5Ae2`ubE$:`fv8b@z3AM*d?,vu%tP1P82n?@"ZA7$a(CneUza&cVuQt8U!7/>BD,pTw:OAAyDab/V6WYmzhHrr(5N-Ah-L1.8n"clTK4XR)/P2BN;_m3C4:=Muf+VS0?x37?N"5?Ri0<fOG?AS#aWK23;WqYU9pVpf0CeCt2"/6##7vsFm$.b<!7J2nK3*%4V(1eX-7*M;GH(7$.mt"@Je$QfN2+NNAp7?>FVbptELvW<:?l50(`*,?Fx`w#R<&M9eu_4%MBY*(w(digpOVQp5u<8!nS5!Bq6<jfvw6_&yUS9p=L;*@OeD`)z26=lar;5<VPwM)y5Ss>QeTIYO3)I?hadhe:X%`%87rA6DkX4_&REO5HwVLeCyt8UY#:;bOJ,v9Nm"Fj)8,,_UtnKjBjZr$nrDK"3H#H&)-Xx7c"?Zh@4l!(J5*$:CE;m?hT;U*6667?Dm7;Cwl4k#`egOjGS/@v?7Jq3cz7b@sYxJZo._JT>!jsWMJ<u!)v/Hz+05"ZFjBd=:maSjPTN8>&V;(8X0EiFWVXT;`L5+)5_sUFr8vUzZ)MICR;H6>s;_wy0"=WQd5bFGZEv6=(RSOw1GxoP;zY]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=2389
for _index=1,#_data do
 local _enc=_data[_index]
 local _part={}
 for _at=1,#_enc,5 do
  local _a,_b,_c,_d,_e=string.byte(_enc,_at,_at+4)
  local _num=((((_map[_a]*85+_map[_b])*85+_map[_c])*85+_map[_d])*85+_map[_e])
  local _base=(_index-1)*8192+_floor((_at-1)/5)*4
  for _k=0,3 do
   if _base+_k<_limit then _part[#_part+1]=_char(_xor(_floor(_num/(256^_k))%256,((_base+_k)*17+29)%256)) end
  end
 end
 _out[#_out+1]=table.concat(_part)
end
local _f,_e=(loadstring or load)(table.concat(_out))
if not _f then error('VDX packed script failed: '..tostring(_e),0) end
return _f()
