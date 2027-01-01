-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$igI<zPIkB37UvCW=igI"T?!0QOvc-N7ylMx.qY!EjcwhSQdRLF+*;Uko;4rkX5D;JB=vva"eB!7_:l#RNoxH8:2#HMD*MTpQ/x`Hk&@5V7qiQy!(3R1w7=z%K<euu!eXhP+?x!4XR<>@Bvq3?4e9xhud=wswqe,Q5*VVA5?(hYor!VCa=pGa:rkux"zc7tkYCkMPl=woAMSXy5:JjyidgB0@k$V<*k(%VlH2U!vX`a#-2#%wBtSsmrI`p`YNM;G=,3-h8M4C?wSJnOdPqTQ&5/vx#7q;Vk@;WnOkMnQ,c9j9n"i)RVvNmzA%*va2M=i>nQ@=;YTUkgEM`My928<&i)Twocu;#w!b<5M@A@=+f4=aMRC%hH?y.Tjp!;rh`gU/,.B87T13yEjaqN:ZoS`yg1jVKw6:x9Tj#xBrK_yni?=@yc+&:LXfTPUxRburH&6/>`+xG<OZ0(k.-q-Y_4ZvzYwYLz4_/Q+/?XK/1,#hNefjL>ThKj@t&s+wQ8Y9NNe<&Y;L<xrd<)5TMFdaB@iZs%bG4lpa,b)J9p?wCG`FoewB)RYA-Vz&Hn9QurnP,r+<M>EM8QqZzh3`@8gpt4.7A):@?T1,URB+Tb`E&$pE@4u-dHe`@U`dF_BYaTSD1P?OazjiuYM.`/IZ&E2&mIeasF:@_d6"ep.9JY5I:47Pl5U%bNtWRq:M=F.uc/@lYowl#/h6nnEBwl<eC@K.upTp5D40,ZIy$HkhL_0de;O!#?%N4t;40CvU!?AEa?p>;*A9Bm%Rt%Pn6pFJAAwJj5Bt.:psQ$is=0m.HAr;v3d-Z>ri<-%L=G$n#!IVjAYeK=W_6bxPmAD96y+QH*gX%>jdCnaFnRfGHxQ08psogVc=gM31VSCy4,H4L_0_X.Z-LIsGG1%$:idz$N"1veN7!z.@?>1)9LF/%k$f&hQDkx<2d3bZO_B@gpf/%4Az7Th$RUGnjze2FT<`G;6v2>)!Cp.,k)TZ9ScUZn9nuxL(k/5CRAq.yRbv52=FY4ho$z+TYn&LfIFw27BQ#>,SU=f8mQb0JE1)t.4gvb!N!Q_noP<3<]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=854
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
