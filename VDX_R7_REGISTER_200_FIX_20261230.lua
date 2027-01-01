-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf(f#MTfLyVQLYSe3:8E.>(j<GILUXT4Ra?*+;iTt.spVjgYoZZn.0/ce0SF7StfNnmR0iaL4-Y?,1keIWKB!A+NQiO)"E*)t)h!:RiJ$i:M6+86>)!u9(/0#Xn/MupJ>S_o4+9u6owQAdwrBiXHBOq;*K=6Bk_-i2Vr`f8(2#u(1,sy7q.K$;d!S:RJ;_-.97#x;Oli&b$J0#=-zA=fl+C.KVr`T(Azr)Y.?YaBx0@#%XNAgT8>;#T$:UK!m"ky3K`EED>eALp!Ybamn66:VR%Z,Z0q"4;s7RKLwj..n6LWA5COqM*s@pabaZg)P/74hT>"Yv!eW7gUNX,<c(S3Va.@,97ev/@qWm3PcI_VnErkHOtO:sVYC:jYr-CK!:e@6PCoSNY$/R6*t1Q)?+Xn`@`NSu%/G#?T$0u2aEt`Dn0XQTO$:M<R%&hxl=ZLYeHCVZ+x4zW)<prJZV`F5J*IZT,v<Kr2BwUGy"Qj=V)*/SUI+$hy!gPxr(mR4F:<-3Ja=dj.bTvfgREp$8W0P=FIoc0$Nnr_h_Jzt9t.T.18u_nQju#GIC&4sMb:p03Ff9;l#giYZ-7t0E<9Keo%jBm2TN3m*&/:m52Ybq3ybz/gODZPODD1FzQoT&o.s@cV(2/aAU&takrh2V15evC6S:qH>0(r<h<c6EYRRI.63<``KUsh5,h`+$y*E2l.=2)rt%o;"cn_eX!3F.(VOIuMd+eOOUCRGxI?$<<e$4?q@EU%m,>jAyHA=*/Y*)j`%EYNP0aE4trm-t9otY<)lxsF:*`Bu1e/HcXM`pgW7PQ/TzV%!7=R+%wP&Lwd)JQi/:z(Mi@W><+aGfPD2kENH`v.pRk0o<%s`W;ZDO0X6DlAX3Be`&$NyZ/u:n!%,3&$9xB&Mux83TzKtb&nZ4$?"wwTtc:X<mTt-I,e(?>n"hZUpk)_PA`+8d1nBM.pH("&X45)ZHuE%7""J&HLdPY6mX5Cb949UL(KN,Ajv=aXNm8a:$oTf8rLzu)Y6CqL/%@"#@wcRMn"@&TPk%!WD2w:j2GFjMjHM4sL?"?(#aAe##Xf94jf(*4wqW,L:G#OR=";C4q,zbhAfY*;5C,o_Yvd+t`Gf.H2fEiW4B<4Qc8zBbhKg<jCOjLE9uQ*nl"46MU>oVJ>B!%>+DmAyhHawE1$YDn3iCCKowQ4`VZ)2yJ$VB/.9Cc5_+"4;w:LkI<MQ%_8YIlvM;P+5UUZwF&myO?*c(0AjC`5@TX4LJ-ZF*kXdq*zbAgREA_r,a6@sE>v!%smXoWI71Iz>."`x5Kj>#HATAQnE%S<Hn-tuB-ShnQLkYldA958Tsn?oD4Y4hJXB>k+xDbJ5Yn"@&TazPX/J;Mn`4B5C*oPrnHg6Map7qiw5!(3R1iIlf;PH:Y>:O$.g6u%f@YOujDFJq:H,`$@dnyZ1OVx,peFIhve1KfK2bScg+RlcO+%"4*W8Xkckoo)vLmYRLsF!&qa+!jEFhavjmB"C_u-zp"lqp1YknlHa!B!!0O4a!CurIAoYX5uG2!!Vzr!IWbclB);GhAH-ABS.H.>xp@xS052oQEIz62C<h:s-XW<V"8#j3Q7&=JMzzPn;%f%cU$-CCS_6d9OUSOZ/DtFno6U27@8>./y*#$u6Rd`bX8_iA1sg=kJJ6FWv0prDr(Db.wnt#teppR_,%hoFI(L`/4vjxhl5xVMv:sJ:kJ1V+b-nMdOm$,M7jc5:m81Y#UgIZctx?g]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=1393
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
