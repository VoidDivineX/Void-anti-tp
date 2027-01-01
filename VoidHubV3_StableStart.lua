-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$lzkViqbLbEJ>K7=6Vt_.k)0NZfT>t7:7y+>">ybukSwdYSz+t:3IgO=j6).soN9y8E5@Ur/:(&&wy0!ZbwS>IHujk--WD!+jH;1pe<i(z9T=P?%>;+.dsZu_Pi3U9;ii4h%kjVA_H>3KA%=<KCNMl@M0mAjSAk-:FH4ihHWmqUbc@DRMTn<59:0P798X9IO8.UJi)?y,(No1h(m<lLi-,hfAG*(T05UgOqX60cXRFk_Cu6!q5_hcHQ-TLzUCmmx8v&$E7ysBUmYc;Cghimy>fZ)W!"Dp6lpZfjR%zCQ.!Qp;oUhC<aBIaXCV,NP-"h.)sdg&hbY@GIEKHEi!Ab(mk&qC<nvc"0;OV5@,GgT@iH"4_eR,lf<,h7hoY>Yk`fy!2E4V+W,EW7<nZnVvmXl4OI"=?"2D"ljihwDpK_z3v;I)Bh=c%r6o7R"qTY#pE*Aus$1,:bBXT.Z%0cb@_/u-Dhw+(Ag`EuQd2i:@P,YVC9_N5a7K_S9Y8>T5,AP47rdSt/HKI+50<.K$Y&015HT?#UBHM.:VDlCpWb.1>bOVRaS:yJ(p5Z),Gu_pnvZ..Y&;4vqE$:Whff2*(igj!*p?cc%f)JL_*k#%JPu<7V=@p6GRsIU;EYmEl>#5`dd1oJ"fvX;_gv"l=+DbW6Y$rU,Tg4%gkMWD)G.9Ii4;p+A(cp<;Di"9/.?A3pyX?SC=oHtp<BvHS.-?vntsS"xHUb>WM1Pki-5$S)JN"vTkl%5Ox?X!pM#wf98kc#aJjFPXB)cEwG*-#:nwL$2&F1h5K6$;7sYEuVJ`AeKrF>%vq<KtC+x6Yw+`.zHjD1!u@9u?Vxo4@,$W4i*4#Cef/4BVlXo7pMB<RgsL",>wSk.NoRN#.6e*WvFa1p51SgmO2,Q*k)u9;14y7x3(@mrbJde4r-."%hNN3*gQFoq6"8Ojf,l4E5o9oUhC<YP?Q`0=ype-@A:KwV2>fuu9WlEl8sD;+FK&h2t`eM<),9>fvtr(0m%0QkEpERCKdW+Y.T!UNKOyUyz?hBvhHC.wo%Wbn&CCtX8g<4.2MH.tgS/KH(RxNy>21@Z+e"#vrNwuW71&Rh#<X:Mf*J+dT`KZ1PhSH+8YO4e9g!YAQJ!VXluM4h2GEHaT1OsH=dKQhnna6w4-<+Bk!9dYzoyU"d>y<-N=W>::_ql<XfNGI!b&B6q7JudY<yV>yMnBXp@M-Vz9Ypgk)#ZhhLx:Fnj8#WrR1N"),=K@/xl7A+oH*AA2+g1KBrQh2fw%slvSoX?Y*qD_WmGij&B.$X`?TzQUrX:<PPGGX#*6YjM@dS#y7a,i9e8!M44;hkp#m2QYmNO61S?@ep0tFqJ`X8tECBx0DeDd@m*ZbUy-tb*+hFA:?W2fo9=Si2Smgeb8,?(+hw/qBygSE%gmPI$V+)gJty?ZCCXn0gVTCAGek07gszn?Oyhr>MBsIXBH00JyeRc;Ho(cvK.U9;#$7#tSESPm;&wW_#v6Iv0P$9mn/WT<XL1,PD&TB/t#!vB<aFW;4Qx@J>Z9G>)@`az03(a?%PSH&=078!e6Cev&Ozgpua4&4mk(=(ya8g0XE;WtjN.(,_`!f?"sDOM1PmHdm!HF+-BJsFN#Rusgrv5A77T"_tu`d"SJ8fT"aW;ILnS(Km,;kyzPKkc9c4+",jWUNM#S_bl!H,JTK$Jw11ji58B/N3*#nFHWKo2+U>sjf$OLMVxZ*#bfxN+bhKXU(zPdTvdiT)jL4q#ZS$=n8rZdCUV+9CO`nFpTfVcl7Sb)2fDHgHa8hvbX65.R,Qk/"<z$/9:aZafm,RVi,-0G<$0Rx+HrQc`a=be?GEct!J0IN`:#G0abOc>K!9x(G?$R_v<<spw;_U"7RvHA%ptTAe2>*<KAde3<lOnJ=#8ZCeTAt4U8oZo.5g.6s/7!Spm5*VHfg6)5<W;;uzX,kbvcrNF,6=.6b9JcgR"<7fMjB$$zc1H<Lr!ZQeXn<az))G)DPT>p$<v?nLP=$/ZQc;-A)o8o<sDWtb+I=4%+;w1.mHChk7$6h35Ll;OD!z:Rvffjh"vLjFRy8)cEwG)jb1mXRxjrD7IIJD++Z"YCB0+Vs=2EBu9kiF$08WwWrwLfqd$n"D_0u97tfCLyG@ki0XPD?z?&T$w9&y`Z!w<,PD&T,b)`>Y"5qGXT#Qd56_M6G=2Ngn;CzPw:MUD8W;O%!@ppem"kyHm?@n57uFq`="2h9jBd2QSA4bL.!?5vp9"WToNU)/0DO<L?$G8;U(%(wb<YHjFA`@3!Cf)JLb*#0MS`Gc@AI%L(l+o;f3`#@TVj3Y#%*;=rL#$Qr*Rx8DSMCr-#luIuD%/Ibw8+S&mb@+IyxX-j@:aqREd"F!-zWB87FT1mZ.0(ZKM)4DCq/f1J`vbn/KaeF8=,oA9c$;ps?,e`FYf(I@"d+5>P35bX65Hct?vG6ciG;99=Kid>$BIL>_b!<,-KH+?cAAhi)/@BWj,9/r`!3X*ridr$nrDA_as74a"96W8La/XNUXP88-AP"#<TykcA1!N4i6Y>,6SY"u,wSmtZtfS>m`-@p4wbVk1V"bZtR5Jzc-2CrD,Faye)ka$NCZGf:":$ZOV1OWEhWT%AfN$pYdV(s;+BiBho/t$5QB@VU&?t2v,rWsv!fB</AtEBxCQn!VHavx:.j3L6"M2i>t7j,y%$Nr1H98XOP>"#xlhmtWR(S(>#y9o`I-/SY>NrF?8eE35)TC2Hn_nYzWVac;-XH(;IO<Ju#RpnwXwdXU2w9s<jI$tUQ<O<WeKa!FRUH`ftL>C#:4iEgSKBvrrpE.(6QoG(lKUaAObB=<_I5"v:WwU")rYRyYz:PobU$88#:f9ZXGgoxhG8<Ia"(25q=L#8FHO2`9)COtlVu()xNb&MY$D"uQ6>w(dPvQ,e2c_XKWG"=:+*+9rIk>V3INq!h7<FI,s",?%jl=0AIRhKer;D("/nzLXtv3V)!J,RxC8UF7)Z`;/SUWCIT4aR3L2.BRSe:s4=OP#AC$@LcG""8s!jgt>OjBLw&?yS"$*`a#ULV)wlDRP`l/tKtgM0M?ns>QeT;Oe2a+>S56UwUPlO3Gxb"?d9!+&:?hWZ1brvSeFR6YL)(?#.GzigPO@B=+ul&jieWsK,O+re=eBB*-C"3dikyQ*XkLX:e7T#atCf!&@.4d=)5qgovrk&oK2*)Dde?k#`rbQg8l=@rUh+uKYDzbz/sM;ZFVg4EX"dnN/2za_xh1JWQ2!:Qs!"gR"65T?<s0:7Gf&;g4y8Qm6r&PgUP*;j@"GNGNyBoIH3#IaA$b6A/(0nyf,Xazok+1RXN1IyyE:hLad2Y-!,eGbm*H!ik-0PIsk?M<XUA9qC-,&j8dhYKN1HCUiva.!4TspsfGOs=;n?B9`wn5=ix&tddqbd",*I9:0.n#=Rl,kbde@Rf+J8??S)-+=`XBl<9wFGGcVd/:t/sr3IRcVSU+OCtD:@3jzKqsg4y1twr9q!&C*M$88#4f9ZXGS0@,!4hTw#=(ya8gk9_:mT_?+1MCgTVdYH"Vz(0e,QEik5b"o:sfAE0aedk7DGh!4%wYx-gPE6/LZGsJ.9LK0;p+A(f4fTJNm951;J9BErL#$ur*Rx8/,ime-$pV;mccR8N3m9uGxpKQIuMizib_yPREW,@8XKu-)fvYUdx8)=T"U:9=*/%>?Yuy0W<)N(B"BPR!H-y&gw$cjo7<UPGf&ER.t,,oRAWy.K_S99</2_?7u)h`dYA3%Lwm@E#r5iW*$E:ymm2YfCvNe,E.(6VX"CQJLATqGHe1pVGAkd+qdihQXQA4EE)Y?27u4%xet@E%N6kil@?Z%H>A"mogKuthlpe?B3,vuxVb;Xdpl%7EHf4zt3,l-VwUyPn`&3f/FfoRMD2aHYLY8DNVaG*B$z:iP;hbuuepur0kV&B=;/kHCnxuNjUzH5;50(`d6@2(3w"CTnazd)DH&Fd"#s/dJhmM@dRG=i28Y0Mu)hY1Ndxza"jBLw.(fhnG*%J7rZKa+RD8:ogFI*3(wZhk&a(e8kI?;qp/oj8"bbw_0LwOmL6c%,!$tkfQO<mwKTA6XV=EQBo=Z`EGhh@(=,PBR:1M-`tv_8CjaFKfSBX+)p.81A&b)IuXXPaJP<jnDi:idQbMux83ScL?jIWisD=(E:*iF0n-Q*ishE#yEhVe;v+VZ+bjJgWqC-_$oRw9;IVbvG#wJ5Or<:iXK"eW0S1MVzXf8>B`;*)SAIS+gi!kUo#0>cQXTqogc7WVo<&B!n,i:KI_g]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=3391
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
