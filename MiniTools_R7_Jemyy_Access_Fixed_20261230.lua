-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=[+@QB<`*yL_Qdk0+/u;U</X8Xdm=PHDkW#"t;P$`/;g5g4eq68cj<uI!<G6,JUG4m,XsQBlJA.<r8VB_%e+ZqObBvNg;,*4b%ploOeW)BTe0D*%8v_>j,;1-.dzCJ<SZJLt?YFiK?Rh_sVwNw_E3!s6BtD%erm?y*Q,UWm;k"c2&JL4mfPF!s_a/k.IS*Go1hD/Es)R<8VQy.2DmhuV9nSGeOMi#Z-3djk.Y:DhkO0E;XQ_oPHKbtTED0cVgP_Bp`Dx_+!`oJy+BU7VNXGDAL>BYY&:Ehb%1BcKpfMToS@H2Z$ny4upSrs`_/A);Bfz0#6?dt<v"%BzXmSmYI"3qW&m5vnO9f/,ev?rmBQQjK@@$=qp)E!UO6wI5++A9or0T`kRCU5pC;GSh,CTy_o;NgWwV_W6Iyjje6:x9Tj_UTtNQ7wg(qs*T)fua*kDB#8R&m`))1-G(*$X0.n9+v+%gjdn/:&qfoXA*Q_/%SyI`!k(1k<:zr%ZS,LxtrU:nnqz#x2%8d?<)NL!>`v+=An<*`KL#m3E!oHD_zr68V0*X*qHvWv1d9Gi/wp,Z7vzqMSYXk&ywH!&+4S!D&N1U!#D/SBrtS&0@DW,%)(Xjc!VEQDc.CJ8ji8n=Cn?pf0CbHeu6G%uE?6r-k?mr/R+xCrHel6Yh<WhFo7CPkpg4+-LQ`"ZEg9c??8=RC%hLC+l?BdFn._KI,wS=St2k4+uKdtf<4la"b&*H&o"+JMA("j,zr/LyYd@#!$2a:JGRtd!M6%j>+dH?S=B<&1!&Ag)k+HD>AoH/3Qr/va16qW=#jtI@#;8AOt#Fv?;x3c#pY=7$rj&9:`f4h1WI6ijCFa*AaC)2gKp9TvYQw7f$FN)MVqSeaKeauBfV/B>Td_G?$Rqtb7wMXV%GA;59W(7tIaupiV5*SK#Y2@?YK=JLn"_S"w-IlwtRZEAK:FsKoX2b?Eg!B!g@@6#w0?`.SzdusIFeCJkV.#&ic8LdH$UK?:J#=hXHO&Vz:5d:EI0jx*t1+"+=/UNM#SqDFP4/)8/n+-&mkZV3"9_+*S%HBFQf30@Qmhk&2Pe4TDB?&sg:#wY<9b!ja>jBMp::nI,X*/?@eZgm4WF2NtcD3>#:kk<IFwvpc*2laQU+=cMvlU*gf`"99X;gyTK9k**DmxS;BPl3SP5uqMN*$EwLrk(k_C`-Sl3fcWXvI.>.Y.NO:BYBor1jh+gu@46.X39E.:ooP1%7Q>HmZyB)`)e@d>eALp*@QD8gdqHoS_8!OHTdpkbg5Peup5v-EotAtAloH+uVefsqn6Jz/RQF("GldLq,GHwbZ;@"@`$)J16*?8lWFf/U9D>b=FXG*ea:Dyc>M@gE7uiX-#VrWUN8/#p552mG>H6a=gZhDd=df8PK)Vm(pd=I)fua*kDB#8l6x#5?yUUi<G6H6nj"m=DQV/7,`t;AnEV2Fws#r%IZk;0/ozI@tC.zbfqm5"(J-Fl7"g@FdyT`Yi(Lv58m:qd*aoTJmvQ(v/"jm-.YCjyovsVQXRCiyJ_:mw4@mI)r+B@+aX"ajFf%%c8Yb+$h0rpVhL;pE7z5!u?sbGGPn.yQlq9ZY@xAWaqWj+S_-<>_K)(JY2KN)tXWu$)XoC`"6&@J7"YhsPLY7JWSc3)A"ENH+@A=Q2wW"VBk#f*4HSJ"qqnBP_oPd=LB>jSdDbS;ZoBB1qWSPDj1PV:-0o=:>O3AP)KdCA@;+!k62PE*cjga4$j<)O1<$W?c%LacQg2+r!-m(Y#/u-E!h!)C4LEPzqA!M#(4Aa=+sH,/.m69C57"Z)n"=tbAR+1bzKzjM$@PvA&(g3nBj%ydD5h7jg,a#;?shLEKYqSm#,gyzaCr1YrwVM)(_+*I.8;Dy:&9qNYjfn<;glHSF)J(Q/(ecCLwUuzXly*>e%=,UilI$q&LdYkK7GxSc+gt,ck%e3/QE&gw6!6iQ6Yh;rL=v;MOPq%g8:2mU+#V-&m;N9iRfP+!CNXdyqo-UvpelWn/,hKw-@H>8ZT/P3a#rbpH%iN24C;>OtbhQggifB!=@48="$cO4PNAwCj;pOs)kQbv%O`KlWOv&I0>3>+06jncbnQa,W:Se!@rGF_<DQP>bX65.d!ipT:5<j)2OiT+rc9nu`$.;0CeV>M$pfGml#*atB"=Py1MKLDw":biXSbZk2?lUq1jGAVw9K>mk&ESA!&+4SEEx,HVA`S`OPZm98<Y_?"uUO1j<u`*P-utN0p1_&u*IDXXT#B$K)*=L2KN)twK>dbUxM(&ECpiB+gK6OiJo0,KZU(w$tvof+bgX?Qd7:"NOyP1+Xu)kZ!JGON#.pu/gWs+16)aao;<KLa_G31J<?J@3)En<Si2rsg6M8a?a%R"$U10%dY7Zmm;*Bj?Z0zJ#T&8Nn6,iU0>n.&93n)c]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=1914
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
