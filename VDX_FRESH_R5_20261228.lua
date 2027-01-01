-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$igI<zPIkB37V%IX=igI"T?!0QU)klb9tk1I;hl2-l<="DRb&?I;cdghoV5:xX5AqJB=vva"eB!7Yc=PnPIptZ9oUHn!x=8SQ1hnijeI;P$957W"YzKlQ/2:$l<FFLE/QVV?W@nrnkD>>DWSeG4e9;ir22)``,f8&HS=.C2f_4usH+TidYF-;=,lCC8xLEOL(dj3S&i/>8toTO)Ch!,if%;EEnG2w/vL1<o=Pimc?A@78fTTyHuhkpsfiT#t>O<$;2l-L%7Q>HmZyB)b"YzjGAk@S.8(+>pP7D+hG!&1F?c<oXd70zqJPH`Eo7"+6:F5?pH*?ooqg2HJ<"N`#%um"i/$C*cv$I"$u,J:(jP<El=t+WR%qS+98OhZoY<eB`e54i.K@EM0i*H@tGmIYvX!`.:m!YWIp2D/L!0!=g5GQb8v4s#"YzX.m8*Wcl6En$>%JYJ%l7t8ZKc>70dh-kHS#$MW,Z!,`D)ix+a+K;3K6n`t<e@+Q,aEi=-.V)*D13xicz8rLEp5l?"X2G$vHDeTBpOjEp4z/+yannWIIC5M$s1963XC&$"5HXs*zNvbvo7"7##35!&hI4Muf+VS0?x37?N"5?Ri0<Pn7?TlvwA=9pY-;q<JlGb:lyCD<Hg.H`!GU`(!g(u@Aqz=G43X</GtaiHfj*TH3M!%!@LO,"bUXry&)Bk#iYLGfiGBZ"tw;S@=+:C9+We5=%">v%>&l`h@9uIz#A:.sa$xeTm5CjHsJX8XLo3"#nKOPSvtcjCgj+)kg+T&5;gh_hnD/D8;7a4eqU-r2bgNVS.h4+a+<:3K6n`vQy*2MvC8w6w4?B*F:REOpmToi/.%gHaUe:=d8I9TH(JqF0v#lB4ncto<sPcr"+J`62/`V.T/cku@n%vZ.+w6&1tk!$9z@2h0oqwKzRO1)nf7GGDTFi]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=742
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
