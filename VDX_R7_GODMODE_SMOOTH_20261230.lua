-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$emQ"1R`pCg<g#LD2O/WTsE*9OfL,K%?clVx7PAY+cx2@%SB(?V?rpp(d-!+;oQ&3gDqoG.Dkf*MwxKkU_*h;%HBJ-.Ire-or*DQ0_MSykI;WBJ-:/G/t`)L:a_m(IF.#0T;1WCJt;=)xCdkJ&-_`@`cfWLsVy;Rz0t_F.4Bm_bu$?Y!L"CPi=i&K:+(#ILL)%g@mr0x5;jI/<&K86/QPsm<B<8AZ1P8%/ubG0PW;wyz=3rc@5ZcEpg2JA6_b,"<7xz59#qpzGczPZyN74XI7zi")8U4a:No;4IN32f!02!EupSrs`WW&yyHkHkV-"q4cbb;%=YRicI2nBZ2;25vBNRx@eT%-gs7@8>2&Nix%i_,,wNNTlC&r1:"nwDmjr`C%1471W3BK-s2t,2y*bBvgeD491n6=C+CMzU+WMW;2L8Y0o&+idC0dXuy8R%ad4F#o"64zbj9R&"Zl/h%8`4e.gSZsK!<c7+waFG?<x3CnsGtru$OP/n0l;PGA@91tb"fr9P.QIEOe)+8:@&K_LKT<J5.ENpr63G1mkXf@I$nl#?;?im9;H&952uWV#p_dz>18QD4m!D&*3NSV62L=PA&>e&KG#?7u.QeHH3SFQ4y/5(;NqR&<Ob#:@cBZ%3_FZm?mu#$n"`$`1$CP`=Z<m#-hM8q,LTHX&L"g)w_(kT0teq?>Ri$<0O&icnTf_;EPqDJ)s:AukN/9wkdnYjoG_*z&yIYde#IsTn5ijYPxfSR2W:kGeF!*ZANm#@`SkU!9x"bb*A+=a:0_K5i3-f>8y-TxG,W&u)(_i%>7FggCo02>V)bbD-*OnM`e=fkYl9v0`$L!mP$bV#&j))FBu)G50Ai*-*0A?Yzc,CE7cWI$+)cYW-MJ`7N(.81Y#X3o9B_FCYI8>Gkg$7d?xKHK-(r,b><]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=734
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
