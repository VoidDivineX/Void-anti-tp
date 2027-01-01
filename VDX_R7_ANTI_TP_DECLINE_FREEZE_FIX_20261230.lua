-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf%MxPXs@dFffTg3c6cJuO(jLa4QkEvKONhG8HSKZCpqY(xV7FYyGQ!,xJM@zRV0"(pmYh<XI"=?"#rmN>Tbeh7bV,pIH:Cpg-sD.(s(Cb4a>k2CC5>y;4B)SKMAFxM3RYLXHqaV+Z"Nt6_i@SV8oGVV*aqoytWp?4QK?9s=bmyX%xbr0l%62TR*vVU?"nuX$ojcFiEZoZCs3$!21T;5hp7VIW;?GPJa,Ik,EyDeZ.d>Is,mRy)n/CU!,l:RfsF-;l$-Io#DamX(fK;wl7&<?e0+YT)(#lAu+3V6RiY)U:<MD%6?p+tlyXaMa#$xhG$qii3%XyXQgIsrl@/r`6X)AAIA8H<l=0AEVX+6<JLdQZe$7(9S@=IDCugus/tjwgsItWP_+:E:Is)682,ql+N7/c=MW1j%?<u<b+&b=BdxrMkSZrhH:2W7V&IYSyq%_Z2/GIC?5<jEewYUq*uy4DTJ!;i63d/b5t;qRvO4&-y%!_4Q>DzAmT@(5rTDRjj>A/"G=")hzk@!ogF83>w.xt?cotQP3VYK#v1a58N,_FK$x0.aNp.!>X;oa)w:JE43vTM@$dZ&zi=J7JY#8XV?RB*CyTZ*sF@o;MWYWWD&plAdL0=?Mt6:F>8rJxLqX;04hI!r%w?vr.jk&zS%g.8n"9UUA7;p)q4eq?=Yi$<0O&icnTf_;EPqDJ)s;>r-Q-_sC#v&Uknraj`b3D`/u.tg55f6JlWMV,5S!IWgCBte35b*2E&SdzN39.eV>*#z_GXRDy#.KP:n/:&qfn$;tQVy4IV.TwhyIAI-5pgm(Cfk=QB7$rj&9:`f4mZxOYkXDos*@FET1jxHZQ)mh4>4qOk-A,#SqQ:ZIr-./_1X2v0.9t/.aAeJ_aa#e&7z%V?>)@DhMu,7TL>K-A&;93a&KqwCMq9Z7Q*itJ12.GkVeU`tYiiF(-k_5Q2lXJkwVD)*a+*0cG)f4w98q%!hlbwvnw6a!>@D?a>@9X7g*7-`OJlex=G;#fUN8+fXs-?T/,hKw6"TP2_=&#$vY(DA=*14iJVx52hhkbMMv:sJ?&pxP=`k>kU!?B&K=8JQ@W-ep%O/L?q)?9XA%F*.,`tFSZ#@C#wkO0_>B#LiI?,5*t?p*qL=!0R7")xp*eBuEfr#kGM;50?+=D>t$o%aNTBocn/FB_s7t.#,]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=949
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
