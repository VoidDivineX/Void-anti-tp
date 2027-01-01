-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$l8u-EupJdq@s:S9&maK?gKc,sS&$p*%"<tY"WQalSFG`_kUY)1@;t+>e)wI=Xs--aE2SgG-@1,Qbqg?Nbu"W=Iy&K$/4vJpKFj.xM%EGh:Scb/)gzP=PU#&7T;Jw@)iO>c?SnNQZ0(F#A>h<),`k,:M0jA8_0!2h6xevZBIS7ue7Uz.`Yiq=&PCc-?%dvqU<kGzTDRyh>A/"G1/$l6fNZOu4m4Ae-xdz)n>KP)Z1PtPA`eoi,?$ph`iy>:t<;(a7yWSs%5+OJMY6!"MuFqH7zi/q"<hQ:NoFy8e0+lXHTpto`N<ZRw/2(*6Kw@E1fMI&Ww0@ppgFuRHx1=0-U/2jh0J*"avr.7At_PT-qjIpKfv",g2HcD%nIqcteL0bX5AIKB=vva-#lwoo@f6=WSPDj1PV:-.yQy?N!?XWg6MYs"zSud,#I/ymZ.oSR&gc=@4z)#%LsY9rgJ@0C;Q!kAOI#/bMzGBv4JWTJ<xq*I?h-D_EDZZYH7(1#!GOG#9;bddyX5%U!p_T?zOMo+!0*NqL$It9a5s`,D/?mrMkTEXR=$VI&AS_I?RaXQ./gXbw:L#:57W.&OmhlR2G#BKAde%8=u6C+?cGePhU<&lwtR42jNS:VeD!qYpMmiHeTU_-`,t!dsrOkpO0)m5zVe_%o<KiOW<=RO5Hcz9tfuZ"?Dw>QkXkxO6vet(NeDcsjx6Iaxla2J"bI%/tjwQuc:nIt_?s-J5+Vg0lOyqL%,$t_("DG##j/-:Ft0In71m4TW"7.!cm$D<GQmF`,y4JB"BPR5bpbJW&kusl7T?9+gW!w3K6n`s#Iu&L?#JG:r&G`9v0$mh2uC9T;M%U6Z@O?97:9GTx$,ZGNrT,E-xdKr3qxer$o`CA`gVAIsjt+`aZRHR)Jh,%P&FX0UX!JlB(gLS)1@D&9gp4*zvh>u5w5xlt@=k21T`IX*4iUYmCiqA/C9i5D2f&sgY,la`13s1R+38(ItyRk%1`0jZU8h:qy!u!a7F;Qk4MeQkLU"(n11lte.SUrGL-7/$:TK/9+UWteppJ`D>3s1p.U-4gam#jFideepBN-:s/47:SC$,dZVFAlqb;W)(SE`3+NonrYf+/:AM_J4e9oen>qUE`G=2e4`*w,/p!cqt&:tvSDso/?bQ"`#;34HTA?8$U"<p*??I*J>;8&8mtQ:d0>enA1oi;aqOcXKoPdFIG/0F*3CpVnQ.-I*_Lu<b<dP#`!BH_gluhvap.dE@&4mk(*B,geSk(PuXO#PREKO.=Vg5tcba2hT-H(`u6@uo-sZ7r)Xn4pk2,Dw,(.LrMg62U3N5xAh"g)wi;p)pJeq?=Yi$<0O&icnTf_;EPqDJ)s/gE=--?TH$v$j6uV@lAVJ=)i1GfGq)e9NZKON4Zn$:wS#7@RxOw8:Vjk$5-I>dbnx*,zj0`FTPAD8M4Z5Bt.:psQ$icY9*<H`i<0FGmu<poBcicsL!*<2F*3COJq)]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=1178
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
