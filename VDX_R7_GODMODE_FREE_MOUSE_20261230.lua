-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$emQ"1qbJLw5@Vbk!=G7>d=(yiT`gdh$te+c(k%GLjW!KgY3mOI96507nwCc0Y4hJuC9*Na,?J#Bw#R<&TY0gw4bfSH!z$.6pLqigY/H)GEGi/"2FJ(Co4#2qe7oRy$6PfDH"IGuV!4&h=n4fJ,<HmzwxLq"V7(w)G"O*w0NCGfv>pJ/OmH5h;oqz2"_SjJeVvviM;3zrDiwjh&J9BPieU&iGNgNy.!m$mmI2%Hc@gAH;S_uD&kd(wje%6Za`bz+7y!S3!C3U9Sb!NCmx)$!8=:Uw)mrv4jBm2IQ)c5-2dQ/Ru(31sn7bSDHm&5oH_rJWazk2.u?vi!Ej,rL%PPpQeWzpROvtnt@@CgE@8`78k@G7Sif%nu$qc_VXDDhSWvkSjCAn$K6"Hqzt,,gew4,yrIZK,g2+kj)eWnp-NQ8Nz8=X,n)dcosjd(o.WSI@0*A9Bu*&ZQ`nkf$8DSwbMA9bPAW&tm&sDgoL2o?MP3jRElot9M(QOVbW>zu*F+$k&#gPxr(S&kZJ<$33W$5%s:U)(8e=OZhOD4PQyX%)3cV=MV5GJs&l5Y+n,V?qrst&_7v=/(lw"$K0%gO9E&eUz_K=-qc1=!?@WS,)qxejcT*-YIXnqR9C<pmG0PA@RB"B.-vWUxS:iq1GT!CrHeY(R5iZLe2(PMTdC*H=$p+24$aEsG--bW9e6v@W5INUG4m._(4R7HeSLm/9OOdv&*ukuz1nMJ5+v&1M:#9goIKRfN"D4(pNLL%6bDEdY%/=j;gL6=!RwL=>d0=VZZ>7A`hOV4*4A0n_2@Ksv-6vHBX,o3DNu1te&*kM%!D1=iap>9it6Ov;WRGmPC-m(Smdm#SXRwTClniDpkc+B.pdJw*qS8c=gM,42-7(J6+zUa@9;rk!!UJ=J;5.!hts`V<!hM]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=732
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
