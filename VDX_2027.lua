-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=[E(&o7XQ306osfs&,_ACo@#l#ZSCG;zjf!$k&MLIU:p&0EN5VteeT1ZR!?`%?bn&@_v3W*L3:Pa<F=`5*SS1vaL&eKc=`Z&EIoYa%Rg@/$e:!*D#XG4d-trE<w9-JYUWB)<H&DWV2GJKZQ4VhG-n7q%-_J=?wzNZ$Vz(#&I?9s#5!pd1s,`y4N6TJJ:s.k1*l>&-myqJBU"fYDIZpOM0PuUoPgTy6CsvU6/un@jvAXniV>/h,He1pN1k:T4sdpR,c@fZ"7y<SO"WyQmh3Rz6X0c*h=H>)c*``eFg)t+FR&=&Q0r;HLp7<BBp1v7I0DvpoE#yAsXQ306osfs&,_ACo@#l#ZSCG;zjf!$k&MLIU:p&0EN5VteeT1ZR!?`%?bn&@_v3W*L3:Pa<F=`5*t,2y*RL.n<?ZEn:)efH.s%l0*jw68FH:BebBuKh?iKWw9_+o0*HBbnO;/b)(n1cV_:?05B*Bi$Sn-N<,bacu)6yrzlBIJ!zpq39lhm6R><k_o7+(QNgl%pY`QIDs3<.0.d*gE6)qAjtt8#TPL/V#jwmI3wvnTWRII&J4hITa-"wTu/@qmL9)7:nTR"dNoYU)C_el@afs<DxtK81QBfNnrWpfp?yV)n*Zi`S4p$wtOxNE3xBG6?wlq`.sZ1Y/rQNG,<6b#xDrjgJhoYKZWHL"_))b<L7)ZS_5QRO1MqY?>FV`tG=_lX8@p&,HH_e1-8X6vb#Wpoqw8p.tb0w=fqc`hL6OVc`cV/#_!ic?B9CpT`-DAl!:Xf(fi#O<,?g@r>N`</HnELBKyv:UnP`+v540CJ<xq*I?h-De7Uynik69hD-:6;90<gdi)@vAR,*fE?"Y(M*%)P3jam5bAfEU`,DAhQoG(lKUaAOb5IyFv1il7sv<decb&WBa=-AZe:Lfy1Muw>KN6ki/@?Z%H*$3`)goWYpSC4G%%y$:ad)`QHuRcRIE3o8ZC,6s9azjj7Y/rQNHqhCGD2cY;g.V/HMaK,/@@A_`!%(eJlWDEbM=i.!97An/p6iN,YO-v!/0jy,/3wVTnYi)du7cvz:m!cYFZ!?$KD8`nNQSCJ:Rp.="_j2QNZqbPl=L.H:O7;X*`0#_Vvqw+2zILe.<qCXq5SKkVxRtoF-;_R1i.woc8zdTK_S9996)5z+(QqYSbG/oii$Vf6T#)p<$%y$kz+7X,PBR53ICq7UFQXMnlL?L>kTSuI?SmCh*4(cYM$l*8>2Tb$RwsZh2MX/gh/H-?cm!_(ee9"L?SXNO1E$A.!Qj3_uA#:S`:085Q/`D6$C4lp5=l$s@chp>D%XE;ooD.L`.yrSaIjE?!$Zp)-j:XQkOPcO4w<m=G:FRnE3IZa)9DiDQ:c*-$s&a_<Fq/b=Be#4->p9F$a;fTg=l<LyPSW?%<b<:LYSxlvXg"m2w???Z&zm(p*08adGofH3%jH3CHDxv&O";abe8m2f0CM3CqJ*bX65HQ/kW1#!7iv8Y9Ocn7uMFiih9p7#9<b><=WIgk:?A,I!K#.xBzcX)i>Ja=We_A_.jdIrEwk_3QiXk&ESA/Wp.%"ZdO7m<pGOU?%<Z<0%689IuPtjBm2TN5+v3/5$tdqR&<Obz6_fK"EN/4)of!`##g+ZON5+2mEL!;3PQRrEhvLevg6cJqlei!&hwHcxLD`OLc17;04nvakFMnqDFJ2J"`@N/tjwQw#RaywUe"f4%+<H0ni9GKz:"Zg6M9eB7w4E;4D*vU"W:MMR&-!=di2G+@C0Rq-w?O%gkB17<uFtnZ!)XNp-Vj2lAEyEkq8#pm(&vR,Q9f7")xl"xq&pi)BbhWO@?!?@!AD#TbFaTClwtGHA#v0SMpnrmqXmc:O>&A_$Wf3*R"CQ3_RN]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=1484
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
