-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf%M+yPh3S*DcB"?V@=t&((iZB5cy.z/TZQsZ<G6QBoYZi/a*#,!/#_+MI4pL@bmNoRaC1?hGDujv(hvU,L!JFab9NG-JSq3p5wpAGtz6+7UYM&VJ;HnA2+SKAM$RSw>2yNzHRnAmc/NYHl8>m=GcVh")EJXWkzQS)Qh)%6+fo#C#uo;)eWhNBQ-gE$8Sll/$ojuAQ3Htz18uJ4,CmL1n<oI$o6aK`GJ%L:,?$N#pow!joTfun6x4CB=HOtdPStaDN8UfG"Z*Y-&7)I,OqMYvhBDtdHt)qscf3biUzIeN@EOYm6Cv0ysFd6#_&j/gB8W(z%4Um8rEiwwl@9,s+`x2x"_(Ome3V!!O0?=Z+hP)cjMgeNqN(e!/&y6d.xC&?ZT`@xa"dM(J<yrB.uEyfeRNRmNSty>?ABp@:Q?Dejgb3+m9.T5?>f&O&pg-3W:KHlHGYzh.>1Z`wyJiec"2tE5Z#1>Gd*CypgW7PQ/TzV%!7=R!$eosdyXN!UE."I>@szm;ck43O2.zE1b3=x.tmZuo<%s`n7bISIcu0!-cwhctbr;y_H-,G;N-LF8!eUUm<iO#Nz1=s$A74Q"<eCpPPOl=Z/l1nE@4x;`ku&ZYoQ&71vPkC5vSh_sdgBx`aC)IGULxO%o<zjhmxMAfKHq$9TeD-(1aTuTbDLnNtH"t<G6&GtN:nfhK@Q;/,hL4->z!gg@`SoRM23u?ZEn:!HO6Rjdn#Se4zBX:5NJv+c5>:NYCA6l=L.H:O7;X*`0#_VY&<)0YN8)777s&M+$Pac8XM>B1_mm5Z1U$u$H!SdXUYo8=!,8";0VCkcj3;dxiHQ)*sHW$vp6JR.TovBW`<RB/uBAvA_9@oO6D-63FYI+?XU*`b*#3NxLQf8v%PQ#<SH8N"CYJU!"u5+D"?3"=1;/m;*&Ugmw:!HUT>yp9"9BYP>zcHd2gJIq_M<sWMJJ`+A%CF-)jv:IiMJSHrXMN8CSW@?p,`;hLSxkSw-Ni>au/@W6&WX>)i8oPNHDE35fXBR<EZu1DUBUW2*n4gg"A4@v:+ihy.Agg<0W"zUb=-s;2xU!@FraBPCk?7kAp(hU)ZW3yO5H,>ZmBjgN(wyINzc>N+)BsLgPCQTapt(U`ILyYp99rzuy6XLw%YJGe;]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=926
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
