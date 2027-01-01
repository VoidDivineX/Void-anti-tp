-- VDX encoded distribution (reversible; not encryption)
local _abc=[=[!"#$%&()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ_`abcdefghijklmnopqrstuvwxyz]=]
local _map={}
for _i=1,#_abc do _map[string.byte(_abc,_i)]=_i-1 end
local _data={
    [=["x4v$e2sj/TWrJB5@USf#rmZNN=GD3fK6x<8<qdI!c7q2iJGP0TXVJ`6SW)L_=vFgu5BA(!rb=o0RgHfeC@xOq%k:%6YW4g",5i+q/`rDXJbbwF+gk1@?GiyKzziaS.G-9=)<"G1LCZY`*bme6)Kkr/8GQ)oX$_A_ID3PBsIVZ02Gcp_NyVJhdBm56cJ;G!@o,:L?`.tQi`;P6Z_<O#TWQ:LVt+?AHM6CGVMZdZT1nCXT6Pv..H#Y1Rc6,Z4$@uraz05**s-E,:hUhd=(7"c5eb?@Xc2K&/DhMiJ649LT7pL0P4@8guHT2vN2=Y61<SK-zYimoH@a6YKy,06#CsK3%;+!NW$.6fHU&K9;"oU;hLSxf4ojJPhUDF<KK8AedTOSoQK9RC:a%I3,cTcw-pN_a?%CwI#saZ/!B4OijfJUgi>K)?XIvv7u<yuU!?2rl<4lM:2XNC&hxJFUz,9(Agqu=4esy!V(MuC_i@Tl5y?:ECRoYu`B$9wL;uZo:0DJJ#;,%ofsZX?PmBEZ<AAvo$o9PEQk=>SBZ&mb/SA.JoWAq?aGZl`Gm"$C"w9,XazBiaX3988<KvpU9tb?hfqF%zgow@u*2-gZ=!?@WS,)qxQLV6/4Fs`xuLJpHY3XRf1srOY-"q4,`hBE7bx#<-5>ktW&m5v4O9f/,ev?rmBQQjK@@$=qt8QBfOOb)Y>aVvrUFiW@X8t0e/+`AK4#*RYnY7gcw2w-mD4#e/F,41IeK%C!OT23i8xRHG""8sZjgt>OSZsLM=!?It&/2FFXQhRT4KXP+JLVF1UOQ1-V=B/n2g,nW3CqJ*bX65HQ/kW1#!7iv8Y9Ocn7uMFiih9p>EUey$q!y2TClnqFlo9J3B9U$v?v:euZY=pA#(`>1kNwysftndpo/.U&49"p=/B:cev#(sTzb_d)n+OE?!XJ*sfg32ie%k4(,`Hep6hBdYmkgbBZ"JTF!0iYp3ISYcU$-=EzsH3$sglQN#ID4jZUZ":qy!u!a7F;Qk4MeQkLU"(n11lte.SUrGL-7/$:TK/9+UWaJk+n_Klq%Dm0tuJP/z_eUJT&e;N).?&py@7s(FUU"X_bbxf$p))!q2/sc,dZn#LaHMNZa/87YCr3ajC`,eDm4`*w,/p!cqt&:tvQ-fmo(M,,#"z9oqfr"=wTztXI+*2NzHa;9y]=],
}
local _char,_floor,_xor=string.char,math.floor,bit32.bxor
local _out={}
local _limit=938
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
