-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$emQ"1RbJHv7ujR"<L$uqLWh"@YiT>>ATTEV3$yGJv!.B&`eB6uCGAS*hWHKeMRlqW:z!OmJ1l7ill>+!PgeQwHBJ-hIre-or*DQ0_MSykI;WBJ-92j%plrl)b"G-wI#qQM.s_N_LBg3,39Ryu76;8er3.!fUCvV/<+cjb(HZ-)pn6hFl;Zdf8;Aj*!BK2ShM1`$L"BZ;6Z__:=ZJH9QL+;aB<8AZ5b6$Bhs@)jW;?GPJa,Ik,EyDeYlN;Ir&t+*&nhHD</5ZLT,=x#l$KUw=A<YS7wSU>Mr8NpgM?jR)(#`Bu+3V6RiY)U:<MD%6?p+tlyXaMa#$xhG$qii3%XyXQgIsrl@/r`6X)AAIA8H<l=0AEVX+6<JLdQZe$7(9S@=IDK!.h(6#Q.:ZS;s"ZgLxzDG>ih.tpM<OOY7,Zfl_8A8!C5@A+1*Q-I#kSzh5h)jb(g/1v>dQFQN;9"rEe*JiylZ#Sp*VxS-V=iV=pH%mY.ppHq6MT=?X$>Je)%7@//L!N/Liiqfl?@=u@&K_LKi>dEa0w.J//uQmsvaX(VVZ!Wx4T0z!B:/ma_,!3&_dy$Y!,WYb(SvR=h3@_<P0w$3)nx0W)Dde?k#`rbOr%%R21TG,oW2$HK<vKB:9kDE-9YP/p22,Yc#z$1)+b@+%X?I<gIureScmN;?`n19&NJezi*QsAl>nMq=FY4hUN8FpXs-?T/,hKw6"TP2_=&#$vY(DA=*14iJVx52hjNmaK_zBx?bP7&$A=y#jfvwEk#.cK>&W)0(hBWgZdX&8AA3WNHU/16n_<LI`fv9N@z3AM5!rF#WYHU/LWA#A:8K*<9493"d>Id9dwB9X#8w5>9Q>0Jfp@+ZGP1b`;1lB9X*qI3VXN1i:BSVp)3Z#slwmt:Kf&ET;PU5j)OVr1gO9>7N6kiv@?Z%H=+3%)m;N*RS#a?M2iI5:VcJQmWt5?BCug:m6$D::`.Jt#qltfu1Jg4!"`x5Kj>#HATAQnE%S<Hn-tuB-ShnQLkYldAEM#6TeC-)HNw:4<:xm:Y%y9fejM<odtc8s)CQOwn2+Ufffr!,>e5*Zi>Faj=;,8mkmy*N#j<uw295s0?6s6ivVxBNmE2T"J.Qt(vnyp==bY?t`H`hjvG>D#nV%sx&PK;/K%!IOV"#NBtWS#W1LeB"#+)GDc##8.&fo%@&Cv*k3B/dMfov9/Jc=,c42>w&%I?P5?jCU:iwtLD4<IWj`!A(@wf8R67K@qh:@_ufh=cVPSkA/82R(sji-rTc+X+1eXYi?+GA/C9i5D2f&ua"WSY1l@vEk2CN?wyvifSa:oM:c2"9tfuZ"?Dw>kAKtTNo2RG>`S(Vsi:lor)ux-.Jtl)"eB!5c07@qQ3q"eIy&,u/4vJpKFj.xPN0.A&tvhY7@Rw_e:hGmQF!3a:2!0A=@G,bn/jE/%`X.b5`WTMwebMVb_U)+(Fj-v]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=1158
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
