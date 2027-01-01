-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf%o*nneX-_6fLvZY?%vtU4/G%rU8h/pO1:Pm>f=&@rLQCsQ+;f.IFpLQ/8$fXu*5:i_+=$%IZBq;+h"jJoNOt:UT<=d,%:?85<8o0vW(cLY1%pPJ;7&@-<(:.u89B$2w/Kw.Y0-aY<<8+rKRs.A!B(XHD<s`qksfGQh!-i<0ukK$SJ#jfra;,QP_76AMSf)5:JjyidgB0=pxIlCniwWn=(@Co4.<i/+)!/C.J@nZJ82-s,6E/7?F.P>)_YZUDb=%m=m:!!aK746`%sIn9dWRPg1P"HD<gon#G$RYogEjHesjV%sBu9sf8EIMR;Fp/RQ_,>fcazeUITvMW)hx%!RLV"$0QLlYnYsPi3_M<_mHapt5T+rA30t/gWtAANL0+o:z&=_eX!3DmC1b1K+z*N#AsjMb,M87_i%2@#f@iK@R`bwqZ./=di2K.W9?BKv;016joAR(gv!:r2crra(e8q:MpsuHb81xse1wiLw=)R9u62$$t1?5eVvvlM;3zrDiwjh#Rh9dfNS4)-+t>*/uoafX#Hy"bV.K/Gi/qz3dyy6Zo432cTU:&;21FW7x5;Dl;+v_U!#kd<1YcX5CYUtx5@:#ZK`OFE@5$NsJb&Ku!d)bD>V:"4)zyevX=#s_.BtXG)P(i$RuLsLb3<vONoQ.;P8@8>_a.8f,;HtRC%hH9//DuN@-igoIH3#C9*TT)F!:niTX9_PI:<385$V1/4wV7KFj.xMTv(%9U@*K#Y1T4U"W:xMR&-!=di2G+@1#PVwwBz0b6r007Q>cY<vDBsC9_?JujK&6).=t`.sa0L;uZSITbR$!CNq;T@LD3fSBsf)dU"X+?1WQjEJo2,Rbn,,WPt4vB:strgnt,8E7N/I4as5aDxsU_E?TA7#>w,!&h=*sD-efLy>2N@Zm@Z&IFv2cw!PtMpwlWG;Xa3_uin#Yoe$-CvM+o/;!G0`iZ)KiiEoI)3tGw!B%*7g5WKMSahiJ7`(er">z$.j(8ibkUo#0>B!cJn@+6SU`v7VEQ$5r5A4A8wZa1guBX:qIZK,g2+kj)fTU;?e8d7B:kGFM+b-nMQ0PH%UvWER)2VOB?X.m?n;px`D8:ik.!4TspsfGOadgFA0scO2H%mXtppHq6MT=?X=fkYt7"fuQfT#"DLZ"m+(NWyX<-:/wbX8LS]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=941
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
