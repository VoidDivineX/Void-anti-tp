-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf%lP/Rj@j=YK`*3u#=Rom"Zd?Gm:XDzNtX12;MBIxshm(oa=HN(4qkgDJM7=6STS5/`AqA#:m!XnA2SOmuwg(bbC#)BEILq82FIf?oQKUDb>4hd#Tku3;1NJag*OS=BXWsg*JeswoC6Q!VY/_ZBm<hr6B=EPq0O7SLyQVU9up("+(#71d>_ysSCX(B7;y:n,:GNSjata0EO>>k1IOpzc.pP>x,zt5/%C&+1RiP2v<y,Pq2wzV)O/MN"_MS)g,_;4jA?;4Bm_:f"z@TnpKJ-db=uxu12(ytgVezWWv(6sB$eT;"cozCVu3M"qMtfuF$eFWD3J=`g62U/_m=g&EEebt2dV,.q%.MOS?A=s?>FVNrn>#yV#5&kDrl)P4e9G.o;"iDtX_@ODO_9%=fqsPd=df8PK)Vm(pd=I)fua*kDB#8l6x#5?yUUi<G6H6nj"m=DQV/7,`t;AnEV2Fws#r%IZk;0/ozI@tC.zbfqm5"(J-Fl7"g@FdyT`Yi(Lv58m:qd*aoTJmvQ(v/"jm-.YCjyovsVQc81g`A_$Wf3(ek2i)M)zT%Iz%GYO(&9uv2_lzR"JiBYj47TUdA";i5Gk#"pxR0W?;11vi<rn5Z@pk)_PCtB2X-zAq*c#ks@Y7#9tFfonv(R5xeZ6SO$fT5mc7ZVj9/y*#+u6Rd`bX8_iA1sg=te-H=oPW1.DQ/9H0S9c(tHShkvWiV-DN9>D2+U8uhmukOK_zBx!ALBQ#X58pPTT(ej=ipQ9qCvY*HwcLpkeKWC;Q"S)EkahoWAvVn0=ke03Q6rGFTR.v?MY@MvC84"<z$@%=qE!mYuSOiZ.yQA;<9P=`0MpTH(JoEMjlX-z>Ziqp1iiacb=D0"3J$-Xk(/wVVf)r0OP!)iI+z#=!sAgoxf4S%lPJ+(Kd<&T_U4j@0=.PHcUHDiF;yaI+7zXT#B-J_Lt2F+-BJusJl!sZ>cZCp4);9Mj"RLd>ZYONoQ."f,Z0)5D7pcvkr@l64BB>`S(Vsi:lor)ux-.Jtl)"eB!5c07@qRkJPjFIis13+Z<7enkuUKaT95$:)*1"#"2$l$TWHPny0:(GsZy*-#$wZgm4WF2NtcD3>#:kk<IFwvpc*2laQU/R)AAbe0nYQ/L&y=asCP!BZwyOwTQZR+%zm?#BuU;cKljbX8.j]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=942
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
