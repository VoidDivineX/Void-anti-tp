-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=[(.A=2u%(89_*.A+BVksy!@g9MLb3*0fKHqg8=O,J+&&PNMa9udO0=rn?>vGtqnTxpTHN=q4nKi8J28#Cc0&$RmQ0(9=%$HB1/u!ofmmA%Zp,uR?D2)R=h&_peVO)xMS/yI>V0KG%m;UMQeO.MBZi2tHt(3#YC0TCcXZCjHAs<"5Yoe1_*3K0a<US2;opcZ4!4gykd+FlKxgzV(H#/o))wWiTCv7&,O(Q6,bdFApzSx@OMT6k1VB171J1T=`i,m>cTLHVGyb#<0I@@)NR5eZW4Rb+Jt(>D.:N<=uZo7#XP/KP(8G)p`4JS?O:IT$7HCPpAVOyIW7wRhvZ-b2Jv5q+30hBiM:BkIS%uyD"#Nbm@88J&ly3HhNnyIP<g2T=rLyFlY4hljC<+HX,E>NmnZnVvL(diz3/O9:3+Z&3P9kQQNStT=8Yj"f"#N&vnpZM*V"?;z:4$%W:knm#Lch/UD7oP`I?#_YbmNVDwk=WS3JdI$5",9hs#J41PK;Yh>,#39#!Pp1my4XfT`R,s+>>n==DN/KfH%"%Flx3+DkG*Rmzf4EVZ!e!K)M4w4$:3>Zo=*4r/zkt&4sJw#`)u`e;n;3cu(_(=/99="D=3wjCAVLQ,L?G12Latu1)(Rb#*sgE5KgY)c4RPj,4gZOVPf"2+xCA=buItjHjmKg4I;c>E0z4>ZE"*TbD_mkScke+,+n$rsZjgbzQegBEe$:/;6dpYU;uGWSPCt4fj?74@v:+K@P%xRG?j9!,kq"7@x/cnsF$eazdCfBIg%E#r<-`Z*nH=AflYX,C37Yudo@csC:ZdJ<QJU3cn->bXmgIQn8cg=gIFE6WPUpfTQ!6m"KE6<)5Sb&U(:Sj&BtjEmK&"3IF;iowPNAUVcX5J%I?(+?XTub"1YHR%jmoEf;?/3AM2HpM%xNaW.A;AskW!86H-mw;r/t_FCcWFh?6m`8+t#qB)Z&,Omd(3,m,kw;f*`ux%J-Hv8Vo&l1pUM=.#oYg#b+At@J2<L7*hkc-u!Rb)S3;078PtFr.iV#"*WFM"QL14Vv.bOps&_-wKyG;GDp1Jl4uO9ZVKkvHZ"9V-",+aUO_PTJeKS*?U"&PVgX+=a:0q/z8$-fG<C0Px0WW%oEZ``nXC@xtMmI8<zov<WwWQ-g,p$y5"+8XkckwshG4c7".=CeV>M$4lbHT==oKGN`K93GlWsUGdBponR1R1a6,O@80zHrJMz.b(Jq#/POe!]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=980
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
