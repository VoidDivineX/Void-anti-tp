-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$emQ"1uv*nUIYdk/$sgAFh3@(lNQ@.ZDGFIA3m.*elXtOaMw_nv3JD.1n>%GfPs"&%38(=R(SyLqhVc0"QEa<i=)>D!"+jY+rF857b:a4O+`Odg?aK@kmy*N/j<uw2"e$N&#Upl<s!4<>G.<Yf5D2=9v&)90_i$abFIiv65*%#Tg,tlYVtX,f9uZUI6(T-GKhGfHSC+":*hM@"))O9PoS;=nE3-.dG)(L>n=;Z<Yoy?l;Y$?S4AB+Ff6Sc>qN7>-&4T2q"YZnEf9;kxgiYZ-@%/+`*b+FJiGJ8NQKg*4/:jLUYbq#rqD!JA-2Yi--ZVM=tCiK2YKYf4F-G+V94Ll;f2d!fL>%X3+BKji6b<*ac6CQ.S>w-N>%#*anzLc`W:rZqEWu?c4+9Sga/KezUWkNa4-,&.4A8x+jHE/+PMCp_B5:HR<lErnQ,tWyK=:by&Rf=n=>ct<n6ydL-dvBt.QtM(tffZGVS11pD,?A103T%YvwKK2MvC8?6w4?B*F:REOpmToW5IQ/*K=BJ>@;Q?mw"J`A?Yz`,CE7cWI$+)cYW-MJ`7N(.97@.X3o91_FCYI8W<;M&4NLVgO9DxL!NK2?XoG%)bqFFiFCZ/d5T(1Fz@ToX*7C%b#1F$0DLUa6$DFnp5(7SvY<BG2+yTZ0.br/M;x_HM5aSP9TeA;(LT:bQlUI(PH)+@;DEWknzLXttVl`,Bx224-@I":ZT/P3_2$Kl1LPqS4%Atxft*QkNy=j&8xhT=7zoscSKhxrj;pOY?zywf==ZLsWO%BCF1.$TD1>-Vps?,eV>yZ!5F7uVH%HMvjdX9VhKjXZC0=tE!ALD$g/J+XR+`DE)(?xw)EE%0jd1CjBbN@WCHxbXr9r)uc:QzYA_$Wf4`HE8S#QIJ]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=715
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
