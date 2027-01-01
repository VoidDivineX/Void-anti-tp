-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf"XaYbg6Dk4ON4Qv6buHj;hl>/Qm_*zfPV!u%1jAGZ_z8!WvkSj:%Tx.#c:hQj2")!o-wf*=)Xow!yUeox5:2`ih(gM)fMwW"#nJfPSvtcWSF%Z*C*PE$r/*Grxv66/ZOHM,ABvGwxk<hcZJX?I>msr3cC6<tB+DMN3V+,7%+P)#7BPVh+r$Pm7xtE#8Q(f9rhJXkV3RJ3WALp-qjo,ajQ=)YgeVOGOCA*AXEU;vrBkxtEfI+F+(Xd!Cw#$uSu"hKaT&aElI0b)*L%>sH*H;VR3laFh?*c`8+t#p*Qa)0y0F@4EFkw`b:UDu@AmA;iWAi7>DG?gNU$GM<(E49TL_H+abhRiGK.gQdp%T+*DtsqnsxshD1;WCu>Jg4)PD!YVgMwUXr9&JvgPBFbA&"eTv`Pg62Gq$:CIj"#"2$l$TWHSFO"B)0KDN(+M4I_gY$MDT.2YA494jbMzJNv3d-MI_0b#HVqngr&)G"Lw!QL8v5hL6XcHuhm8<`U!6.88LZd$$6,P+m:=Js9Dg?G"%.,#lLySJP7Rav2>=s*4%`XBW<nA!ZO<"-;m$&g$9z@2d5AgBL>2"%?Bz4P="W:%m;N-hU9L_.CmOjguKH:OWWbmbHmc=S?#Av9`%lNga$f0n8p*qV-%3#sn9<c(`JwfR>eil";hc2)kAUh`S>Z)7>BG$JZ"fAma)tRMByH7a0Q@/ttHSqxwV_W;Iyjk6IsB9BKHUtaP1HDv;,bv;7uEvsj+zA)Y3E_F<,h>Q:PEFvus,N!/*P;$0PFFGo;>p%s@u)-F@ntK/P`aic=kyK`?l:#$=M!59/&qIdZ!VVPmD-:;j#g@%2"8pMY-drF1s4),a,m@r2WwEXTgapI&V%_@y49CX4Khpr-xfz;3:G?$V81cN#7@ON?+m()f>@l&.?!IiGJ8NQLVZ<12/uRYCHkcVY`@H#2BPF-UkS!bbL95WYF+TCq3NQ#x3F`LY(pgM:iyz$u-x2!aHtDRBfamk#iRVF,3V:V.Xe*`hF%fE35Gf-@Q;lw"c?.`BC&*Iy&Q(FgRG+j*2S#NSu%3?&q7Z?c(`OmZNs*M7M9i&7!ln<Gus*N?I#&/h$yr$R"/Lpr92gW5_LA@y-Gf/vdfGx8r11LwM_g7$r$t7$7o=ke)Zji(;8*+>J8.Ha;&R]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=937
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
