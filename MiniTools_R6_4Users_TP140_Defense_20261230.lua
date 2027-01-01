-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=[&l%41o7/(UusQiHDmBwn!`cO6q+LPsfN,W/6blT?8Mf72v!qDzRb)T<++A_(UG+T<UzZ)M?2av84F_aBc*J-2tc9@Q4,BKf2ITwKhmjN"Ny>Rz?&s</,$)TejgaX=Phk5=?yU=W(.EOQXQIUXFlnq6&6q&Inyq+JsD-dd>B#Li(pJgbdss6RYGUo;(2#tz/nBp5nrQp+dmoOQBu/!X9nRpkOMi#Z-3djk.Y:Dhm-fv@rZ:qJA#MKbIZexh`iZ)M`)p*9<lPy$$TY97ev&`?L>M!j@W*F&+AFesm:#blQK.YP,Uhy#X?_P;W4tnr-G+sp4En;Dv!:"Zs!4/l7UE1V%PPpkk%&SqOOKz&>Eli0(17JziFWSVg2HcD%nIqcteL0bX5AIKB=vva/8r3so@f&(WSPDj1PV:-.yQy?N!?XWg6MYs"zSud,#I/ymZ.oSR&gc=@4z)#%LsY9rgJ@0C;Q!kAOI#/bMzGBv4JWTHBOq;3jR<ctC:4WPSm0K9;Q.5"xQ12dy+iGL)j@V8UP-4*$"m2tUC289"_kq&L>grWIHBSVZ)oEB>kCxI?P46qk&$M_FCE.9Ird&$V%x#dyc*1gh/H-=I!*=&/D;.M"Y7!Om==;ASyILn?XQQpf0DKJa,cYHZMKCayMR@Pht@u2+x_3-C%(&d#P.NTAHNd>GQ*?-)DvHlY!27NMw/1&icUUt*M8NXsQmbC:cbJ@pR8etqXhBbzjoPHB6Xa2GP0JeoIeqgiYa,:7g5"0ujuJt`Dn0bwuq&Do:<`1//K>U;!oO:=gMg%xe)virzT+LD0Rs-WhG0D4CSsb<aE,QnJlV%=hwK%7qUdO5YUWL"DCA+*W.+=ciJ2u&=VB1#>!.#9<TDr3qLlU`apyI+Ze,!,U60ql#Evbvo6:*m"45!@f=6h3`@8T%gai&2Dk?+y;;ePiFZXS"e<r->$9Tndu>AUZRIcA,4e#-@rwfvXa%vXn37#J;TZh")wFBOW<LVfLdve9TeD->ZW=?iYjW%O/jcG+cy4_oUi9Q`fu(2,HH_NANx0JkiaPtvY,"E=%"ej4B5U,d=H9KKA<X6"zSfS,#I/ymZ.oST=XqJ#SepF&j:5vW<8D#D5WdK@x-eQO.jwP]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=894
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
