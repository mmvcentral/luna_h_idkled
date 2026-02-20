; vim: set ts=4 sw=4 sts=4 expandtab: =========================================;
;                  [ ルナ・姫木 from ヴァンガードプリンセス ]                  ;
;==============================================================================;

;==============================================================================;
; リフレクト
;==============================================================================;
;------------------------------------------------------------------------------;
; リフレクト (立)
;------------------------------------------------------------------------------;
[Statedef 900]
type     = S
movetype = A
physics  = S
anim     = ifelse(palno=12,901,900)
ctrl     = 0
facep2   = 1
velset   = 0, 0

;-------[ Movement ]-------;

[State 900:         State Type]
type      = StateTypeSet
trigger1  = time > 10
statetype = S
movetype  = I
physics   = S

[State 900:         Attack Dist to 0]
type     = AttackDist
trigger1 = AnimElemTime(2) < 0
value    = 0

;-------[ Sounds ]-------;

[State 900:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 3, 120

;-------[ Effects ]-------;

[State 900:         Shield]
type          = Helper
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Reflect Shield"
stateno       = 7700
id            = 7700
postype       = p1
pos           = Floor(-6 * const(size.xscale)), Floor(-230 * const(size.yscale))
ownpal        = 1
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
supermovetime = 30
pausemovetime = 30

[State 900:         Shield]
type          = Helper
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Reflect Shield Effect"
stateno       = 7701
id            = 7700
postype       = p1
pos           = Floor(-6 * const(size.xscale)), Floor(-230 * const(size.yscale))
ownpal        = 1
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
supermovetime = 30
pausemovetime = 30

;-------[ Hit Defs ]-------;

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno = [1,6]
reversal.attr = SA, AA
pausetime = 0,0
sparkno = -1
sparkxy = 0, 0
p1stateno = 901

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno = [7,11]
reversal.attr = SA, AA,AT
pausetime = 0,10
sparkno = -1
sparkxy = 0, 0
p1stateno = 901
p2stateno = ifelse(var(20),4910,4912);930

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno = 12
reversal.attr = SA, AA,AT,AP
pausetime = 0,ifelse(EnemyNear,Pos Y>=0,10,2)
sparkno = -1
sparkxy = 0, 0
p1stateno = 901
p2stateno = ifelse(var(20),4910,4912);930

[State -2, HitOverRide]
type = HitOverRide
trigger1 = palno = [1,6]
trigger1 = AnimElemTime(2) < 0
time = 1
attr = SA, AA,AP
stateno = 901
IgnoreHitPause = 1

[State -2, HitOverRide]
type = HitOverRide
trigger1 = palno = [7,12]
time = 1
attr = SA, AA,AT,AP
stateno = 901
IgnoreHitPause = 1

;-------[ States ]-------;

[State 900:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1

;------------------------------------------------------------------------------;
; リフレクト (立) 成功
;------------------------------------------------------------------------------;
[Statedef 901]
type     = S
movetype = I
physics  = S
ctrl     = 0
facep2   = 1
velset   = 0, 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S10,5

;-------[ Movement ]-------;

[State 901:         Pause]
type     = Pause
trigger1 = Time = 0
time     = 18
movetime = 18

[State 901:         Anim]
type     = ChangeAnim
trigger1 = Time < 13
value    = 900
elem     = 1

[State 901:         Ctrl]
type     = CtrlSet
trigger1 = Time = 13
value    = 1

[State 901:         Invincible]
type     = NotHitBy
trigger1 = palno = [1,6]
trigger1 = Time <= 13
trigger2 = palno = [7,12]
value    = SCA, NA, SA, HA, NT, ST, HT, NP, SP, HP
time     = 1
ignorehitpause = 1

;-------[ Effects ]-------;

[State 901:         Light]
type          = Helper
trigger1      = Time = 0
stateno       = 7710
id            = 7710
postype       = p1
pos           = Floor(0 * const(size.xscale)), Floor(-160 * const(size.yscale))
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
ownpal        = 1
supermovetime = 30
pausemovetime = 30

;-------[ Powers ]-------;

[State 901:         Power Add]
type     = PowerAdd
trigger1 = Time = 0
value    = 150

;-------[ States ]-------;

[State 900:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1

;------------------------------------------------------------------------------;
; リフレクト (しゃがみ)
;------------------------------------------------------------------------------;
[Statedef 910]
type     = C
movetype = A
physics  = C
anim     = ifelse(palno=12,911,910)
ctrl     = 0
facep2   = 1
velset   = 0, 0

;-------[ Movement ]-------;

[State 900:         State Type]
type      = StateTypeSet
trigger1  = time > 10
statetype = C
movetype  = I
physics   = C

[State 900:         Attack Dist to 0]
type     = AttackDist
trigger1 = AnimElemTime(2) < 0
value    = 0

;-------[ Sounds ]-------;

[State 900:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 3, 120

;-------[ Effects ]-------;

[State 900:         Shield]
type          = Helper
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Reflect Shield"
stateno       = 7700
id            = 7701
postype       = p1
pos           = Floor(10 * const(size.xscale)), Floor(-140 * const(size.yscale))
ownpal        = 1
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
supermovetime = 30
pausemovetime = 30

[State 900:         Shield]
type          = Helper
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Reflect Shield Effect"
stateno       = 7701
id            = 7701
postype       = p1
pos           = Floor(10 * const(size.xscale)), Floor(-140 * const(size.yscale))
ownpal        = 1
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
supermovetime = 30
pausemovetime = 30

;-------[ Hit Defs ]-------;

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno = [1,6]
reversal.attr = CA, AA
pausetime = 0,0
sparkno = -1
sparkxy = 0, 0
p1stateno = 911

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno = [7,11]
reversal.attr = CA, AA,AT
pausetime = 0,10
sparkno = -1
sparkxy = 0, 0
p1stateno = 911
p2stateno = ifelse(var(20),4910,4912);930

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno = 12
reversal.attr = CA, AA,AT,AP
pausetime = 0,ifelse(EnemyNear,Pos Y>=0,10,2)
sparkno = -1
sparkxy = 0, 0
p1stateno = 911
p2stateno = ifelse(var(20),4910,4912);930

[State -2, HitOverRide]
type = HitOverRide
trigger1 = palno = [1,6]
trigger1 = AnimElemTime(2) < 0
time = 1
attr = CA, AA,AP
stateno = 911
IgnoreHitPause = 1

[State -2, HitOverRide]
type = HitOverRide
trigger1 = palno = [7,12]
time = 1
attr = CA, AA,AT,AP
stateno = 911
IgnoreHitPause = 1

;-------[ States ]-------;

[State 900:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 11
ctrl     = 1

;------------------------------------------------------------------------------;
; リフレクト (しゃがみ) 成功
;------------------------------------------------------------------------------;
[Statedef 911]
type     = C
movetype = I
physics  = C
ctrl     = 0
facep2   = 1
velset   = 0, 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S10,5

;-------[ Movement ]-------;

[State 901:         Pause]
type     = Pause
trigger1 = Time = 0
time     = 18
movetime = 18

[State 901:         Anim]
type     = ChangeAnim
trigger1 = Time < 13
value    = 910
elem     = 1

[State 901:         Ctrl]
type     = CtrlSet
trigger1 = Time = 13
value    = 1

[State 901:         Invincible]
type     = NotHitBy
trigger1 = palno = [1,6]
trigger1 = Time <= 13
trigger2 = palno = [7,12]
value    = SCA, NA, SA, HA, NT, ST, HT, NP, SP, HP
time     = 1
ignorehitpause = 1

;-------[ Effects ]-------;

[State 901:         Light]
type          = Helper
trigger1      = Time = 0
stateno       = 7710
id            = 7710
postype       = p1
pos           = Floor(10 * const(size.xscale)), Floor(-150 * const(size.yscale))
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
ownpal        = 1
supermovetime = 30
pausemovetime = 30

;-------[ Powers ]-------;

[State 901:         Power Add]
type     = PowerAdd
trigger1 = Time = 0
value    = 150

;-------[ States ]-------;

[State 900:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 11
ctrl     = 1

;------------------------------------------------------------------------------;
; リフレクト (空中)
;------------------------------------------------------------------------------;
[Statedef 920]
type     = A
movetype = A
physics  = A
anim     = ifelse(palno=12,921,920)
ctrl     = 0
facep2   = 1

;-------[ Movement ]-------;

[State 900:         State Type]
type      = StateTypeSet
trigger1  = time > 10
statetype = A
movetype  = I
physics   = A

[State 900:         Attack Dist to 0]
type     = AttackDist
trigger1 = AnimElemTime(2) < 0
value    = 0

;-------[ Sounds ]-------;

[State 900:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 3, 120

;-------[ Effects ]-------;

[State 900:         Shield]
type          = Helper
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Reflect Shield"
stateno       = 7700
id            = 7702
postype       = p1
pos           = Floor(18 * const(size.xscale)), Floor(-220 * const(size.yscale))
ownpal        = 1
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
supermovetime = 30
pausemovetime = 30

[State 900:         Shield]
type          = Helper
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Reflect Shield Effect"
stateno       = 7701
id            = 7702
postype       = p1
pos           = Floor(18 * const(size.xscale)), Floor(-220 * const(size.yscale))
ownpal        = 1
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
supermovetime = 30
pausemovetime = 30

;-------[ Hit Defs ]-------;

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno = [1,6]
reversal.attr = SCA, AA
pausetime = 0,0
sparkno = -1
sparkxy = 0, 0
p1stateno = 921

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno = [7,11]
reversal.attr = SCA, AA,AT
pausetime = 0,10
sparkno = -1
sparkxy = 0, 0
p1stateno = 921
p2stateno = ifelse(var(20),4910,4912);930

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno = 12
reversal.attr = SCA, AA,AT,AP
pausetime = 0,ifelse(EnemyNear,Pos Y>=0,10,2)
sparkno = -1
sparkxy = 0, 0
p1stateno = 921
p2stateno = ifelse(var(20),4910,4912);930

[State -2, HitOverRide]
type = HitOverRide
trigger1 = palno = [1,6]
trigger1 = AnimElemTime(2) < 0
time = 1
attr = SCA, AA,AP
stateno = 921
IgnoreHitPause = 1

[State -2, HitOverRide]
type = HitOverRide
trigger1 = palno = [7,12]
time = 1
attr = SCA, AA,AT,AP
stateno = 921
IgnoreHitPause = 1

;-------[ States ]-------;

[State 900:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 51
ctrl     = 1

;------------------------------------------------------------------------------;
; リフレクト (しゃがみ) 成功
;------------------------------------------------------------------------------;
[Statedef 921]
type     = A
movetype = I
physics  = N
ctrl     = 0
facep2   = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S10,5

;-------[ Movement ]-------;

[State 901:         Vel Stop]
type     = VelSet
trigger1 = Time < 13
x        = 0
y        = 0

[State 901:         Pause]
type     = Pause
trigger1 = Time = 0
time     = 18
movetime = 18

[State 901:         Anim]
type     = ChangeAnim
trigger1 = Time < 13
value    = 920
elem     = 1

[State 901:         Ctrl]
type     = CtrlSet
trigger1 = Time = 13
value    = 1

[State 0, Gravity]
type = Gravity
trigger1 = time > 13

[State 901:         Invincible]
type     = NotHitBy
trigger1 = palno = [1,6]
trigger1 = Time <= 13
trigger2 = palno = [7,12]
value    = SCA, NA, SA, HA, NT, ST, HT, NP, SP, HP
time     = 6
ignorehitpause = 1

;-------[ Effects ]-------;

[State 901:         Light]
type          = Helper
trigger1      = Time = 0
stateno       = 7710
id            = 7710
postype       = p1
pos           = Floor(18 * const(size.xscale)), Floor(-230 * const(size.yscale))
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
ownpal        = 1
supermovetime = 30
pausemovetime = 30

;-------[ Powers ]-------;

[State 901:         Power Add]
type     = PowerAdd
trigger1 = Time = 0
value    = 150

;-------[ States ]-------;

[State 900:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 51
ctrl     = 1

;==============================================================================;
; ジャストディフェンス
;==============================================================================;
;------------------------------------------------------------------------------;
; ジャストディフェンス (立)
;------------------------------------------------------------------------------;
[Statedef 930]
type     = U
movetype = H
physics  = N

[State -2, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

[State -2, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
value = 930

[State -2, HitBy]
type = HitBy
trigger1 = !ishelper
value = SCA,AA,AP,AT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = !ishelper
value2 = SCA,AA,AP,AT
ignorehitpause = 1

[State -2, NotHitBy]
type = NotHitBy
trigger1 = ishelper
value = SCA
ignorehitpause = 1

[State -2, NotHitBy]
type = NotHitBy
trigger1 = ishelper
value2 = SCA
ignorehitpause = 1

[State -2, RemoveExplod]
type = RemoveExplod
trigger1 = ishelper 
ignorehitpause = 1

[State -2, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 1,1
ignorehitpause = 1

[State -2, VelSet]
type = VelSet
trigger1 = time = 0
x = 0
ignorehitpause = 1

[State -2, grv]
Type = VelAdd
trigger1 = Pos Y < 0
y = 0.8

[State -2, grv]
Type = VelAdd
trigger1 = time = 0
trigger1 = Pos Y >= 0
y = 0

[State -2, VelSet]
Type = VelSet
trigger1 = Pos Y >= 0
y = 0

[State -2, PosSet]
type = PosSet
trigger1 = Pos Y > 0
y = 0

[State -2, StateTypeSet]
type = StateTypeSet
trigger1 = Pos Y >= 0
statetype = S
physics = S

[State -2, SelfState]
Type = SelfState
triggerall = !ishelper
trigger1 = Time >= 80
trigger2 = !alive
value = 5050

;==============================================================================;
; ジャストディフェンス
;==============================================================================;
;------------------------------------------------------------------------------;
; ジャストディフェンス (立)
;------------------------------------------------------------------------------;
[Statedef 950]
type     = S
movetype = I
physics  = S
anim     = 950
ctrl     = 0
velset   = 0, 0

;-------[ Misc ]-------;

[State 950:         VarSet, Damage]
type     = VarSet
trigger1 = Time = 0
v        = 31
value    = GetHitVar(Damage)

[State 950:         VarSet, Life]
type     = VarSet
trigger1 = Time = 0
v        = 32
value    = ifelse(var(31) > 9, var(31), 9) * ifelse((palno = 12), 2, 1)

[State 950:         Life]
type     = LifeAdd
trigger1 = Time = 0
value    = Abs(var(32))
absolute = 1
kill     = 0

[State 950:         Power]
type     = PowerAdd
trigger1 = Time = 0
value    = Ceil(var(32) * 5.0)

;-------[ Sounds ]-------;

[State 950:         SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 10, 6

;-------[ Movement ]-------;

[State 950:         Not Hit]
type     = NotHitBy
trigger1 = 1
value    = SCA, NA, SA, HA, NP, SP, HP, NT, ST, HT
time     = 1
ignorehitpause = 1

[State 950:         Pause]
type     = Pause
trigger1 = Time = 0
time     = 3
movetime = 3

;-------[ Effects ]-------;

[State 950:         Just Defence Effect]
type          = Explod
trigger1      = Time = 0
anim          = 6100
postype       = p1
pos           = Floor(34 * const(size.xscale)), Floor(-206 * const(size.yscale))
scale         = const(size.xscale), const(size.yscale)
sprpriority   = 10
ownpal        = 1
ontop         = 1
pausemovetime = 20
supermovetime = 20

;-------[ States ]-------;

[State 950:         ChangeState, Guarding]
type     = ChangeState
trigger1 = Time = 0
value    = 151  ;130
ctrl     = 0

;------------------------------------------------------------------------------;
; ジャストディフェンス (屈)
;------------------------------------------------------------------------------;
[Statedef 960]
type     = C
movetype = I
physics  = C
anim     = 960
ctrl     = 0
velset   = 0, 0

;-------[ Misc ]-------;

[State 950:         VarSet, Damage]
type     = VarSet
trigger1 = Time = 0
v        = 31
value    = GetHitVar(Damage)

[State 950:         VarSet, Life]
type     = VarSet
trigger1 = Time = 0
v        = 32
value    = ifelse(var(31) > 9, var(31), 9) * ifelse((palno = 12), 2, 1)

[State 950:         Life]
type     = LifeAdd
trigger1 = Time = 0
value    = Abs(var(32))
absolute = 1
kill     = 0

[State 950:         Power]
type     = PowerAdd
trigger1 = Time = 0
value    = Ceil(var(32) * 5.0)

;-------[ Sounds ]-------;

[State 950:         SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 10, 6

;-------[ Movement ]-------;

[State 950:         Not Hit]
type     = NotHitBy
trigger1 = 1
value    = SCA, NA, SA, HA, NP, SP, HP, NT, ST, HT
time     = 1
ignorehitpause = 1

[State 950:         Pause]
type     = Pause
trigger1 = Time = 0
time     = 3
movetime = 3

;-------[ Effects ]-------;

[State 950:         Just Defence Effect]
type          = Explod
trigger1      = Time = 0
anim          = 6100
postype       = p1
pos           = Floor(32 * const(size.xscale)), Floor(-126 * const(size.yscale))
scale         = const(size.xscale), const(size.yscale)
sprpriority   = 10
ownpal        = 1
ontop         = 1
pausemovetime = 20
supermovetime = 20

;-------[ States ]-------;

[State 950:         ChangeState, Guarding]
type     = ChangeState
trigger1 = Time = 0
value    = 153  ;131
ctrl     = 0

;------------------------------------------------------------------------------;
; ジャストディフェンス (空)
;------------------------------------------------------------------------------;
[Statedef 970]
type     = A
movetype = I
physics  = N
anim     = 970
ctrl     = 0
velset   = 0, 0

;-------[ Misc ]-------;

[State 950:         VarSet, Damage]
type     = VarSet
trigger1 = Time = 0
v        = 31
value    = GetHitVar(Damage)

[State 950:         VarSet, Life]
type     = VarSet
trigger1 = Time = 0
v        = 32
value    = ifelse(var(31) > 9, var(31), 9) * ifelse((palno = 12), 2, 1)

[State 950:         Life]
type     = LifeAdd
trigger1 = Time = 0
value    = Abs(var(32))
absolute = 1
kill     = 0

[State 950:         Power]
type     = PowerAdd
trigger1 = Time = 0
value    = Ceil(var(32) * 5.0)

;-------[ Sounds ]-------;

[State 950:         SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 10, 6

;-------[ Movement ]-------;

[State 950:         Not Hit]
type     = NotHitBy
trigger1 = 1
value    = SCA, NA, SA, HA, NP, SP, HP, NT, ST, HT
time     = 1
ignorehitpause = 1

[State 950:         Pause]
type     = Pause
trigger1 = Time = 0
time     = 3
movetime = 3

;-------[ Effects ]-------;

[State 950:         Just Defence Effect]
type          = Explod
trigger1      = Time = 0
anim          = 6100
postype       = p1
pos           = Floor(45 * const(size.xscale)), Floor(-240 * const(size.yscale))
scale         = const(size.xscale), const(size.yscale)
sprpriority   = 10
ownpal        = 1
ontop         = 1
pausemovetime = 20
supermovetime = 20

;-------[ States ]-------;

[State 950:         ChangeState, Guarding]
type     = ChangeState
trigger1 = Time = 0
value    = 971
ctrl     = 0

;------------------------------------------------------------------------------;
; ジャストディフェンス (空) 落下
;------------------------------------------------------------------------------;
[Statedef 971]
type     = A
movetype = I
physics  = N
ctrl     = 0
velset   = -6.25 * const(size.xscale), -10 * const(size.yscale)

;-------[ Movement ]-------;

[State 950:         Not Hit]
type     = NotHitBy
trigger1 = 1
value    = SCA, NA, SA, HA, NP, SP, HP, NT, ST, HT
time     = 1
ignorehitpause = 1

;-------[ State ]-------;

[State 971:         Guarding]
type     = ChangeState
trigger1 = Time = 0
value    = 155  ;132
ctrl     = 0


;==============================================================================;
; $Id$
;==============================================================================;
