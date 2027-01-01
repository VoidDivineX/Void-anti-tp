-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf2(juzn9+!LZQ4Z=A786r;e:`bQq(5VfPV!u%1jAGaRx:,oJWG%C;>J/Dj/@@tfdFeZgtGVA<MZ;1K7+-igpUANsAzk9O2iH"fdp(dyOo>PhReG=DW+X?SEq2aB8K1CdkqO-_`@`eAeRfsv.0T:4ao7+zH$&j&GRzWnck@D/;ur,W?U4T?p$cdYA3`5tr0n*$EwLrk(k_C`-Sl3fcWXvI.>.Y.NO:BYBor1jh+gu@46.X39E.:ooP1%7Q>HmZyB)`)e@d>eALp*@QD8gdqHog2RCyFzhTgbHGG!YG_N1E5:0;BJW>YV_,S>aZGdqJRgr4>>fp&t"<E%SZSM*G,/ge3_T-BlXtOaZim$6<g;p8roB-sPrM.i46wGzJM8&Gw*$P7mWqw6H&Eyz#BGkWnm:2FUW%0(GZyU%%6a9-kDB#BSzy-<?xnoV(/jHbZO!;aC%*PD07gsYn-N-3bacu)Gf&ER0;(hWrk+SyfKiK);i&kn6WfnuL!mANmZqL-8siNK))NUFm9_glC#2ui3J&y*W@A4SZMMTl4sE=_B:/je_+$QwcTLHV;H8qn$T_J%kX+xEKAEU6@?>1)*``t:S#atIN5dQu.Q)1Hc)v66aBRgO-ej"YJXLr.t>Srv`c,U=2,D9(!CY!YLZ$ctd7c*j%"3YX;g+aklPt>nKXtk;@OZj(X=y`2`zr=PByH7a4#e.QSMttgtb*+hHCKSm#BGkUnm:2FUW%0(GZyU%**O4LPTa?URc?2_>`>wd)d0HIr_"wnHGZ!!.>1Z`nyy+Iw1HQ%F>)DJ1mpQ>tBx.iP1"w,78IR56Wokshm.A)ZR)@Q?z#ee96o;ZLVb(T0Ekxi,a#;?mzhHwr(5N-Gq2MD.8mEab%l8_N3AJQ%TP,(7p4UId"@jKLEWm-7?0!5=!6=:m9C(OLU?u"2je8Fn*:m;YPyNbK)u!w2KN)twV=akr-zoU04W-/;m)J`g5cXsSb"CX"F/m5@A=Q2wW"VBk#f*4JlafxoX-qwa!-E7DQAye/;!;/tgT&iM_>tEDnz*-Fa)1UN71UBMW1j%;-huQ+c52<lufV#MQO5>=di2G%Lv*2Uyu7$CB;W<A9bG=Y<vDB`FrJm5e.H+6%Q,,pnec#dQ-Bv7$rj&9:`f4mZxOYkXDos*@FET1jxHZQ)mh4>4qOk2ifX@qX5hTW:@uRH3K5d1j_ewaz05&_gNe`9V_Kk!JI-"LZJ(eN;)A@76>8!"w9P3k"skaw9J9,]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=1007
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
