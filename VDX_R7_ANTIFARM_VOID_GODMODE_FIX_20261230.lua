-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$emQ"1uv*nUG>ZHJ(Po`&hlbwxXW=iI%!$ke+B&upm:>wSRa?),>cR9zUM>6soPd_.E4LlE2kA".ZZrmntY+7>HB4Dz5Yf7!kBLx:e2f+i:ScbO"ZDxJNtZ-xK<1eV)jL4k?S+09WO8d7F1.$T/:U6ntfd.c_i@SV=`53i+"/89kaLZ0k;DrsF+Zn74ZmcDo4@,3`y(B/IZzp_5zf3WOvD4)2"puqBhnWnqQLy:U;=ov2<c0T-XB2fa#<y:t"=e49;.aa)GD8rf8U!9L"jyO@`OzR*e=$uiHxkfS?%zc17t:Qoc&.OopjHd6Mh/)AM!_!s@=S)riR"&J6t+(<Dz+IeMxa/O9VGc*Dip;(6e-)T!V2iX6"M_>`rJ_mhM;"XStEH>.B1I0q,n4kI;vgNq-DX/UoInE2*`.OodWleo4*1:7g5P!ih8wjgs?=MR&-/=di2G%l7t+YnCZ$0daATBKHK5uk1d0V=ECe5Doy=1Khi$tC/*eP7>f)99u-46Xl?wT?w6Zd!m9c>>I=`(G$FFPNMPlFlo9J2d+#wo<T>cV=czkK!RQ<.?GHuqMGzWbw``DCKq:1-:t+9vsNa6dZ&hP#BHuN?"wxelXC:XQ*k/9/5$tjqR&<OVZ)>`0<b*W3-A;knUuT;sZ5ShEcnds%PPpQi(LBanopn@$u-wq,"bUXry&)Bb#of2Ha:w`m,dnz_0"=DC%NYG/O<b<ue)34O0.KG3D7w41.o:yhL6ORNpLAi:qyL.8<ILIjGEoLj;pOY)kQbv%O`KlWOv&I0>3>+/u-E&iu!#:acKPl-XG&8A!<TiZj!p/Ly?Mb:Q6S%97rX@fm,RVL!<t7)4mNc0M?YXQ5.z<,M;v+DLG9<n"RETUuxA+1Um/(G<tDJqMHk/tbyEX8>V&K!&he6T#=QqgnBQa=HRkO&J4?4m9C(Oi*prb-ugL6pbrAxVy4Ob,J/tbE-"9`u$=dpXoC`a5Ec85$zal,OWEITT`h)z"g)1E;hUrciG8GTi??+u>u_S#tG+F6p3"<XE5i!fDe>MAnZpS@w4?*-3D6LH(hvU*OmKLXa,@6V:5e26"#y%#m"McZR%jj*?YFfR<Gz2V_gZp$D8;7a4e7I/bO8IOc>tCnFI2h.3Ero!`-n:!n7The]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=914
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
