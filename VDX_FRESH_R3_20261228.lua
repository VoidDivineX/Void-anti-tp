-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$igI<zPIkB37UE$R=igI"T?!0QN6%#?9;Hl;(197Ucp;W>bXv22EKdl?mc9o>u@a+d4Qo6-DbgN*o<sBGtYE_UI>mgu16Gtedz1wFrjzK$9Ua`84?qS4PQAX0V<@FzJY"VS2hRRwU;>(R2<WF!F!7v$wY4,auwlKG2f0o:*K:quk_-i2cz;C8CKY#F%6UB9kbb>DR*mSR5unzU*$EwLhKI/t,Pc8d1MsdpWgJrQbAytHB=w*E,Y(@Jvy2V=aaIZ77Rv??252ebvy(8uN6%($,%LAr&/2R;gkUVYO2bo</9Gv/qRt8nV%@0!CuG>T#%0OHigI<zPIkB37V/OY=igI"T?!0QN6%#?7`&Pg;gxg3QeQZ/kT$(0@Y#RKWzsj,Wvtz!BxjYRDg_#Inf6I0WSGMdI!t4b(RJKKpQpq-Pt*U;"zl;Q<lF+tm"MVjjB;VNI4_E`4%#A_n/9-8-lox15<T9gwYUq*uy4DTJ!;i63d/b5t;qRvO4&-y%!_4Q>DzAmT@(5rvZ(+;+DpLk>:2XcTEY#&EuQmh5a#Revi1GPr#tLW2?lRV5ZbF)a?:hG_FEY4!&+4q)+Q%<NTKi%dZeRWBS.v<=$wcrSZTESQIYmJ121b*ndu%9YpW2t1&,fiF"O)6n;%f%cU$-CJxIrj;n@xMg5cXsOpXeg>FK+-(/q@kl=1("jb%Ob+!sZPdH?-aKI,wS-k`p"4E!P<oCpE;mR?EP4%+;w2IB!"vqOrAg6M>eA8!C57A13grDk_$Ph?/U?>*vN?Sx%c_jgOV-g:v*0R?*NpU2byLdMN)H:enn5ZLk(or!YSctI2M9:0r+9;,qEfhX?nKDV`L6Z_UI?!.sET<"?M:X!e0D*rAVX%)3Yc=,AK1U2v#4A8!laFY0*ZgLJj8<;W9!CWHsV<!F9OPZm9@@s0h"uU+gS$yKYTW5I221aV1VdG5xVrLV..)l,)2KN/5t(2IoYKoi+5Dy&*%PyMck&?img6ao&!bvl*-tup;QnutFl<o!T;5-+%oX@+,W;D2YDr(`lDe+S*oCp0sWSPDj1PV:-G_EziN9+AdKB%pD?bPwi:Ksj(SDE*stb,CD]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=869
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
