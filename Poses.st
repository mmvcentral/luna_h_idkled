; vim: set ts=4 sw=4 sts=4 expandtab: =========================================;
;                  [ ルナ・姫木 from ヴァンガードプリンセス ]                  ;
;==============================================================================;

;==============================================================================;
; 勝利ポーズ
;==============================================================================;
[Statedef 180]
type     = S
movetype = I
physics  = S
anim     = 180
ctrl     = 0

[State 180, Final Win]
type = VarAdd
trigger1 = time = 0
trigger1 = Var(50) < 2
v = 50
value = 1

;-------[ Sounds ]-------;

[State 180:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 0, 180+random%2
channel  = 0
volume   = 255
 
[State 180:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 9, 23

;-------[ Movement ]-------;

[State 180:         Round not Over]
type     = AssertSpecial
trigger1 = Time = [0, 300]
flag     = RoundNotOver

[State -2:          Win 1]
type        = Helper
trigger1    = !NumHelper(29999)
helpertype  = Normal
name        = "Center"
stateno     = 29999
id          = 29999
postype     = p1
pos         = 0, 0
ownpal      = 1
size.xscale = const(size.xscale)
size.yscale = const(size.yscale)

[State -2:          Win 2]
type        = Helper
triggerall  = Var(9) > 1
triggerall  = time >= 140
triggerall  = !NumHelper(29998)
Trigger1    = (teammode = single) && (matchover)
Trigger2    = (teammode = turns) && (matchover)
Trigger3    = (teammode = simul) && (matchover)
Trigger3    = NumPartner
Trigger3    = ID < partner,ID || partner,alive = 0
helpertype  = Normal
name        = "Final Win"
stateno     = 29998
id          = 29998
postype     = p1
pos         = 0, 0
ownpal      = 1
size.xscale = sysfvar(3)
size.yscale = sysfvar(3)

[State 180:         Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(5) < 0
x        = -7.5 * const(size.xscale)


;==============================================================================;
; イントロ
;==============================================================================;
;------------------------------------------------------------------------------;
; 登場
;------------------------------------------------------------------------------;
[Statedef 190]
type     = A
movetype = I
physics  = N
anim     = 190
ctrl     = 0
poweradd = 1500

;-------[ Select Intro ]-------;

[State 190:         Special Intro 1, for Iwakick's MvC]
type       = ChangeState
triggerall = Time = 0
triggerall = PrevStateNo != 100191
triggerall = (TeamMode = Single && RoundNo = 1) || TeamMode = Turns
triggerall = !(TeamMode = Simul)
triggerall = NumEnemy
trigger1   = Enemy(0),AuthorName = "iwakick"
trigger1   = Enemy(0),AnimExist(18000)
trigger1   = Enemy(0),StateNo != 192
trigger1   = Enemy(0),StateNo != 199
value      = 100191

;-------[ Sounds ]-------;

[State 190:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 7
value    = 3, 111

[State 190:         SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 49
value    = 3, 112

[State 190:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 12
value    = 0, ifelse(random<500,0,190)
channel  = 0

;-------[ Movement ]-------;

[State 190:         Pos, 1]
type     = PosSet
trigger1 = Time = 0
y        = Floor(-80 * const(size.yscale))

[State 190:         Intro]
type     = AssertSpecial
trigger1 = 1
flag     = Intro

[State 190:         Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(50) = 1
y        = -15 * const(size.yscale)

[State 190:         Vel, 2, Gravity]
type     = Gravity
trigger1 = AnimElemTime(50) > 0

;-------[ Effects ]-------;

[State 190:         Robot Hand]
type        = Explod
trigger1    = AnimElem = 49
anim        = 192
id          = 192
ownpal      = 1
postype     = p1
pos         = 0, Floor(4 * const(size.xscale))
scale       = const(size.xscale), const(size.yscale)
sprpriority = 1
removetime  = 5

[State 190:         Robot Hand]
type        = Explod
trigger1    = AnimElem = 50
anim        = 192
id          = 192
ownpal      = 1
postype     = p1
pos         = 0, Floor(4 * const(size.xscale))
scale       = const(size.xscale), const(size.yscale)
sprpriority = 1
vel         = -10, -2
removetime  = 80

[State 0, Helper]
type = Helper
trigger1 = time = 1
ID = 192
stateno = 192
pos = 50 * const(size.xscale),-180
postype = back
bindtime = 1
removetime = -2
keyctrl = 0
ownpal = 1

;-------[ States ]-------;

[State 190:         Landing]
type     = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value    = 191
ctrl     = 0

;------------------------------------------------------------------------------;
; 着地
;------------------------------------------------------------------------------;
[Statedef 191]
type     = S
movetype = I
physics  = S
anim     = 191
ctrl     = 0

;-------[ Movement ]-------;

[State 190:         Intro]
type     = AssertSpecial
trigger1 = 1
flag     = Intro

[State 200:         Vel, 1]
type     = VelSet
trigger1 = Time = 0
y        = 0

[State 200:         Pos, 1]
type     = PosSet
trigger1 = Time = 0
y        = 0

;-------[ Sounds ]-------;

[State 200:         SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 9, (8+random%2)

[State 190:         SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 6
value    = 3, 11

;-------[ Effects ]-------;

[State 200:         Dust]
type        = Explod
trigger1    = Time = 0
anim        = 6201
postype     = p1
pos         = 0, 0
sprpriority = -5
scale       = const(size.xscale), const(size.yscale)
ownpal      = 1

;-------[ States ]-------;

[State 191:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0

;------------------------------------------------------------------------------;
[Statedef 192]
type     = A
movetype = I
physics  = N
anim     = 9000
ctrl     = 0
SprPriority = 99

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, VelSet]
type = VelSet
trigger1 = 1
x = 0
y = -0.5 * const(size.xscale)

[State 191:         Standing]
type     = ChangeState
trigger1 = Root,StateNo != 190
trigger2 = Root,StateNo = 190
trigger2 = Root,time > 144
value    = 193

;------------------------------------------------------------------------------;
[Statedef 193]
type     = A
movetype = I
physics  = N
ctrl     = 0
SprPriority = 99

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256-10*time,256
ignorehitpause = 1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = time > 26
ignorehitpause = 1

;------------------------------------------------------------------------------;
[Statedef 194]
type    = S
movetype= I
physics = N
velset = 0,0
ctrl = 0
sprpriority = 3

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = 1
value = Root,Anim
elem = Root,AnimElemNo(0)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 80 - 5*time, 256

[State 0, PosAdd]
type = PosAdd
trigger1 = ishelper(194)
x = 0.5

[State 0 ,PosAdd]
type = PosAdd
trigger1 = ishelper(195)
x = -0.5

[State 3505]
type = DestroySelf
trigger1 = time >= 48
trigger2 = Root,StateNo != [0,12]
trigger2 = Root,StateNo != 180
ignorehitpause = 1

;------------------------------------------------------------------------------;
[Statedef 195]
type    = S
movetype= I
physics = N
anim    = 9999
velset = 0,0
ctrl = 0
sprpriority = 3

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, BindToRoot]
type = BindToRoot
trigger1 = 1
facing = 1
pos = 0,0
ignorehitpause = 1

[State 0, Heart]
type = Explod
trigger1 = time%30 = 0
anim = 7023
id = 7023
postype = p1
pos = (-80+random%161) * const(size.xscale), ((-60+60*(Root,StateType=C))-Random%(200-100*(Root,StateType=C))) * const(size.yscale)
bindtime = 1
removetime = -2
ownpal = 0
Vel = 0,-1
sprpriority = 99
scale = 0.75 * const(size.xscale), 0.75 * const(size.yscale)
pausemovetime = 2147483647

[State 0, Heart]
type = Explod
trigger1 = time%50 = 0
anim = 7023
id = 7023
postype = p1
pos = (-80+random%161) * const(size.xscale), ((-60+60*(Root,StateType=C))-Random%(100+100*(Root,StateType=C))) * const(size.yscale)
bindtime = 1
removetime = -2
ownpal = 0
Vel = 0,-1.5
sprpriority = 99
scale = 0.75 * const(size.xscale), 0.75 * const(size.yscale)
pausemovetime = 2147483647

[State 0, Heart]
type = Explod
trigger1 = time%70 = 0
anim = 7023
id = 7023
postype = p1
pos = (-80+random%161) * const(size.xscale), ((-60+60*(Root,StateType=C))-Random%(100+100*(Root,StateType=C))) * const(size.yscale)
bindtime = 1
removetime = -2
ownpal = 0
Vel = 0,-2
sprpriority = 99
scale = 0.75 * const(size.xscale), 0.75 * const(size.yscale)
pausemovetime = 2147483647

[State 0, PalFX]
type = PalFX
trigger1 = NumExplod(7023)
time = 1
add = 0, -128, 0

[State 3505]
type = DestroySelf
trigger1 = Root,StateNo > 100
trigger1 = Root,StateNo != 180
ignorehitpause = 1

;===============================================================================;
; 特殊イントロ
;===============================================================================;
;-------------------------------------------------------------------------------;
; Iwakick氏キャラクター用 (Main)
;-------------------------------------------------------------------------------;
[Statedef 100191]
type   = L
ctrl   = 0
velset = 0, 0
anim   = 0

;-------[ Movement ]-------;

[State 19010:           Intro]
type     = AssertSpecial
trigger1 = 1
flag     = Intro
flag2    = NoShadow
flag3    = Invisible

[State 19010:           Hit Flags]
type     = HitBy
trigger1 = NumEnemy
trigger1 = Enemy,AuthorName = "iwakick"
value    = S, HT

;-------[ States ]-------;

[State 19010:           Return to Intro]
type     = ChangeState
trigger1 = RoundNo = 1
trigger1 = Time = 31
value    = 190

[State 19010:           Return to Initializer]
type     = ChangeState
trigger1 = RoundNo > 1
trigger1 = Time = 31
value    = 5900

;-------------------------------------------------------------------------------;
; Iwakick氏キャラクター用 (Helper)
;-------------------------------------------------------------------------------;
[Statedef 100192]
type     = L
ctrl     = 0
velset   = 0, 0
anim     = 0

;-------[ Movement ]-------;

[State 19011:           Hit Flags]
type     = HitBy
trigger1 = NumEnemy
trigger1 = Enemy,AuthorName = "iwakick"
value    = S, HT

[State 19011:           View Flags]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow
flag2    = Invisible

[State 19011:           Destroy]
type       = DestroySelf
triggerall = IsHelper
trigger1   = RoundState > 1
trigger2   = Root,Alive = 0


;==============================================================================;
; $Id$
;==============================================================================;
