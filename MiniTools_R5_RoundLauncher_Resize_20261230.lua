-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=[(.A=2u%(89_*.A+BVksy!@g9MLb3*0fKHqg8=O,J+&&PNKfv"VOKO8W@"aW!pS:/*RM*zoFm9R#IoPvDV0"l0aG"r33%?s75V3q/jHM8(NSsp38rjWs:JN6lPKUI@M7kOO?zZ<c+y!=V_jZIH=3`W4-_asCa5UALPj87.2n/t32fI"/ZoO3+czDRV"B<5c!A("8L@O,TSC+"Z=Ehf?$;kDnk_!>B=S98U!Z_&Hsj*$QV>yN&JdP,=#%Mp<uZzmlk&gL%7#<`8,V*>apNGe;V&"IXEhU.24%R(gOvMOGXNI&N(8*wPlF91fw/fub9ad`y"+&+aVu3LxqMtfu),JE`!B%*7u<XlJKH&l9@Zg,N!hWRRizFKJOL:l9>bkUYrKtD8ZmiAbBYK3L-zk8NsJs&HO4W!jH?`&-5dB"hOUMRNN?Y_z#D27Q"_8OIm!o9PdRk+,:7*5`-9dl`tVfAbADOw05(>uqbMfyDnk:E1HW.ja<Jwu,wUGy"Qj=V)*/SUI+$hy!gPxr(mR4F:<-3Ja=dj.bTvfgREp$8W0P=FIoc0$Nnr_h_Jzt9t.T.18u_nQju#GIC&4sMb:p03Ff9;l#giYZ-?WkwT&J2+FlYnN#j<)L3->.+aq6V1YYn7A8AZud_5cMbDn7,Ytbs"-N;1zB?7>DG7f00:#N6SF/!be4!&N$!Yi?IwNt$5QB<AAp`rsZEX`gRL3HeJx`-@GvtnZn/iuBX:qFIRq!IyhpWhL_0de;O!#?%N4t;40CvU!?AEWr3TU)37tG?X.m?YQ44nDSw?N0QzcaY;prq`FIsi>Y0_fHW4*qsEp=JdYF18:5tl6!A:LocuFEFR,P7K";rT9)(8eXl<9x>GGcVd.!Y3"_4;>gX8BkhK!9"JG?$R_jCU:iPr/ZlJs$_=.qea.U#LB1aXn(9AsLW%/plw,O1dL3a_cdd(5H+=_u@mmvN)+10)wZB-TN8Tc#kQ6bx#<-5>ktW&m5v4O9f/,ev?rmJV7;35vJx;q%.MOT<Xkx?xwngUI.+D_-ftGDr(VQDiM_Rue(k/oS93LH%2Cs2GGpOKF%cbKhEm(!%O*H#Xf94l$TWHT&<Z<>%gHv=(ngxVxBNm%gi#P5<V92VeMFxZ+Rr#A;ilA1k*l&bWzTMOnM`e=fkYl9v0`$L!mP$VR)3y*KwgO>@;Q?hj94L-2#?L/s;"5n=:nAXLZV$5Q$%,1p3/8qB_EfZ/n4+;30S<B7F`h]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=983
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
