-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf2(t"!q+KEjW47w;$w:;)4>?m8sfZ-&kW5>UJ<N"medS!HoRI(`:xW.nA63`ko_RAYrajud/R?<gEM++AXpW8sLx8b9J9vWc<(.!bpmGexY53_pJ;?U41k1xhUCfN8;sYTNI4Z.WcJdYKbY=c#H`hjv(HZ+bpn6hFl;Zdf8;Aj*!BK2ShM1`$L"BZ;6Z__:=ZJH9QL+;aB<8AZ0Pe=5Wd9.7X8&_3B=EwC-X@k:UXuuYc%iEH&O@19?X7f0h2c=nl$aYn=%*a274:&lNU*7veSECu"G3ccr0axLShv_fB%b6<2k.QgwR@gvUX$BkFGhBe/3qWhRE;_;l@&(b>f*/-!++n@cx3hKl;`)GCpbDPYy),koS/R6DQ/9(/tjwWo;P%sWN23TJ>8=14gt=7KHl9rRn.F,:p@U@;.MA;my*N#j<uw2=DVHA(.DoJXTRp>DZPRY,`_OJW-JrbswaJ14aBd&03VM-vwKK2QhnKm9:IKP6VAodhfFRfT%QIC"VS8?97:EH`YynwA?vJg14jS-qQ;8bsdd`eJ%I?",YK%$sfiK(u#GRB=-/C;7u45qh3.U:S(3+t8!dGf4&)ZQMQ=8>S@"6M15L:QWH8AEbZtX=.&`Ql2k7s0t(2IoYKoi+5DGHw(R7_4O;zkKL>%Qv<EO.`"?"@mj(8ibPIbE$+$LF@oaM?C`gU7n/blTj*1q@Ec-rNRtVd0+D4#eO4gw)ufRx7?OP#AC&u%RO7@Rw_e:hGmQF!3a?>O4W=>d<=g)i(r%`X.b.6Tuuw+)5#`GFK!J;cLSI?haTwUGy"O1(YJ;oS&J?B%xcOmf1bLd-6,+Df`d+>o@+T<XLqFk1peDiDi+WI#i(M$s1762.Cr")R7Px72D<cU-yE!-K(Y),)W"MtkWQN7!w<=.npc*@wC7S+YiPg2R"YDcmcTnIa)*VvPZCA%*vaIw4FyXVUwpa_"6BEM`N&6VbHxfLyAXd7c&s;P8@8>_a.8Qk=OYTY7Pg(m+Lsp"U?BZlDWU/`h/,/9xQ6nZpRKw4?*-3D6LH(hvU*OmKLXX;RYG>?xqD#v/h9l&D3AhB0r3)(zkE#U-FcWsw..H)HHFA1`.%pT5WSabwzy3DoODH%mZ?i*%GidWuVA:3Im7$ToQ0dx"+1R,YhO>%7SA+?)MZ`Yz$WGiu"Y,vrY`KrN37]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=956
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
