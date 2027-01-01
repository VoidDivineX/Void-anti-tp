-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$emQ"1OKf$g1le%?6U>tZp1ml*b)coR$ym(8&Vyx&l!&VOSzY6>87pR:UI-g)a(nSrC;,ua+-h2,t,2y*RL.n<?ZEn:)efH.RjekCX/uC$@v>)j67O$Iw9#`Kcu0qQ$6Yxp;LdJdYKOTDCUiva+J*bfZx(UFVx$hr5#vpT1/((tpn+VRR+&7L8v$%c%4r:*hfFelWYVB0F)?8r))NI=qAi%A0X8+50PwLSW`!n_vW%D4-lWQ:3LL!9w9M)Dc9hm18RjnO<dbPvSj4oSl_&(l<lMLt022S=jc!8,gJO?/%!pnNgVg8KT+:Gz6j4vUB9R=lWS&OPqm.$xCpQwL$v3/1fSa;3M;G2J>>/xU!a7F4TBg@mO7/tw(Neo`Z!J9CqC//7IcLzs-#WO`sJj<Q_M.BwD2x#qFbA&"dw*/<hNIm`)fm6`8=4aal$Thdk#xvt)(zl)1Iv#9nis?VDWSeG.>1#av%hSiwSUbrGf&So/P&/kwWr1vctHn09;#LE8Y9_FcqgCwTB*-S)jC&z+=T<Lm9sqlC#m4O1NpHSUHa%zaEHqC1Umr)1jRCtr/4EKX47+QG`4)K9jvH<lTltQKAWe++c*=I*ATeIm3d+mu<5QB0j=3<qWjRdb%Eh;J"Jxh6@sE<qEgY)YM,5_IZ&E2#Xo)=LVN1AOWET#@@DGN<@VjOnTmHRjya`r+.P;mrNJZgU`N+eA@zI;H$j$kc08SQUXr9&JvgPB4$dX.PK?pdNSMUs;5=W7)h4LVjG<o3TW@;(*Aup)+>,NLYSOxdF23nyIPch>Z"w37Vr%GV5dCK65ZL-+bX6zWQ-g,6$y5"+8Xkckoo)vLmYRLsA1:;N#UpnRl#*WqFj,/l.X46gX"U8wc=Ycd5Qgv11mF<wtToJpZh@Cw;4vqE"_B%UR31ZLOP6SG7?N"<=!6=4j<+-NjX8??-Y@h)r=N?b_-<>kJffAX0k$bhnU4rA_+X!)5>RNM%PyMcLY8E"SahiF%Qw@v@@(isv!-t<l=(-A9SxpbUI.+T_.v8`BYK3F/:BqOv&Uknraj`b3D`/u.tg55f6JlWLxs5S!J9D7Bte35b*2E&R%7RN:nP#g%m;UMV"RfO4M7#G-_`@Gv$CBGa`A5fIZv3i0Ns6@s+W&#MvC99"<z$@,+W=4Ld?+XmZnd4J=KG@=d4t2uq!2sB;WAq1lR8ooX6$wYpjr5GJJklI>8G+qkaDD_E-Gw7$d%>:k>v:Muw>KU"fLY)n=bC?!XJ*sfg32ie%k4AMpl_qOc,6UzHJCIJJpd3,l3dbxE$:bX(BeGf9q*7?&sYNT6_5Vs4jF%R-OG(,Bgicxn3QS@PL0:P<VetFr.iV#"*W!tDq#4EXGip$K+B_+wO*)cLi(]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=1097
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
