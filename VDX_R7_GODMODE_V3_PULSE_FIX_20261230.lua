-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf"XaYbk*65DScmN-7@7v*.A`5Fw6ac&Z0itS$R463o9c(8UaU"AJ??mI6A/L9ZZrmnb>6n>FIAK&/7BH@j+8BDe5e;9;4lR?#wYg?l%WXjjCfmw:N(NB(.9yRM7)ex7+STg/:$M4r1P;`cXor,2mX?D0Nl>-REH:8K_S99FE`uO=?-cjtaaH/ZOWN:I"VEQ.S(12r/A;88E,jO+.z.oaotc-x-!6LJ/gdO4$N4ujD?i5X3#eF*MSS6"Y/d)d>5C*Ont-$7A,(:!"E)9RJHXjiyZ:2-YzhYr1+p5pP7>hCUj)2-_/?poT+!jn;3NZJ6t=v<1R2gTH1C`OPHf?*)rs=(QL.1L#86ng)aiH"W_0De&WldYmoTN?-`)e-DGWitGN+gbt3:w@ygij1iMidq/S:ik&R9k*D8?`**q),lr,waS"EUH>b9qY#_eF#_K5i,0=q,(5<m/GVeLfuwkNzD4`+Dz/p!cqt&:tvKZKJR7:U)<*F:1LL(<<sQIcj=+YYwD97:EGR%I$ICv<FJBkGi#WII;xKGeeu2>=s+4xRDHu_nZ0_E.4x(4Y2M!(DExgpUAbSDWW=+idAa?xXoWlX:6QQLVE614l9Fn>IQHXSUMyD>AuG-`=UKbc7cGbxY0gFi=d;%6)hri,h&FOLDUgJTN*I<L7*fiG%V#l>o:M97AawX@4tJUa`ZsEQ$5r4*n;,ZT8,iUb=n61Pki-0o=:>mQN6%PK)Oo;P.q7"?>M0PIseAPn.gL9p=L;@9.W5R1pkO/czSKCQJ_4rlkuO_/Z12F,ZayH%EG3s*PxLOn)%S:5179%6bs-Lwd)JQi/:z(Mi@W><+aGhKK7oC%>NwDkf<UqQLyRQGLTjI(4wkB:TQfUYS1jsH9I08>(ta$s#M$Ms4eAN?RT,7@%>6=bH&5rI)oZibaxj@zjATqox84cS3s.DS(VT-zAq2`-vw7UWAf/CQ>$,=-Zw3QgpXOPlY?3%WUi@I@PeMc<u15S>w-N=)L&bY:;5;v:$pCCufjW6#6>1ZT`@xaEyCN1p7R./4vJhN=_+(e4qZY:pTx-**FbShG3lKKWFVp<-dVR?Z.g!Z1.K7-m(Xg4cqDsZ#@0vwkO0_>B#LiI?,5*q-7fccvKMV=/9aJ93<_"dx.v:ik9xh?@=u@&K_LKgDkhW0C5Uf,_UtSoG%)pUaAObJa+*/.SN)kW>QU;Zh@D199Rp/:kP`qN"1veghipu&:3XM*@w6`S"w-3Ok(y(*a"b9ef*9_O<O)_<<&sc2LsOWsF)Kwa`*(hEKs1z?!6dnNT6_`T?=/#:7Gf&"$0P_Td+q6k_3j7;04n!X#`UXqC2sL7*)2QANOhadJ#+LbxqjIIrp384$dY#d=H94KA<X6"zSfS,#I/ymZ.oSPhkM<:N9q>=FoXTVvzveE2Sq*D+.@#V0fdhTH*o<3E+ca5UhJFv=t%+P2d),7#ciw#uW<CfTz0IQI*=j8t5E>(GR.2`Yz$ZGiu"Y3B9gto9u&Ngj(Q9]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=1214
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
