-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf(i>awjHBp_bdB3TAqqze69j@gjc2W@KXrG9<i"NyUI#SEoPdXGICPQi120Nvv$T7(mRZjaI"=?"#rmN>Tbeh7bV,pIH:Cpg4#=_Zns3Y9Y1`TBDn4RX1.W0@s>AEL3U!z)76;8dr3.!fUCvV/<+cjb03%aTWZDL>KaA2y:qvvA$7m*lm_!=_LY%7.*IW<x=xlw8kZ`>>CuqHjDNRGnqqII9aDKi1A#Nv1Dntflv7XPvrJU3()n/5I!BZq$TZFK.N!W2"#)D>18LJ%>KZ3WFaAvT7/;#aLjlv%lWxxNWCV";h4ItJkr.H9z`Bf+$=G3Na<Mb+vRE)XUTa,+F?T0CP"?N:"RNAaeYjplZ&tVk:UKDs*U`N+A/$18y4+1J0tg0C(_E-1i4/@J1/4vH_d<ahBOPys(!C"<U%q?VmdsZ2OLU=DI:2XNP&hxJF_gY$8CuyAkA4-syUnoi.Vql3CBu9kiF$08Wte#o6P0)@`:18+f"?oibLcj5Bd!c:K"<<y7(R&?:i*z2I0<2;v13Q#FuiyUBUa%CeJZwxT5"=bia@:.HXQA@G8pbxw@9fI6kb3Ohe47CEAT0vm?"tj8g/y!TP/4?NE@3oSps5fVYi?,2#2BPA5x+><vpG@+Xn370DnZRY!D%?od"S"+g4IM-8<85/;oohpl<f!ck_4c4;1F&vV/7fZqDFJK8*$!tEB=;`x#f$WtWcRv4.2MH4%Atxjdlr3mS:-v#!!x_)fua*kDB#8Ra)xw&PVWXH!bvUg11<=D>AoH4#?K>ps"/aad46D3Dp*T4A%f!sD2WGQgzuK)G)nc9tKpUkYKJrky,kB<,pMF>A_VIhIf##/%SXYD)ZdJd(2/Pnl&wc7k67N1j_J+vwTWcw4-"t<M5Jx7yiwHh1-(<MvcVX<lO48&.g$Gk#%:`lp3h5GwX,uX*7e-YmCiqA/C9i5D2f&aFxywolF%CJ;TZ`&o&k_Ld5VKLdNp."g2=S(1aTuTbDLnkScke>c-CfX="ynV73*;J$CH`EI1-FtgTOuWQbP&1RnjNFgTvnq/T7jg6J)sDI#KM"Z2x$jaDEcM6dj4)(RUa%l5MyZ0bn)H+c;_HU/1,n_;c3V=kZ35Fr=PH%HMvjdX9VhKjXZC0=tE%5+n8ms0p,QIEJG<-tBc&IQ+UR&6N-GHi1@B7n#CUoK(bgj(r>]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=957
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
