-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf&l&0qfTPx>K_%ZX@?g5a*+*T;Qm5rhZkG9S+-amJZ`*b5tv%ED46o#(13yDTiV+&=PI:<3?_(#(DElb(s)kUPUvA9<H_`pE@?GiyL=<rbS.G-2=)<"G/4t57UCg8n4QWjP5A<p&VItgIWw$58@yyyR0M=gZx8reULyHcL8r3$k6(TTbpq:_ZU!q0ZAMQp?==HI9jdl#d1<#:&IocX5b-"D_vmlS9-LHb.3D<@kY1Q*tqe_<m&ORK@=fi+VT@CSB`%FpT@$;Vy7TU#vlwSrxS@,gP2j)NElD"IIYpMsR<rP0rBitj8Yl)-ka`(vJEM;qw94:Y:NRyn6Us8wj!b=ea5Ga"im9k.UMw_i$=DWJgfB5UPoPW_WA"YO8/9xQ6siru4tYnw)JW>E"IsKHgj@:Egh20+w:7g5P,,#?;d".v#MR&-/=di2G%l7t+YnCZ$0daATBKHK5uk1d0V=ECe5Doy=1Khi$tC/*eP7>f)99u-46Xl?wT?w6Zd!m9c>>I=`(G$FFPNMPlFlo9J2d+#wo<T>cV=czkK!RQ<GE<cnrJMz.bCiz$*KZJu(JQjfKF-_Gc6iu5BP&t&?"u%Pg2FWoPGp.CEAJm)oUhCJpfuC#.)kp(F+6`J`/gSPa+*TnBVnG((6)OUf6Rg7j_&#f@?p-E<F-iziFD`Hk_3iK;04n!X#`UXqC2sL7*)2QANOhaiuGsaZhq+rDmU4U.saf3j#xNxMT<47$:)*0"#"2$l$TWHMXi+0?@-1K:Mo/UZ1+!*A`hNl5CQ.4v%PbqqJxNPF-E*"3d-SPbbV5AONg/u&3&.s>DI>VT`ZPeLwvvL6Rf*ZFY>OST<YyYEp4z/+yanng#v9_N"kwS;#4WW5#);Jvpp#7aZJo!;PN#V!BI3vi/5&0S)1@B"A$Yl7wi_9m9@a8S@,gV4EEaPW?unJdPi))#,uSb1oJ"fvX2UfXoV=5G)evO(LkQrdz9r(fKHq$9;"o5,"W"=iE5b5TwWVr958QLUF/#mXs-?TIB/"FEB.-vc08R/S#;)j4`wcU2D,sAgnUC9Ns7AE$:)*;"#"2$l$TWHPny0:(GsZy*-#$wZgm4WF2NtcD3>#:kk<IFwvpc*2laQU/R)AAbe0nYK_J*L"G"M5*CuW"mSn5uSDbOR*Gt!v$?p:+hKK!VENjAk7tgX9]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=951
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
