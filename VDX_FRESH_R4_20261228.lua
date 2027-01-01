-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$igI<zPIkB37V/OY=igI"T?!0QN6%#?@:=?e!bEO2f5LpCkTI:e=FYl$o:ilwTH3_a:w5N@+g9dQUN8/Tp552mG;IPJ1Jl4uq/T7tl%1xxDiC?x5wpBIs)7BUep;Kz#saG@@<pOfXTRzy.KPo$BjyTGkk<_LsHE5u3D%#(3`cDHri<-%Ka11i6c%>("D6ucd#!;3T@:Et)(@46#TTD7QE#W+0xxEl05X@Wv_7rDVZ,6xJ`_d45!6NDuY+,MZfG;d<KMzH252!TM%GfPLx/=*,*hKQ*AB9PiF(-(NMvH%)/wPWcf3.PSiu4z<rY$*AVM.OW7wRhuBbk56&./5"!DKmgIuVKT,q5*&Ofbg&On6yiZs,qO/jcG(Mi/QUNKOyUyz?hBvhHC,c/U#o?V$y_%V!FD4&1sFg./YdR`:?KB90("zilL4?qRKPQAX0k#/GT)(h_F(.EP6XTRp>D"s@WBraHYnyNacVY5gfI_-%rFHt-QYMm,rftACq6tE4+AYbN+dSt/HUEzMO8THSQ#Ug2$hJkHmJfAgp3a@+CowQ4`a>9=S1Um;$5#&zldpl_Vt&_=zCo01t9tp3gtxM_$T$a4E<0l!/(f9W)lvwuTlwbFf2d39gu(31sn7bSD.)))"F#(LMU(%(w`hh#bEd$o&#(G4ZO<*_VfTQ5m!b<Jc4>719Ltfl1OLu8&9//5nUF/-#Y341U<v:1pANL64kiaQ$vX%<;85$P/2IC;Zi("<mOQ<>/9nMP:#XFz%e<:D<Ph@$A#SeJy&j:5vZK_Vm-gLcuCI(LeY:kd,bV,ZPC5rFl3E/Curh8PbKZ;HO>$%uyAYbVsdSt/HRO,QF?_Xa!+Dn)4hHawE-//;1B0z)6e(-xsnl#EX1W_jn-V-LxaGlMNZgLrz!&c5$9uy/claD??L!Nt37A(zJ7w0/hk#"pxSA3G)0rX8=Y<vGefMB8e]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=762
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
