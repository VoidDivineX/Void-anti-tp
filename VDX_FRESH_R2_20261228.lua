-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$igI<zPIkB37UN+S=igI"T?!0QN6%#?@:=?e!bEO2f5LpCkTI:e=FYl$o:ilwTH3_a:w5N@+g9dQUN8/Zp552mCJE+X3(z`8dRPVnKB90(8xg`!:L,K+w8:VjjECgN@y3HM4C9&uQ58&_2w7qgI4Pu/M18Enc>N+-;FjHXH%mbxjdX9XhM;WlHvlO##wn9-O:UiPL"jmB)/XSp)DPKfTC)Oq,H7h+0/mv8v_ieXc7G?IHM<mp,Z.#RwVc1x_E@2/=,39f#x:ARd?*BaOPQ?4CQmP=*e=$bkt#Aji>TP!0IC`7XzWS%YQW);BX<?6A<0BVgk;yrTY&cA;0sP2;oqfsRE2eSLdgW&.:6p#&Om57mtwDsNOrn!+#;TNqoh1B_/5f2A>x:HBK8JUZ`;/-UWkNV4-,&.4A8x+jHE/+PMCp_7yMHv:RfpeeWr&LfgSV0)(zqI3+Nopr_7*=/GI$5Bk2j4wyIO"c>N+)Ge-tk6&"?#rh6*ihGmQZ8xt4<7AOkZT@(5ql%QF*?"1?X&U+"Aj&BtjDPqEuB4nuFr1>cWZL?K&0W35?,?>@.x72VB`)n&k!!TJ@!IWbclB);GhAH-A&3?=e4%?/9RBO&ilu`"C0r++gn"@KcV"8#j3Q7&=JOKybvyFzf_+mJ"Ec2l/:Q/S<Z/Dt:no6U27:C"G",OA1i`CYxi"Bo1+!T?QZ!JNUOUU1)/-2Kf4#e&NaKhE@_*gqv4%,Xc0mT%LN#At.e;:8_D-`Rv.q3z%PLpIfUz3wP98.GS*(;onW;nUJDSVCa0PbponY$aZs;ax_2mXE@/Qg/.s_+e>L)$g)8<xI9$t1H:TAgZ&U"<p*8U2/9;dQk?T<H)d7J60b!/ThQX+*_7T>C9gI(5*m#%N"?wTciYaZJo7/POw."ZdO7euttEU"fLU&1eek(g!:@g2#K3lq0W60/_R,YWW)(Y3XX&D7JOF-_$em`.aQs`aEY,EM%pw7?&yZNS0x+bu8eM$xzL/<Me(kev7SqTY75M?yrB-o:iYkoI6%uJ,RJ;6#6>*a064&wOY0W1kSa+4$mt=jFSIUe5eDs!D)8bDl1Mk]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=861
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
