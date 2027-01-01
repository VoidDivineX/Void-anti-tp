-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=[(.A=2u%(89_*.A+BVksy!@g9MLb3*0fKHqg8=O,J+&&PNnL3>UNo;XXB8BjF_8r2&tsBM$.IG`"8Ux0Bll=FkWq%KMFE"kF#b!A0j*N#BmX:nb@$Lh.,"m3!iE-TwMQF)/Dc4"F+CaXhsX4B%-nA&4.VVl4rnG+-`G+%g4B2+P!!@V5pnGqyZfd7&;opck*B$MhO59!kTzTM2(N!AZ>B(dJl!9l.AG*Ru"WYAUX#hS6X9-T?6+MU)3d99hhENReR(lj%!b%!T0LH5IpMj45c5duJJu#Yq,_te>qm0eYh,C"%"F6ySfz2M_vXRy_5oEYEFYx1Eu_ww;OUb$75zUob&4FLRNsIQ$em:7N7zRT-""HnrlWEg/RAgo4<g0esrq?B2X9QaoICPt.*BJ4Ybh/34bxqj53l:pu2+UuohL7tMNsHB/I;X2I4I#XDdxRg"eOy<oJ!@yr&j8#Ut(qQV3:!w$Bi:%zYw9C?_i@SVC.Y!z.s9;vs*PxYOn)%S>+zLe"`5`aLxJFrm?R9v6Skm#$65c9Ql&iYCVhh1/upa0p@jtfUa,vd41bF/B:&MrX5-6wZjhOS:R$ER93w26gpD:>TFA@;?bYmU*BZ0Ek@XD=Oq)Ag21TG,oW2$HK<vKB:9kDE"X)@jazj/Qrc8s-DmBwn7@6`qi-<!5d6G@e"g2(R;hUrcQm6r&RhIj?8;0+&quo.#V"A4b33UZX6#6=D_6=Rz_*gqv4%,Xc0mT%LN#At.g52reI<`Tt,vy-trDk0pKX-eN=Y4Z_*H<a1X7GQoF1@8PCM?i>oW8p4cY3mo2hc-I096v,rk+SyfKiK)6bVd58".xmfhX?nSGT>i??7ph)DQDAhIhGRENH`v.pr#3o<%s`M$s192<c&S+>`A4k?t.xOl0jnEg7ZX1fsW)vt.I"m3AqjG@n%44`QPENZQ_Ph0%V_AOS1iX(Y8&YmwUIB=5s&F&Cs+sZ9zKXn4pk6#CsK-tJ7wqj:e3g6)9z6_C60,#Aj<eqAe2O/Spj>`i"Pv$mi%WueEi-m8Pa/6;tSw-n@&a?%Cw2mn&oA7$pQd<HvuREd"=#bPJJ!/.a,SK_GhR&OIB&ROra?SeKWW<MK40Z/So0jt>AudY-gt$Q<HFHM=G/P#Y$`/yGVhM(dTH#mU".6`9+s`ZHxL"imJ(I*,9$vZaWhKSrL/#?,(E+d!@X+XNNet"e5BX*KN22PRkQ.0,!]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=972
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
