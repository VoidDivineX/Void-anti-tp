-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf;ooBiR,oVrkb<ASCkiXt-UJ?,t&AL__*iTL)DOzBdD?y3PU5Yg8DbNs"e>_Qt,2y*RL.n<?ZEn:)efH.RjekCV7;_-IY:>L-s;_-plrl!erep<$Qg$G&8Ll0YOuj)9?4Od5D95?`Lri(_.Ao+J;W.!4ap#>ri;C$QgIMN$?52?8qn*"fSaGHSBr,`*lhiJ+"GyCfNs%QF2@IuIo)+HpxTLkwJeDv/%BqT1i:P0Yl2?"aHZ+N)3kTu=aa`wPl!p;X0bsz>e%LB.:P5=kBPhWS"WwO/<)v`w#?adW;g5Z8CY&3AMoHGWRnLnYkJm_DbX2F(IuPgM=.#obu8kO!fjG$;bgHIi*-g,kSVL6?z-4dUG4mBWuf<pCsYM",=,,,ZS<J/tWcL`I!q<d4BGI&hL9G?Kyb+b$@CcC"#nJWPSvtcS>d=B>&VWq(hBWgZE<w7E37@1A48obZ#Sq0wkO0E@zW`%6;LwApnwxNO3dtY$y5"F$`GV6f9"f3d>hzW"<<y7Fdd,-m9t:ODPqEY.X4n+`2eY,UaAOQBYVRD5_@67_+,zPX454z!,DmS!Cve0lzI`VS)jS%Ivimv:1rwEm90o_mV`ra2lEc_YUL)kYQ)N!D7JOF-_$em`.0NwYRSPF2nB35$T6Yol;IEaT??6%:7Gf&)g:KHQh>UBTbDIh;/0hCV-880Ps"DG.G:dCDm=w4nY-aw_L(RSF,GRO3)En<Si2rsg6M8a?a%R"$U10%j-L?Im2wK?2)HX`Gv7EaZ*nB>GPRQn0S2dioX/0asxANoGcVh"2e/!"pn+CZj-Q<j"yNJM+/*qJM&W*`R,,?v(Fb2o$4HCcQmHf-1$U,>%<(!5WIH*aP/6rVGiK+#4%Qa3u`mKja_!V*=GE4>9UR5hkcJo#N7Ft7!%U`n:O-KClWXOYS#asY2kjzVX*5.eYmCiqJ/=7,-_/(N`g,EKOK4fY20H@P6T?%>k&@!PfK6UZ@?f?4!j3d-m9b!Hjv;=9@!l0QrLQ/+qDFs.BHxoL,Cm@`bGgFyq+9%CI"eZp0oEu%KFSPJN"Ap.!IWsC%qzeeSK_;hj;pOY?zywf==ZLsWO%BCF1.$TD1>-Vps?,es>ROKBsLL.F&Di"_Ek!@XMFf<$:cpq6Cj%dm!>97QR0<K?zR6o+d0"9kzOcK-2#?M/s;"5n=:nAXLZV$5Q$%,1mF<wqB_EfZ/n4+;30S<B7F`h]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=983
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
