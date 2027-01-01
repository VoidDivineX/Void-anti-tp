-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$emQ"1NMm)W>b*w90kKJ7NrME`l@9+s+`x2x;nM;UQltIwPI`0b+)5_spq=,dX9+!yC;ItH6$m!0t-a@maC4AFGDujv(hvU,L!JFab9NG-EGhM`3CFCFonh%3Y0E<G%Nc=M8:P<LZK_V/-gLcu*JiENki&4msv-qJB:XhgHB%Dh_NZYaMvE:b>)Zns#<j97d_(OOU>o,)?CO*G(KvRwhIgK7=pxIUCniwWn=(@Co4.<i,K/@MA!<ypYl2;tafpkM6x=NT"dNcNTyZ(Sm=Gqz=iTU(74W!Mn9dWRPg1P"HD<gon#G$RYogEjHesjV%sBu9sf8EIMR;Fp/RQ_,>fcazeUITvSb"Bw"F/m5@A=Q2wW"VBk#f*4I5+5spS9umoPEFLCu5oVDlUyUtgsjm`h?ztIz#A:1M7@`goIKRKZBr%?VoXH+aUOTS0#TSKCfio&52d`<GQZ8r_"RWHGZ!!.>1Z`r2w#Q`_TTtBt,#yGz4?3x6Yv&g4##1(J-CL7%4yahm.AAUEyZA=Ez)w+!09Nm9sqlC#m4O1NpHSUHa%zXRD%%J_:mw4@mI)r+B@+aX"ajEi;pb,W63voNkSyj,w(p=J1%c=fJcIg0)UljVxo&-YIh0nZqLUba)=60=HTb-Ul:4bbL95_d_5(AOvE&(Li@Idz9r(K?<8s$p`$@(s;+Ber!C5l;`)GCpbDPYy),koS/R6IAm!//O<11ue)34bvY#.-%IlsFg.(tjHLrwL?"?(:7QM887eH(b!k>NwjK/c=Y4T`$vn4"W9X@!E4egbD+-hmr3.!fbasm@@yz=nDnU`wc<!IKQnJlV%=hwK%7qUdO5YUWL"DCA+*W.+=ciJ2u&=VB1#>!.&KLYNuc`IlXS&bfJzN`e1i&dar-B/;aZ`D&7TIC8%ptB7gQ)$yd"p2b=?@s,"ELgJgkUs_mR_j7(q?XMXb*PJpo!n6JZnhJF)etNpPC@*ut3woJy,*P?;XtIft)+uKa0-*"_cGi(02Vmk8Y)aPiFa`!Foseo;4rkYmnUKCAmcI-@H5kw-n@0a?%Cw2mn&oA7$pQi-HXJRG=xL:7QM887eH(PTT(ePhznS&Q7us*H,S#`+9%8.Du/,0SND6w_5_oux$ZE4`)L@&KC1s_ECe3a+wA==,CFo*l>-9h1xbsPm(t!;j#sJ=cm2bhh#8MENH8(3ID1/a7EeWV?Di4GhHJr4af.*ZnzbklwquQ]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=974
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
