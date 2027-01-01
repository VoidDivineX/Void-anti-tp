-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf%LJQJgNUL<Z5tCZ=isyG"X<3`l=CIgg0cPE&LO9`_:nBUY6CpT/%@"#!.4Rsef*MaM8JQo9oUI**%mA8tAh0_b;GwWC1k%t/2_NwsbKwyep8W$#saG@@<gIeVWRHV<;DR1D(sbHw!xn(x-eL64huSM1Ki(&s->/EP1$SI9u6CN#<l+`du-"qSAD6,<-*Db)HV2Vm2puj0Wc;#H9xMqaphYCX00Xx.IQ+,30nrpXtYqxc%iZZ7tcYm<JYeFgHERcdxi3K@v4mn&JuqZpF+Y:PhRt2,%lnlou*94KFZpi<pBhRAVOm?W7wRhuBUe46&./5#xE$3M;i/$evjbe@wDAE<L7*nd!sZgPhzU;I5-/7v@k<L_2XdABxjYW4*Y$CsNx@%bx7EG<)%RnIrX4,iiAKNrjZpq9Ua`8)fx.!OVQrJK=8JQ@W-ep<Bd:"W9F!&/ge*BD*S5;ny"Q%abwowHv60AGy_1NtBlZyQH"7!:8MD.7%;JjT@(9#l$ju"??I)f>;8&8haN&RB"C_u.VTyyUHs5uZMWQ2J_U?f.>`z$qMGzWbw``DCKq:1-:t+9wQ/s8dZ&_M8=uXG*ATadRBNzZPh$=R-sEvdOeqXPWP-+wB*!Ue-#BgroTC(Ia$WfCI"e#)7@6=th0K@yfSz8b7AOD(;p+ABerPPTl=_Su&i;7rgV+b/p,/JbACig.0q#pro<K<Q_L(_VJ<?J/JWTuYhmlP,ON4jy?=hQh%p1dEK@z.oSZLKZ@<<KL#Rzyz`E<246+lgu07Qgnnyp8,sD-ddI"wvgDoKFBYN%3/iHufc</5Z)+._=yWZ1Cni0XP*??ai>->S&@wj8d`8&.+:*%i:Bp74TdZGFk3GiK+#5"v;:wU")rVtu0M=-B%u!.:KigpV:3UEQjI&;0Hd7<W.7QdI:KSHrh61J<$Us0WqbqLo3<>m3LGJY?P(`-,WU_+n(QHb&d,"`/*?LdH1UKZbYE@UWjf(/q;EQeF(2T<,TS&prDUXE/?BWvkSjEW(hR6$jH<w*_kNWq0"mH&Eyv0lN@2d<Hw#Rn$,!:5e26"b9h8fr7*LQ1;??"c,(+&kx0OZL#pvF8<W<7=R`)YCT<CcXpS0;FjHV*KM#sk_-i2c$Vt78;C4E*EY4?d>_yuR+`D6?xeXW74C"rQ)lFGGJbWI-A+wQv@7yMogspyGINM6,>:@)aFP-.u#GRK,;sK8]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=977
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
