-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=[(.A=2u%(89_*.A+BVksy!@g9MLb3*0fKHqg8=O,J+&&PNMa9udTY#<+AsuFK`V!i#tSO$wCsE7?Ddi7mtf<:CSI*=94-Z,C1J1ZIRKHolNrdR&?wr)Y:JWWjjgsjTjCfmtE`0f0?R@_2r%;<oF0)/Y0UW-CnYzHWwP%8Q;kZwk3@ovGfL#xuOkL9#Aq%sT7t@?cl%?&CQj+rE)mzQf+?L-xTCl(_,I+K+0PwL3rmSf&Ua%1bK!9xgG?$R_gMKD*nK$xdEGVyZ/lJ*?uWg49XjD=:EgYIB.80f.pozuJVZH64"dm25lHVh/wj7_:5OR2>6?wlq`.sZ1ogw4mCSh3l;ObC<j,4!8TB)ai>f?M_(/pd1iGa=fT&vE+D(9erilK*ZUzy;P.f28c.wOL1o;NtBVuqz<FGybd3$PihhjC7=b;h>e+)Whb+c3U#n71MYY5.6#?xXOy-8_/Nu89B$2w/Kw/8.Xlnyq+NsD-ddI"*Np3dymBu%b):P7?47:pR#07%;,bOoZ__mYUwt6ZzqP+xp/ofOG8ODq/ZYDiDiFqXGweWvBzb,p>Y,B:/jfQ.0/qbw:L#:57W."`"DYR1%$=KAde%8=u6C+?cGePhU<&N5dQu.Q)1Hc)v66aBRgO-ej"YJXLr.p/GNi`BdX?,g-zM(5EGdjHjK4O5HcS9tfuZ"?Dw>QkXkxO6vet(NeDco;4rkaxm"=J"bI%/tjwQuc:nIt_?s-J5+Vg0lOyqL%,$tUsWo+C4sU:;4D*pmvZAXj<)hG)kQbv,!4c#Uz5W,F/Fd@.>2JGo"G"ZqIJ.:4aBcu03VM-vwKK2KZ;HG%;Os8AYeK=W_6bxU*Zg>>:F0R+=T6Njbohf.heks-zA=fm*/Zcsh/fz@GIY0*b+A*f5+/"S_wi/JuL,M3BRr9uvyh4_l8VIGbmBK/og:.Ol7LOgm3/TF=B4TsHxESbV,bL#+p8TF$#RRvxfYmLC9bW9lX!2/4+0<NT85yWy_`J6XepL(l"(IiG#9pRCj6N@534zn>)0qp28bH!tEO)8VKR3sKmRfayyT8D4?ec2GFjMjHM4sL?"?(#aAe##Xf94my+cFM6+/1@<<Jp$pg2-Z1".:.J0/W/u6jqnZ3KIaCCtJF@m!-/P`aic=kyKW5!FyDLfU29uQ*xh.+,5g/?;5*AaBE$pybWlWwibFm1n)E$)9.qptsKaEHq%1Umr)J<=)YS"to(]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=969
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
