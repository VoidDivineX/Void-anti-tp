-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$emQ"1TY#N)97F5$.@!c7kY(:pKZKx++bs9*7"ybVSA:jUcy8hE>usuppTz_LXsQs,/$L;v6#,PbbqfbIb9w-74.;>;IsK=&dx/cRMVx<7?cjzm:L?>Xm>CNHL?YSg?zgwd+=zuhn9,<&E34a)CMHD<obew=VYpJs@y-ck<KU0vwn:+lQIO4a7`ef%*l=ZFfsQ+2PkgcV*gZ1m&.Pu>j&b-jGP.pzB5L"5o<suac?>g@Az_&DG?r-!wUQD2qN.Fx:Fnjs#WrR1nQOO6iKKxxGAj%?7TU#kx6MzOaaFzP$#*a5_u@mbvN)+16-@_sFYf+Bu_ww;OUb$7,Z2"6(JPp1U&C0DN6CJ+8>7BA&m66"eqA!1O0?+C&rtexZ7$G3UaA_3FM*L;(Py7rv%-O,ayZm:Dfz(?D57s#QJY2kMUu=**E?Uj%;Y@eN6tn0PPV_.$VKjj:4fU*ursVw<W`#g4gOs>inKeKRk,;YI_#/1&0a?4tC@dgP-*bFFE2#9>DnAyTzUGwTGR@85ttdI))NUJpE@ND7He1`!/ThQjR#/jYo@lSJ`7H,5YDd2aEs6Da?s*z#WW.r7rP.jLaQ!!gi>27&;8qM*zvh>rZDBpN32ddCfr"<p9Yy:Y.d!$Cu5De-ZWFMn2o)7XoC`j2n0E-(Pfc&O;zbXevk)s!bdYd"#*gMl=0AIS?W!=>u9vush2CkqH2_UDSD!kBjH0hUNKr2wUazxIZBq;2Nc#cj#zYSQj,+J;nbIg:Q0$7m#@`NKWFx&<-dVR=D9Tnn0gV.F1hVVCOa<CpsYYoVx%sz@yRl0(HZ+jVU%4dm8*"_8r0FQ%7q/=kbe?xU"<p*?v%oI)D?81k?Q:!,K#j*,`bJGvAo_rS+YMV4L(46GGIrfqMQ1MwnGWg8<%N&7zys,lAE,Ae3UUW+c+Oa5_4onRBP&4b@?zv3/u_8n?"`9pmoB=A$7HdF!9oZn3u7PXoC`j2n0E-#xES#d9q7Ne<`(j9K+3m*.&/glXi%jT!=XP97c/ctH:T-XsQDqBDaz2,Cm@`v%HL3q+tFp0oA3)F,tZ$ijhuJe<7DN8XOCy:SDN2dY7Zuk#xdm)(zl)1Iv#9nis?VH-4!7C3E.GY=/Y*V=;>@Bl=Yt/Qf>VbcIuJOup$8:5X52$`51rfs,f7l$iur;jh.B&K_XlTvIJt1#AJP#cVasXedp*W?_;n1Vrzx6:Or%qdg@vcVda28>!fH%6kZ(MtkTJTA6:K@@UjC?"xBpj@.LePHcUH0P5d:n@&GOWv`c)HdmCn3h4)e`/-0&bWfC)Jv5q+#&iD6k)R7lMV@x!6bW29"+_p1e7/#yK;eCY=@Y0Iv&>h6V8:4c33UZp-#2kswy_N;Ub<.`&t!QmIyxX-hn"8Yc`cV-D-rbt.q3z%rDk0pR($i_9o`.5%MPa"WO;XSAAwJcD*8p1ny"Q%abwowFA`=9GEfLKv23JJQ0_/r=g@O?"z1ctYIC9U]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=1183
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
