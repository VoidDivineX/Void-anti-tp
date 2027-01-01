-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf&ibVWd=M,xT"gGz%!@.D&Na0>iGK.jOjXZX95%!%tIt#9`$0n/HffKj4Fzt/SO!60`AqA#:m!XnA2SOmuwg(bbC#)BEGiA35vszbs)RKQdV8C8!?Rp;(+m@Mn6?Ud4QWjP5A<p&VItgIWw$58@yyyR0M=gZx8reULyHcL8r3$k6(TTbpq:_ZU!q0ZAMQp?==HI9jdl#d1<#:&IocX5b-"D_vmlS9-LHb.3D<@kY1Q*tqe_<m&ORK@=fi+VT@CSB`%FpT@$;Vy7TU#vlwSrxS@,gP2j)NElD"IIYpMsR<rP0rBitj8Yl)-ka`(vJEM;qw94:Y:NRyn6Us8wj!b=ea3MhBclxHkjS?BI:++Jh/si`.6p2A_9C;K9hDkf9Vw?qp1b>4oLFIRq!2MobafssrVh35Ft$::On7@RwVe:hGmQF!3a:MfAa&/Od*pmZilCBKbf-@/7`bmv/;n0fK4+a-uq4A%f!u_-LbR)_CR*1UHA"@%Qul&8X`SC+J>+>J85$o%ahTBocnBW/`x1Mtp/w";0!KFi+>1BYH9I>8>hv>>gdw9Qq<$#?XZ7t@KWMz`d>LEWAs9Tbw?#?8!2lYZ@Md4PWs21aULWB(GzYq%S80EL+q-$HJ?bc`!Vu?y`x=G43V;29IXuUwfVNq!h79VX)Z;hCxyk_OlLkaOo,9.Mm#sk(0*r+x9TIAm!O@pR8btqXhBbzjoPHB6Xa2I7;ZeV"!NNStVB7t@U_!(3R1l%4Uxfi:XA%NV7F;j?-B_K3`y-mj$M.<rUJYCT;vV=Vqu3Do==H%mZ?i*%GidWuVA9p)#,%5>?:fTz0XQK50n(N!Ab$6-@XT<8/1BZ6nz,CEOeb26gBrYuy4*W4i9@80zHu@n%zM_xzYAOo,F,=Mz%txMe&U"cdd=Ie&@"<_#)m;*-XQG34L-yw."s-QinUz6DQ.0":j2KlDTsyS7,XmQx+F$OEr(/`FWg62U3ScmN/:qy"#"+aCak@wiMPrX2B8;0*tp!vLwv:>nyBvHS.-?vntoCpT;mR?EP4%+;w2IB!"vqOrAW_#pGDl1b/1rS;HiJ#VrM6*H.=Dm7Z*$dwYXRy;A6+v&=Bk2d0ubv$Ua(e8gBtY1_FIe=1uzOU.QhEx+"GZ7C7%;;bYJH*l]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=925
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
