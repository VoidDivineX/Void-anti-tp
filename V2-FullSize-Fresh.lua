-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$lzkViOu"u>EKj,c6VU9xk&zC7K`n059nvLl3m+vkf-au)kSl4,97DAltG=EwoQB*V6L(k*A6/o8x"iEmtX_tcA<E7k4@v:+jFj9Pe5!&+8Yk!<:QHJfd_&`NRbW7D:ORck+@J,PZNr4o-k$jX0R66fq5SLLU_6c!I_/Wp03V7rvwKK2dYgLv8y#UK"zs9%e;(c2i,,kB7Ob)j;cKCrtERN,9D+eY&jjZAlkISNr*`+8G/0F*.8mWhqkL7Xw2vn!7zK.=%4`WwK`PHVgpua48!f8;JMSEW_H_JvTWYaN21RpNqvv,Rb?wAZJfq@x3aC3@nUl`SbxQayFg)U.(Iu`eft),*K`lk2:r:f3.sRw<la&96SFEm;&PMBKr7F:fqjUgSICxTH12_>vo;<KL`D5vRHBJ-xIre-oj+8?MREYb9$::O&$?EV-dy3osf,lPp*C(pW(.E>0XTRp>DZPRY,`_OJW-JrbVql38Bu9kiF$08Wte#o6OnuUZ%"=&Z>E*i`R)p.Jl#n$c??I)f>;8&8haN&RF83H8.xt?cotQP3VYK#v1a58N,_FK$x0.aNp.!>X;oa)w:JE43l`fyNN?R?a4b;e;*GI?1k9&BOOjJ9(1ONu@u&JbBtzX:lJ_LttFegTL`/-0&ojUnH5>Tv5%PyMcLY8E"ScUKiH=$p72du,.uAi57W;D,Y>bszZqvbO(V"A4b?-($80S9betHShkWSNdKJvgPG0lPD&KF%cPem0AS#XF2J#<l16j+`+3R%6W-@5W@w#SF8Mpj_kNA>h<o.;MoBn?O0OW"c-LFD?EE/Qe&Cv6`FyqL7l=0uE-w#(W2uds6reL!>`t7x>2H$6Av4Kcv+qFlx4"BqNILX!+LNsczM_1axy34`T$2a?OBHZ-bf(IT+l$,<yb%qHDmI_1AiI@AHX*=#8aOlYHhTQEC"/2/qp0Xdq*zbAgREA_r,a-"w3jTzQzwuziwxCs*gF"`z7ufJ315LYSe3!.O-3:iW3_i*-gLPi3_M;CR#YNGLesXkyCwEW)&d-ZsgpZbUv+V_8Nl1QR3s(.2Lmph`#r_MeW.B3ie6#xUvAmz(WkS#8X?>&+59%N!j5vWDbB/h%t25AEgMqQ1MQXStm32cWuY/WCN#rk!a*OnLK)7")%f"xq&pLd>a8sEE1L]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=930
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
