; vim: set ts=4 sw=4 sts=4 expandtab: =========================================;
;                  [ ルナ・姫木 from ヴァンガードプリンセス ]                  ;
;==============================================================================;

;==============================================================================;
; 超必殺技エフェクト
;==============================================================================;
;------------------------------------------------------------------------------;
; 超必殺技エフェクト (SNK, 通常)
;------------------------------------------------------------------------------;
[StateDef 5335]
Anim = 3035
sprpriority = 5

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

[State -2, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = 7, 15
volume = 255

[State 7541:            Explosion]
type        = Explod
trigger1    = Time = 0
anim        = 7550
postype     = p1
pos         = 0, 0
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 3

[State 7541:            Explosion]
type        = Explod
trigger1    = Time = 0
anim        = 7551
postype     = p1
pos         = 0, 0
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 4

[State 0, Helper]
Type = Helper
Trigger1 = Time = 0
StateNo = 5336
ID = 5105*IsHelper(5105) +5335*IsHelper(5335)
Pos = -1*(Random%8), -10 +(Random%21)
OwnPal = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 0, Helper]
Type = Helper
Trigger1 = Time = 0
StateNo = 5336
ID = 5105*IsHelper(5105) +5335*IsHelper(5335)
Pos = -1*(Random%8), -10 +(Random%21)
OwnPal = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 0, Helper]
Type = Helper
Trigger1 = Time = 0
StateNo = 5336
ID = 5105*IsHelper(5105) +5335*IsHelper(5335)
Pos = -1*(Random%8), -10 +(Random%21)
OwnPal = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 0, Helper]
Type = Helper
Trigger1 = Time = 0
StateNo = 5336
ID = 5105*IsHelper(5105) +5335*IsHelper(5335)
Pos = -1*(Random%8), -10 +(Random%21)
OwnPal = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 0, Helper]
Type = Helper
Trigger1 = Time = 0
StateNo = 5336
ID = 5105*IsHelper(5105) +5335*IsHelper(5335)
Pos = -1*(Random%8), -10 +(Random%21)
OwnPal = 0
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 0, PosSet]
type = PosSet
trigger1 = 1
x = EnemyNear(Root,Var(58)),Pos X
y = 0
ignorehitpause = 1

[State 0, ChangeState]
Type = ChangeState
Trigger1 = EnemyNear(Root,Var(58)),StateNo != 3095
Trigger1 = EnemyNear(Root,Var(58)),StateNo != 5150
value = 5340

;-------------------------------------------------------------------------------
[Statedef 5336]
Physics = N
Anim = 3036 +(Random%4)
SprPriority = 5

[State 0, VelSet]
Type = VelSet
TriggerAll = Time = 0
Trigger1 = IsHelper(5335)
Trigger1 = FVar(0) := ( -3*(Random%101)/100.0 ) || 1
Trigger1 = FVar(1) := ( -4 -(Random%21)/2.0 ) || 1
Trigger2 = IsHelper(5105)
Trigger2 = FVar(0) := ( 3 -6*(Random%101)/100.0 ) || 1
Trigger2 = FVar(1) := ( -3 -(Random%21)/2.0 ) || 1
X = FVar(0)
Y = FVar(1)

[State 0, Null]
Type = Null
Trigger1 = Time = 0
Trigger1 = Var(1) := ( 1 +(Random%10) ) || 1
Trigger1 = Var(2) := 90
Trigger1 = 0

[State 0, AngleDraw]
Type = AngleDraw
Trigger1 = Var(2) := ( Var(2) +Var(1) )%360 || 1
Value = Var(2)

[State 0, VarSet]
Type = VarSet
TriggerAll = Vel Y > 0
TriggerAll = Pos Y >= 0
Trigger1 = Var(2) = [0,45]
Trigger1 = Var(1) > 0
Trigger2 = Var(2) = [315,360]
Trigger2 = Var(1) < 0
Trigger3 = Var(2) = [180,225]
Trigger3 = Var(1) > 0
Trigger4 = Var(2) = [135,180]
Trigger4 = Var(1) < 0
var(1) = Ceil( -0.5*Var(1) )

[State 0, VelMul]
Type = VelMul
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Y = -0.3

[State 0, VelAdd]
Type = VelAdd
Trigger1 = Pos Y < 0
Y = 0.68

[State 0, Trans]
Type = Trans
Trigger1 = Time >= 37
Trigger1 = Var(0) := Var(0) +24 || 1
Trans = AddAlpha
Alpha = 256 -Var(0), Var(0)

[State 0, DestroySelf]
Type = DestroySelf
Trigger1 = Var(0) >= 256
Trigger2 = Pos Y >= 0 && Vel Y > 0

;------------------------------------------------------------------------------;
[StateDef 5340]
Anim = 3040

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

[State 0, DestroySelf]
type = DestroySelf
trigger1 = AnimTime = 0
ignorehitpause = 1

;-------------------------------------------------------------------------------
[Statedef 6500]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0
velset   = 0, 0

;-------[ Movement ]-------;

[State 6500:            No Shadow, Invisible]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow
flag2    = Invisible

;-------[ Sounds ]-------;

[State 6500:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 10, 11
channel  = 2
;volume   = 255

;-------[ Effects ]-------;

[State 6500:            NoSprs]
type     = AssertSpecial
trigger1 = 1
flag     = NoBG
flag2    = NoFG
flag3    = GlobalNoShadow

[State 6500:            Hyper-Effect Foundation]
type          = Explod
trigger1      = Time = 0
anim          = 6500
id            = 6500
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 0
trigger2      = Time = 5
trigger3      = Time = 10
trigger4      = Time = 15
anim          = 6503
id            = 6503
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 1
anim          = 6502
id            = 6502
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 1
anim          = 6504
id            = 6504
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 98
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

;-------[ States ]-------;

[State 6500:            Remove]
type     = RemoveExplod
trigger1 = Time = 48
id       = 6504

[State 6500:            Destroy]
type     = DestroySelf
trigger1 = Time >= 48

;------------------------------------------------------------------------------;
; 超必殺技エフェクト (SNK, Lv2 (でっちあげ))
;------------------------------------------------------------------------------;
[Statedef 6501]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0
velset   = 0, 0

;-------[ Movement ]-------;

[State 6500:            No Shadow, Invisible]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow
flag2    = Invisible

;-------[ Sounds ]-------;

[State 6500:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 10, 11
channel  = 2
;volume   = 255

;-------[ Effects ]-------;

[State 6500:            NoSprs]
type     = AssertSpecial
trigger1 = 1
flag     = NoBG
flag2    = NoFG
flag3    = GlobalNoShadow

[State 6500:            Hyper-Effect Foundation]
type          = Explod
trigger1      = Time = 0
anim          = 6500
id            = 6500
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 0
trigger2      = Time = 5
trigger3      = Time = 10
trigger4      = Time = 15
anim          = 6503
id            = 6503
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 1
trigger2      = Time = 13
anim          = 6502
id            = 6502
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 1
trigger2      = Time = 13
anim          = 6504
id            = 6504
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 98
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

;-------[ States ]-------;

[State 6500:            Remove]
type     = RemoveExplod
trigger1 = Time = 48
id       = 6504

[State 6500:            Destroy]
type     = DestroySelf
trigger1 = Time >= 48


;------------------------------------------------------------------------------;
; 超必殺技エフェクト (SNK, MAX)
;------------------------------------------------------------------------------;
[Statedef 6502]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0
velset   = 0, 0

;-------[ Movement ]-------;

[State 6500:            No Shadow, Invisible]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow
flag2    = Invisible

;-------[ Sounds ]-------;

[State 6500:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 10, 11
channel  = 2
;volume   = 255

;-------[ Effects ]-------;

[State 6500:            NoSprs]
type     = AssertSpecial
trigger1 = 1
flag     = NoBG
flag2    = NoFG
flag3    = GlobalNoShadow

[State 6500:            Hyper-Effect Foundation]
type          = Explod
trigger1      = Time = 0
anim          = 6500
id            = 6500
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 0
trigger2      = Time = 5
trigger3      = Time = 10
trigger4      = Time = 15
anim          = 6503
id            = 6503
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 1
trigger2      = Time = 7
trigger3      = Time = 13
trigger4      = Time = 19
anim          = 6502
id            = 6502
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 1
trigger2      = Time = 7
trigger3      = Time = 13
trigger4      = Time = 19
anim          = 6504
id            = 6504
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 98
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

;-------[ States ]-------;

[State 6500:            Remove]
type     = RemoveExplod
trigger1 = Time = 48
id       = 6504

[State 6500:            Destroy]
type     = DestroySelf
trigger1 = Time >= 48

;------------------------------------------------------------------------------;
; 超必殺技エフェクト (CAP, Level1)
;------------------------------------------------------------------------------;
[Statedef 6510]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0
velset   = 0, 0

;-------[ Movement ]-------;

[State 6500:            No Shadow, Invisible]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow
flag2    = Invisible

;-------[ Sounds ]-------;

[State 6500:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 10, 10
channel  = 2
;volume   = 255

;-------[ Effects ]-------;

[State 6500:            Invert BG]
type           = BGPalFX
trigger1       = 1
time           = 1
invertall      = 1
ignorehitpause = 1

[State 6500:            Hyper-Effect Foundation]
type          = Explod
trigger1      = Time = 0
anim          = 6500
id            = 6500
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Foundation]
type          = Explod
trigger1      = Time = 0
anim          = 6501
id            = 6501
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 0
trigger2      = Time = 5
trigger3      = Time = 10
trigger4      = Time = 15
anim          = 6503
id            = 6503
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

;-------[ States ]-------;

[State 6500:            Destroy]
type     = DestroySelf
trigger1 = Time >= 48

;------------------------------------------------------------------------------;
; 超必殺技エフェクト (CAP, Level2)
;------------------------------------------------------------------------------;
[Statedef 6511]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0
velset   = 0, 0

;-------[ Movement ]-------;

[State 6500:            No Shadow, Invisible]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow
flag2    = Invisible

;-------[ Sounds ]-------;

[State 6500:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 10, 10
channel  = 2
;volume   = 255

;-------[ Effects ]-------;

[State 6500:            Invert BG]
type           = BGPalFX
trigger1       = 1
time           = 1
invertall      = 1
ignorehitpause = 1

[State 6500:            Hyper-Effect Foundation]
type          = Explod
trigger1      = Time = 0
anim          = 6500
id            = 6500
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Foundation]
type          = Explod
trigger1      = Time = 0
anim          = 6501
id            = 6501
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 0
trigger2      = Time = 5
trigger3      = Time = 10
trigger4      = Time = 15
anim          = 6503
id            = 6503
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Flash]
type          = Explod
trigger1      = Time = 3
anim          = 6510
id            = 6510
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Flash]
type          = Explod
trigger1      = Time = 3
anim          = 6511
id            = 6511
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Flash]
type          = Explod
trigger1      = Time = 3
anim          = 6512
id            = 6512
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

;-------[ States ]-------;

[State 6500:            Destroy]
type     = DestroySelf
trigger1 = Time >= 48

;------------------------------------------------------------------------------;
; 超必殺技エフェクト (CAP, Level3)
;------------------------------------------------------------------------------;
[Statedef 6512]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0
velset   = 0, 0

;-------[ Movement ]-------;

[State 6500:            No Shadow, Invisible]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow
flag2    = Invisible

;-------[ Sounds ]-------;

[State 6500:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 10, 10
channel  = 2
;volume   = 255

;-------[ Effects ]-------;

[State 6500:            Invert BG]
type           = BGPalFX
trigger1       = 1
time           = 1
invertall      = 1
ignorehitpause = 1

[State 6500:            Hyper-Effect Foundation]
type          = Explod
trigger1      = Time = 0
anim          = 6500
id            = 6500
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Foundation]
type          = Explod
trigger1      = Time = 0
anim          = 6501
id            = 6501
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Rings]
type          = Explod
trigger1      = Time = 0
trigger2      = Time = 5
trigger3      = Time = 10
trigger4      = Time = 15
anim          = 6503
id            = 6503
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Flash]
type          = Explod
trigger1      = Time = 3
anim          = 6510
id            = 6510
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Flash]
type          = Explod
trigger1      = Time = 3
anim          = 6511
id            = 6511
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Flash]
type          = Explod
trigger1      = Time = 3
anim          = 6512
id            = 6512
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Flash]
type          = Explod
trigger1      = Time = 3
anim          = 6513
id            = 6513
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Flash]
type          = Explod
trigger1      = Time = 3
anim          = 6514
id            = 6514
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6500:            Hyper-Effect Flash]
type          = Explod
trigger1      = Time = 3
anim          = 6515
id            = 6515
ownpal        = 1
postype       = p1
pos           = 0, 0
bindtime      = -1
sprpriority   = 100
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

;-------[ States ]-------;

[State 6500:            Destroy]
type     = DestroySelf
trigger1 = Time >= 48

;------------------------------------------------------------------------------;
; 超必殺技エフェクト 呼び出しヘルパー
;------------------------------------------------------------------------------;
[Statedef 6550]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ State ]-------;

[State 6550:            Select Hyper Effect Lv.2]
type       = ChangeState
triggerall = Time = 0
trigger1   = IsHelper(6501)
value      = 6501 + (Root,var(53) != 0) * 10

[State 6550:            Select Hyper Effect Lv.3]
type       = ChangeState
triggerall = Time = 0
trigger1   = IsHelper(6502)
value      = 6502 + (Root,var(53) != 0) * 10

[State 6550:            Normal Hyper Effect Lv.1]
type     = ChangeState
trigger1 = Time = 0
value    = 6500 + (Root,var(53) != 0) * 10


;==============================================================================;
; キャンセルエフェクト
;==============================================================================;
;------------------------------------------------------------------------------;
; スーパーキャンセル
;------------------------------------------------------------------------------;
[Statedef 6600]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ Movement ]-------;

[State 6600:            In Visible]
type     = AssertSpecial
trigger1 = 1
flag     = InVisible
flag2    = NoShadow

;-------[ States ]-------;

[State 6600:            Destroy]
type     = DestroySelf
trigger1 = Root,MoveType = H
trigger2 = Root,StateNo != 2000
trigger2 = Root,StateNo != 2010
trigger2 = Root,StateNo != 2020
trigger2 = Root,StateNo != 2030
trigger2 = Root,StateNo != 2040
trigger2 = Root,StateNo != 2050
trigger2 = Root,StateNo != 2070
trigger2 = Root,StateNo != 2080
trigger2 = Root,StateNo != 2120
trigger2 = Root,StateNo != 3000
trigger2 = Root,StateNo != 3010
trigger2 = Root,StateNo != 3020
trigger2 = Root,StateNo != 3021
trigger2 = Root,StateNo != 3030
trigger2 = Root,StateNo != 3031

[State 6600:            State, 1, Effect]
type     = ChangeState
trigger1 = Root,NumHelper(6500)
trigger2 = Root,NumHelper(6501)
trigger3 = Root,NumHelper(6502)
value    = 6601

;------------------------------------------------------------------------------;
; スーパーキャンセル 表示
;------------------------------------------------------------------------------;
[Statedef 6601]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ Movement ]-------;

[State 6600:            In Visible]
type     = AssertSpecial
trigger1 = 1
flag     = InVisible
flag2    = NoShadow

;-------[ Effects ]-------;

[State 6600:            Strings]
type          = Explod
trigger1      = Time = 0
anim          = 6600
id            = 6600
postype       = Left
pos           = 65, 61
scale         = 0.5, 0.5
ownpal        = 1
facing        = 1
sprpriority   = -9
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6600:            Frame]
type          = Explod
trigger1      = Time = 0
anim          = 6601
id            = 6600
postype       = Left
pos           = -5, 60
scale         = 1.5, 1.0
ownpal        = 1
facing        = 1
sprpriority   = -10
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6600:            BG]
type          = Explod
trigger1      = Time = 0
anim          = 6602
id            = 6600
postype       = Left
pos           = -150, 60
scale         = 1.5, 1.0
ownpal        = 1
facing        = 1
sprpriority   = -11
supermovetime = 2147483647
pausemovetime = 2147483647

;-------[ States ]-------;

[State 6600:            Destroy]
type     = DestroySelf
trigger1 = Time >= 57

;------------------------------------------------------------------------------;
; ドリームキャンセル
;------------------------------------------------------------------------------;
[Statedef 6610]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ Movement ]-------;

[State 6600:            In Visible]
type     = AssertSpecial
trigger1 = 1
flag     = InVisible
flag2    = NoShadow

;-------[ States ]-------;

[State 6600:            Destroy]
type     = DestroySelf
trigger1 = Root,MoveType = H
trigger2 = Root,StateNo != 3000
trigger2 = Root,StateNo != 3010
trigger2 = Root,StateNo != 3020
trigger2 = Root,StateNo != 3021
trigger2 = Root,StateNo != 3030
trigger2 = Root,StateNo != 3031

[State 6600:            State, 1, Effect]
type     = ChangeState
trigger1 = Root,NumHelper(6500)
trigger2 = Root,NumHelper(6501)
trigger3 = Root,NumHelper(6502)
value    = 6611

;------------------------------------------------------------------------------;
; ドリームキャンセル 表示
;------------------------------------------------------------------------------;
[Statedef 6611]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ Movement ]-------;

[State 6600:            In Visible]
type     = AssertSpecial
trigger1 = 1
flag     = InVisible
flag2    = NoShadow

;-------[ Effects ]-------;

[State 6600:            Strings]
type          = Explod
trigger1      = Time = 0
anim          = 6610
id            = 6610
postype       = Left
pos           = -5, 60
scale         = 0.5, 0.5
ownpal        = 1
facing        = 1
sprpriority   = -9
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6600:            Frame]
type          = Explod
trigger1      = Time = 0
anim          = 6611
id            = 6610
postype       = Left
pos           = 0, 60
scale         = 1.5, 1.0
ownpal        = 1
facing        = 1
sprpriority   = -10
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6600:            BG]
type          = Explod
trigger1      = Time = 0
anim          = 6612
id            = 6610
postype       = Left
pos           = -150, 60
scale         = 1.5, 1.0
ownpal        = 1
facing        = 1
sprpriority   = -11
supermovetime = 2147483647
pausemovetime = 2147483647

;-------[ States ]-------;

[State 6600:            Destroy]
type     = DestroySelf
trigger1 = Time >= 57


;==============================================================================;
; ヴァンプリ アニメーションカットイン
;==============================================================================;
[Statedef 6900]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ Movement ]-------;

[State 6900:            Invisible]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow
flag2    = Invisible

;-------[ Effects ]-------;

[State 6900:            Cut-in Background]
type          = Explod
trigger1      = Time = 0
trigger1      = Facing >= 0
anim          = 6902
id            = 6902
postype       = Left
facing        = 1
pos           = 0, 0
ownpal        = 1
sprpriority   = -99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in Background (Reverse)]
type          = Explod
trigger1      = Time = 0
trigger1      = Facing < 0
anim          = 6902
id            = 6902
postype       = Right
facing        = -1
pos           = 0, 0
ownpal        = 1
sprpriority   = -99
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in]
type          = Explod
trigger1      = Time = 0
trigger1      = Facing >= 0
anim          = 6900
id            = 6900
postype       = Left
facing        = 1
pos           = 0, 0
ownpal        = 1
sprpriority   = 199
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in (Reverse)]
type          = Explod
trigger1      = Time = 0
trigger1      = Facing < 0
anim          = 6900
id            = 6900
postype       = Right
facing        = -1
pos           = 0, 0
ownpal        = 1
sprpriority   = 199
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in Light, 1]
type          = Explod
trigger1      = Time = 31
trigger1      = Facing >= 0
anim          = 6901
id            = 6901
postype       = Left
facing        = 1
pos           = 0, 0
ownpal        = 1
sprpriority   = 200
removetime    = 2
trans         = Add
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in Light (Reverse), 1]
type          = Explod
trigger1      = Time = 31
trigger1      = Facing < 0
anim          = 6901
id            = 6901
postype       = Right
facing        = -1
pos           = 0, 0
ownpal        = 1
sprpriority   = 200
removetime    = 2
trans         = Add
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in Light, 2]
type          = Explod
trigger1      = Time = 36
trigger1      = Facing >= 0
anim          = 6901
id            = 6901
postype       = Left
facing        = 1
pos           = 0, 0
ownpal        = 1
sprpriority   = 200
removetime    = 3
trans         = Add
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in Light (Reverse), 2]
type          = Explod
trigger1      = Time = 36
trigger1      = Facing < 0
anim          = 6901
id            = 6901
postype       = Right
facing        = -1
pos           = 0, 0
ownpal        = 1
sprpriority   = 200
removetime    = 3
trans         = Add
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in Light, 3]
type          = Explod
trigger1      = Time = 42
trigger1      = Facing >= 0
anim          = 6901
id            = 6901
postype       = Left
facing        = 1
pos           = 0, 0
ownpal        = 1
sprpriority   = 200
removetime    = 3
trans         = AddAlpha
alpha         = 128, 256
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in Light (Reverse), 3]
type          = Explod
trigger1      = Time = 42
trigger1      = Facing < 0
anim          = 6901
id            = 6901
postype       = Right
facing        = -1
pos           = 0, 0
ownpal        = 1
sprpriority   = 200
removetime    = 3
trans         = AddAlpha
alpha         = 128, 256
scale         = const(size.xscale), const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

;-------[ States ]-------;

[State 6900:            Destroy]
type     = DestroySelf
trigger1 = Time >= 52


;==============================================================================;
; ガンポートロア 戦車砲 片付け
;==============================================================================;
;------------------------------------------------------------------------------;
; 落下
;------------------------------------------------------------------------------;
[Statedef 7000]
type        = A
movetype    = I
physics     = N
anim        = 7000
ctrl        = 0
sprpriority = 2

;-------[ Movement ]-------;

[State 7000:            Vel, 1, Gravity]
type     = Gravity
trigger1 = 1

;-------[ States ]-------;

[State 7000:            Bound]
type     = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value    = 7001

;------------------------------------------------------------------------------;
; バウンド
;------------------------------------------------------------------------------;
[Statedef 7001]
type        = A
movetype    = I
physics     = N
anim        = 7001
ctrl        = 0
sprpriority = 2

;-------[ Movement ]-------;

[State 7001:            Vel, 1, Bound]
type     = VelSet
trigger1 = Time = 0
y        = -7

[State 7001:            Vel, 1, Gravity]
type     = Gravity
trigger1 = 1

;-------[ Effects ]-------;

[State 7001:            No Shadow]
type     = AssertSpecial
trigger1 = AnimElemTime(4) > 0
flag     = NoShadow

[State 7001:            Trans]
type     = Trans
trigger1 = AnimElemTime(4) >= 0
trans    = AddAlpha
alpha    = 256 - (AnimElemTime(4) * 16), AnimElemTime(4) * 16

;-------[ States ]-------;

[State 7001:            Destroy]
type     = DestroySelf
trigger1 = AnimElemTime(4) >= 16


;==============================================================================;
; チャームバレット
;==============================================================================;
;------------------------------------------------------------------------------;
; チャームバレット 発射
;------------------------------------------------------------------------------;
[Statedef 7020]
type        = A
movetype    = A
physics     = N
anim        = 7020
ctrl        = 0
sprpriority = 3

[State 7020:            EnemyNear SelfeAnimExist]
type           = VarSet
trigger1       = EnemyNear(Root,Var(58)),authorname = "ZSM"
trigger2       = EnemyNear(Root,Var(58)),authorname = "chikuchikugonzalez"
trigger3       = EnemyNear(Root,Var(58)),authorname = "Phantom.of.the.Server"
trigger4       = EnemyNear(Root,Var(58)),authorname = "586"
trigger5       = EnemyNear(Root,Var(58)),name = "IKUSAOTOME"
trigger6       = EnemyNear(Root,Var(58)),name = "Luna Himeki"
v              = 20
value          = 1
ignorehitpause = 1

[State 7020:            EnemyNear SelfeAnimExist]
type           = VarSet
trigger1       = EnemyNear(Root,Var(58)),authorname != "ZSM"
trigger1       = EnemyNear(Root,Var(58)),authorname != "chikuchikugonzalez"
trigger1       = EnemyNear(Root,Var(58)),authorname != "Phantom.of.the.Server"
trigger1       = EnemyNear(Root,Var(58)),authorname != "586"
trigger1       = EnemyNear(Root,Var(58)),name != "IKUSAOTOME"
trigger1       = EnemyNear(Root,Var(58)),name != "Luna Himeki"
v              = 20
value          = 0
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 7020:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 2, 14

;-------[ Effects ]-------;

[State 7020:            No Shadow]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow

[State 7020:            BG]
type        = Explod
trigger1    = 1
anim        = 7021
id          = 7021
postype     = p1
pos         = 0, 0
bindtime    = -1
removetime  = 1
sprpriority = 2
scale       = const(size.xscale), const(size.yscale)

;-------[ Movement ]-------;

[State 7020:            Dist]
type     = AttackDist
trigger1 = 1
value    = 60

[State 7020:            Vel, 1]
type     = VelSet
trigger1 = Time = 0
x        = 2.5 * Root,const(size.xscale)
y        = -3.75 * Root,const(size.yscale)

[State 7020:            Vel, 2]
type     = VelSet
trigger1 = Time > 0
x        = 2.5 * Root,const(size.xscale)
y        = (-3.75 * cos(Time * PI / 50)) * Root,const(size.yscale)

[State 0, NotHitBy]
type     = NotHitBy
trigger1 = 1
value    = SCA
ignorehitpause = 1

;-------[ Hit Defs ]-------;

[State 7020:            Hit Def]
type                       = HitDef
trigger1                   = Root,palno < 7
trigger1                   = AnimElem = 1
trigger2                   = Root,palno = [7,11]
trigger2                   = !NumTarget(7020)
trigger3                   = Root,palno = 12
trigger3                   = !NumTarget(7020)
trigger3                   = time%2 = 0
animtype                   = Medium
attr                       = , ST
damage                     = Ceil(45 * Root,fvar(1)), 0
hitflag                    = MA-
guardflag                  = MA
pausetime                  = 0, 6
sparkno                    = S6010 + Random % 8
guard.sparkno              = S6061
sparkxy                    = -10, Floor(0 * const(size.yscale))
hitsound                   = S7, 24
guardsound                 = S8, 0
ground.type                = High
ground.hittime             = 13
ground.slidetime           = 12
ground.velocity            = -5.0 * const(size.xscale), -20.0 * const(size.yscale)
ground.cornerpush.veloff   = 0
guard.cornerpush.veloff    = 0
guard.ctrltime             = 11
guard.velocity             = -10.0 * const(size.xscale)
air.hittime                = 12
air.velocity               = -5.0 * const(size.xscale), -20.0 * const(size.yscale)
air.cornerpush.veloff      = 0
airguard.cornerpush.veloff = 0
airguard.velocity          = -7.5 * const(size.xscale), -7.5 * const(size.yscale)
yaccel                     = 1.48 * const(size.yscale)
fall                       = 0
air.fall                   = 0
fall.recover               = 0
id                         = 7020
sprpriority                = 3
getpower                   = 60, 30

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1          = Root,palno = 12
trigger1          = time%2 = 1
reversal.attr     = SCA, AA,AT
pausetime         = 0,6
hitsound          = S7,24
sparkno           = S6010 + Random % 8
sparkxy           = -10, Floor(0 * const(size.yscale))
ground.velocity   = -5.0 * const(size.xscale), -20.0 * const(size.yscale)
guard.velocity    = -10.0 * const(size.xscale)
air.velocity      = -5.0 * const(size.xscale), -20.0 * const(size.yscale)
airguard.velocity = -7.5 * const(size.xscale), -7.5 * const(size.yscale)
yaccel            = 1.48 * const(size.yscale)
p1stateno         = 7021
;p2stateno         = ifelse(var(20),4910,4912)

[State 0, TargetState]
type = TargetState
trigger1 = MoveHit
value = ifelse(var(20),4910,4912)
ignorehitpause = 1

[State 0, Turn]
type = Turn
trigger1 = P2Dist X < 0

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1

;-------[ States ]-------;

[State 7020:            Destroy]
type     = ChangeState
trigger1 = Root,palno < 12
trigger1 = Time >= ifelse(Root,palno>=7,240,120)
trigger2 = MoveContact
trigger2 = NumTarget(7020) || Root,palno < 7
trigger3 = RoundState > 2
value    = 7021

;------------------------------------------------------------------------------;
; チャームバレット 消滅
;------------------------------------------------------------------------------;
[Statedef 7021]
type        = A
movetype    = I
physics     = N
anim        = 7022
ctrl        = 0
sprpriority = 99

;-------[ Effects ]-------;

[State 7020:            No Shadow]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow

[State 7022:            Remove BG]
type     = RemoveExplod
trigger1 = Time = 0
id       = 7021

[State 7022:            Palette]
type     = PalFX
trigger1 = AnimElemTime(2) >= 0
time     = 1
add      = 0, -128, 0

[State 7022:            Trans]
type     = Trans
trigger1 = AnimElemTime(2) >= 0
trans    = AddAlpha
alpha    = 256 - (Time * 16), 256

;-------[ Movement ]-------;

[State 7022:            Vel, 1]
type     = VelSet
trigger1 = AnimElem = 2
x        = 0
y        = 0

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1

[State 0, ReversalDef]
type = ReversalDef
trigger1       = Root,palno = 12
reversal.attr  = SCA
pausetime      = 0,0
hitsound       = -1
sparkno        = -1
ignorehitpause = 1

[State 0, TargetState]
type = TargetState
trigger1       = Root,palno = 12
trigger1       = EnemyNear,alive
trigger1       = EnemyNear,StateNo != [120,159]
trigger1       = EnemyNear,StateNo != [4910,4912]
trigger1       = !Root,NumTarget
value          = ifelse(var(20),4910,4912)
ignorehitpause = 1

;-------[ States ]-------;

[State 7022:            Destroy]
type     = DestroySelf
trigger1 = AnimTime = 0


;==============================================================================;
; しえら SHIELD ON
;==============================================================================;
;------------------------------------------------------------------------------;
; SHIELD
;------------------------------------------------------------------------------;
[Statedef 7500]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ Movement ]-------;

[State 7500:            Bind]
type     = BindToParent
trigger1 = 1
x        = 0
y        = 0

[State 7500:            No Shadow]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow

;-------[ Effects ]-------;

[State 7500:            SHIELD RING]
type        = Explod
trigger1    = Time = 0
anim        = 7500
id          = 7500
postype     = p1
pos         = Floor(60 * const(size.xscale)), Floor(-114 * const(size.yscale))
bindtime    = -1
removetime  = -1
ownpal      = 0
sprpriority = 6
scale       = const(size.xscale), const(size.yscale)

[State 7500:            SHIELD]
type        = Explod
trigger1    = Time = 0
anim        = 7502
id          = 7500
postype     = p1
pos         = Floor(60 * const(size.xscale)), Floor(-114 * const(size.yscale))
bindtime    = -1
removetime  = -1
ownpal      = 0
facing      = Facing
sprpriority = 5
scale       = const(size.xscale), const(size.yscale)

[State 7500:            BACK RING]
type        = Explod
trigger1    = Time = 0
anim        = 7501
id          = 7500
postype     = p1
pos         = Floor(30 * const(size.xscale)), Floor(-114 * const(size.yscale))
bindtime    = -1
removetime  = -1
ownpal      = 0
sprpriority = 4
scale       = const(size.xscale), const(size.yscale)

[State 7500:            BACK RING]
type        = Explod
trigger1    = Time = 0
anim        = 7500
id          = 7500
postype     = p1
pos         = Floor(-60 * const(size.xscale)), Floor(-114 * const(size.yscale))
bindtime    = -1
removetime  = -1
ownpal      = 0
sprpriority = -2
scale       = const(size.xscale), const(size.yscale)

[State 7500:            Pal, 1]
type     = PalFX
trigger1 = 1
add      = -64 * ((Root,PalNo + 2) % 3), -64 * ((Root,PalNo + 1) % 3), -64 * (Root,PalNo % 3)
time     = 1

[State 7500:            Trans]
type     = ModifyExplod
trigger1 = Time < 16
id       = 7500
trans    = AddAlpha
alpha    = Time * 16, 256

;-------[ States ]-------;

[State 7500:            Destroy]
type     = ChangeState
trigger1 = Parent,StateNo != 20220
trigger1 = Parent,StateNo != 20222
value    = 7501

;------------------------------------------------------------------------------;
; SHIELD DELETE
;------------------------------------------------------------------------------;
[Statedef 7501]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ Effects ]-------;

[State 7501:            Pal]
type     = PalFX
trigger1 = 1
add      = -64 * ((Root,PalNo + 2) % 3), -64 * ((Root,PalNo + 1) % 3), -64 * (Root,PalNo % 3)
time     = 1

[State 7501:            Trans]
type     = ModifyExplod
trigger1 = Time <= 32
id       = 7500
trans    = AddAlpha
alpha    = 256 - (Time * 8), 256

[State 7501:            Remove]
type     = RemoveExplod
trigger1 = Time = 32
id       = 7500

;-------[ States ]-------;

[State 7501:            Destroy]
type     = DestroySelf
trigger1 = Time = 32


;==============================================================================;
; しえら 射撃ルート
;==============================================================================;
[Statedef 7510]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ Movement ]-------;

[State 7500:            Bind]
type     = BindToParent
trigger1 = 1
x        = 0
y        = 0

[State 7500:            No Shadow]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow

;-------[ Effects ]-------;

[State 7500:            Route Ring (Main)]
type        = Explod
trigger1    = Time = 0
anim        = 7510
id          = 7510
postype     = p1
pos         = Floor(50 * const(size.xscale)), Floor(-146 * const(size.yscale))
removetime  = -1
ownpal      = 0
sprpriority = 6
velocity    = 0.25, 0
scale       = const(size.xscale), const(size.yscale)
pausemovetime = 2147483647

[State 7500:            Route Ring (Sub)]
type        = Explod
trigger1    = Time = 0
anim        = 7511
id          = 7510
postype     = p1
pos         = Floor(50 * const(size.xscale)), Floor(-146 * const(size.yscale))
removetime  = -1
ownpal      = 0
sprpriority = 6
velocity    = 1, 0
scale       = const(size.xscale), const(size.yscale)
pausemovetime = 2147483647

[State 7500:            Route Ring (Sub)]
type        = Explod
trigger1    = Time = 0
anim        = 7511
id          = 7510
postype     = p1
pos         = Floor((50 + 51) * const(size.xscale)), Floor(-146 * const(size.yscale))
removetime  = -1
ownpal      = 0
sprpriority = 6
velocity    = 1.1, 0
scale       = const(size.xscale), const(size.yscale)
pausemovetime = 2147483647

[State 7500:            Route Ring (Sub)]
type        = Explod
trigger1    = Time = 0
anim        = 7511
id          = 7510
postype     = p1
pos         = Floor((50 + 105) * const(size.xscale)), Floor(-146 * const(size.yscale))
removetime  = -1
ownpal      = 0
sprpriority = 6
velocity    = 1.2, 0
scale       = const(size.xscale), const(size.yscale)
pausemovetime = 2147483647

[State 7500:            Route Ring (Sub)]
type        = Explod
trigger1    = Time = 0
anim        = 7511
id          = 7510
postype     = p1
pos         = Floor((50 + 164) * const(size.xscale)), Floor(-146 * const(size.yscale))
removetime  = -1
ownpal      = 0
sprpriority = 6
velocity    = 1.3, 0
scale       = const(size.xscale), const(size.yscale)
pausemovetime = 2147483647

[State 7500:            Route Ring (Sub)]
type        = Explod
trigger1    = Time = 0
anim        = 7511
id          = 7510
postype     = p1
pos         = Floor((50 + 217) * const(size.xscale)), Floor(-146 * const(size.yscale))
removetime  = -1
ownpal      = 0
sprpriority = 6
velocity    = 1.4, 0
scale       = const(size.xscale), const(size.yscale)
pausemovetime = 2147483647

[State 7500:            Route Ring (Sub)]
type        = Explod
trigger1    = Time = 0
anim        = 7511
id          = 7510
postype     = p1
pos         = Floor((50 + 268) * const(size.xscale)), Floor(-146 * const(size.yscale))
removetime  = -1
ownpal      = 0
sprpriority = 6
velocity    = 1.5, 0
scale       = const(size.xscale), const(size.yscale)
pausemovetime = 2147483647

[State 7500:            Route Ring (Sub)]
type        = Explod
trigger1    = Time = 0
anim        = 7511
id          = 7510
postype     = p1
pos         = Floor((50 + 319) * const(size.xscale)), Floor(-146 * const(size.yscale))
removetime  = -1
ownpal      = 0
sprpriority = 6
velocity    = 1.6, 0
scale       = const(size.xscale), const(size.yscale)
pausemovetime = 2147483647

[State 7500:            Route Ring (Sub)]
type        = Explod
trigger1    = Time = 0
anim        = 7511
id          = 7510
postype     = p1
pos         = Floor((50 + 375) * const(size.xscale)), Floor(-146 * const(size.yscale))
removetime  = -1
ownpal      = 0
sprpriority = 6
velocity    = 1.7, 0
scale       = const(size.xscale), const(size.yscale)
pausemovetime = 2147483647

[State 7510:            Pal]
type     = PalFX
trigger1 = 1
add      = -64 * (Root,PalNo % 3), -64 * ((Root,PalNo + 1) % 3), -64 * ((Root,PalNo + 2) % 3)
time     = 1

;-------[ Destroy ]-------;

[State 7510:            Destroy]
type     = ChangeState
trigger1 = Time >= 48
trigger2 = Parent,AnimElemTime(4) >= 0
value    = 7511

;------------------------------------------------------------------------------;
; しえら 射撃ルート 消滅
;------------------------------------------------------------------------------;
[Statedef 7511]
type     = A
movetype = I
physics  = N
ctrl     = 0

;-------[ Effects ]-------;

[State 7511:            Pallet]
type     = PalFX
trigger1 = 1
add      = -64 * (Root,PalNo % 3), -64 * ((Root,PalNo + 1) % 3), -64 * ((Root,PalNo + 2) % 3)
time     = 1

[State 7511:            Modify]
type     = ModifyExplod
trigger1 = Time < 32
id       = 7510
trans    = AddAlpha
alpha    = 256 - (Time * 8), 256

[State 7511:            Remove]
type     = RemoveExplod
trigger1 = Time = 32
id       = 7510

;-------[ States ]-------;

[State 7511:            Destroy]
type     = DestroySelf
trigger1 = Time >= 32


;==============================================================================;
; しえら 爆雷
;==============================================================================;
;------------------------------------------------------------------------------;
; 爆雷 投下
;
; Helper ID = 7540  : 1発目
;           = 7541  : 2発目
;           = 7542  : 3発目
;           = 7543  : 4発目
;------------------------------------------------------------------------------;
[Statedef 7540]
type        = A
movetype    = A
physics     = N
anim        = 7541
ctrl        = 0
sprpriority = 3

;-------[ Movement ]-------;

[State 7540:            Vel, 1, 7540]
type       = VelSet
triggerall = Time = 0
trigger1   = IsHelper(7540)
trigger2   = IsHelper(7542)
x          = ifelse(IsHelper(7542), -6.75, 6.75) * Parent,const(size.xscale)
y          = -31.25 * Parent,const(size.yscale)

[State 7540:            Vel, 2, Gravity, 7540]
type       = VelAdd
triggerall = Time > 0
trigger1   = IsHelper(7540)
trigger2   = IsHelper(7542)
y          = 4.5 * Parent,const(size.yscale)

[State 7540:            Vel, 3, 7541]
type       = VelSet
triggerall = Time = 0
trigger1   = IsHelper(7541)
trigger2   = IsHelper(7543)
x          = ifelse(IsHelper(7543), -33.75, 33.75) * Parent,const(size.xscale)
y          = -10.0 * Parent,const(size.yscale)

[State 7540:            Vel, 3, Gravity, 7541]
type       = VelAdd
triggerall = Time = [3, 6]
trigger1   = IsHelper(7541)
trigger2   = IsHelper(7543)
y          = 3.75 * Parent,const(size.yscale)

[State 7540:            Vel, 5, Gravity, 7541]
type       = VelSet
triggerall = Time = 7
trigger1   = IsHelper(7541)
trigger2   = IsHelper(7543)
y          = 17.5 * Parent,const(size.yscale)

[State 7540:            Vel, 4, Horizontal Gravity, 7541]
type       = VelAdd
triggerall = Time = [5, 9]
trigger1   = IsHelper(7541)
trigger2   = IsHelper(7543)
x          = ifelse(IsHelper(7543), 13.75, -13.75) * Parent,const(size.yscale)

;-------[ Soudns ]-------;

[State 7540:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 3, 44

;-------[ States ]-------;

[State 7540:            Explosion]
type     = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value    = 7541

;------------------------------------------------------------------------------;
; 爆雷 爆発
;------------------------------------------------------------------------------;
[Statedef 7541]
type        = A
movetype    = A
physics     = N
anim        = 9999
ctrl        = 0
sprpriority = 0

;-------[ Movement ]-------;

[State 7541:            Adjust]
type     = VelSet
trigger1 = Time = 0
x        = 0
y        = 0

[State 7541:            Adjust]
type     = PosSet
trigger1 = Time = 0
y        = 0

;-------[ Sounds ]-------;

[State 7541:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 7, 15

;-------[ Effects ]-------;

[State 7541:            Explosion]
type        = Explod
trigger1    = Time = 0
anim        = 7550
postype     = p1
pos         = 0, 0
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 5

[State 7541:            Explosion]
type        = Explod
trigger1    = Time = 0
anim        = 7551
postype     = p1
pos         = 0, 0
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 6

[State 20230:           Missile, 3]
type        = Helper
triggerall  = !ishelper(7550)
trigger1    = PrevStateNo = 7540
trigger1    = time = 0
helpertype  = Normal
name        = "Missile"
stateno     = 7550
id          = 7550
postype     = p1
pos         = 0,0
ownpal      = 1
size.xscale = const(size.xscale)
size.yscale = const(size.yscale)

[State 20230:           Missile, 3]
type        = Helper
triggerall  = !ishelper(7550)
trigger1    = PrevStateNo = 7540
trigger1    = time = 0
helpertype  = Normal
name        = "Missile"
stateno     = 7550
id          = 7550
postype     = p1
pos         = 0,0
ownpal      = 1
size.xscale = const(size.xscale)
size.yscale = const(size.yscale)

;-------[ Projectile ]-------;

[State 7541:            Projectile, 1]
type             = Projectile
trigger1         = Time = 0
projid           = 7540
projanim         = 7555
projhitanim      = -1
projremanim      = -1
projremove       = 1
projremovetime   = 6
projhits         = 1
projpriority     = 999
projsprpriority  = 10
offset           = 0, 0
velocity         = Vel X, Vel Y
animtype         = Hard
attr             = A, SP
damage           = Ceil(ifelse(IsHelper(7549), 60, 108) * Root,fvar(0)), Ceil(12 * Root,fvar(0))
hitflag          = MAFD
guardflag        = L
pausetime        = 0, 8
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
sparkxy          = 0, 3
hitsound         = S7, 11
guardsound       = S8, 1
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -7.5 * Parent,const(size.xscale), -5.0 * Parent,const(size.yscale)
air.hittime      = 19
air.velocity     = -10.0 * Parent,const(size.xscale), -5.0 * Parent,const(size.yscale)
air.juggle       = 1    ;ifelse((Root,var(20) > 0), 1, 3)
air.fall         = 1
fall             = 1
fall.recover     = 0
getpower         = 60, 30
id               = 7540
persistent       = 0

;-------[ States ]-------;

[State 7541:            Destroy]
type     = DestroySelf
trigger1 = Time > 0

;------------------------------------------------------------------------------;
[Statedef 7550]
type        = A
movetype    = A
physics     = N
anim        = 7541
ctrl        = 0
sprpriority = 3

[State 7541:            Explosion]
type        = Explod
trigger1    = Time%4 = 0
anim        = 7713
postype     = p1
pos         = 0, 0
ownpal      = 1
removetime  = 12
bindtime    = 1
scale       = 0.1 * const(size.xscale), 0.1 * const(size.yscale)
sprpriority = 2

;-------[ Movement ]-------;

[State 7540:            Vel, 5, Gravity, 7541]
type       = VelSet
trigger1 = Time = 0
x          = (-5.5 + random%11) * Parent,const(size.yscale)
y          = -13.5 * Parent,const(size.yscale)

[State 7540:            Vel, 4, Horizontal Gravity, 7541]
type       = VelAdd
trigger1   = 1
y          = 0.46 * Parent,const(size.yscale)

;-------[ States ]-------;

[State 7540:            Explosion]
type     = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value    = 7541

;==============================================================================;
; マーヤ & カーヤ 移動エフェクト
;==============================================================================;
[Statedef 7560]
type        = A
movetype    = I
physics     = N
anim        = 7560
ctrl        = 0
sprpriority = 3

;-------[ Effects ]-------;

[State 7560:            No Shadow]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow

[State 7560:            PalFX, Maya]
type       = PalFX
trigger1   = IsHelper(7560)
add        = -255, -128, 0
time       = 1
color      = 255
persistent = 1

[State 7560:            PalFX, Kaya]
type       = PalFX
trigger1   = IsHelper(7561)
add        = 0, -255, -128
time       = 1
color      = 255
persistent = 1

[State 7560:            Trans]
type       = Trans
trigger1   = 1
trans      = AddAlpha
alpha      = 256, 256
persistent = 1

;-------[ States ]-------;

[State 7560:            Destroy]
type     = DestroySelf
trigger1 = AnimTime = 0


;==============================================================================;
; 蝶→ナイフ
;==============================================================================;
;------------------------------------------------------------------------------;
; 蝶発生
;------------------------------------------------------------------------------;
[Statedef 7570]
type        = A
movetype    = I
physics     = N
anim        = 7570
ctrl        = 0
sprpriority = 4

;-------[ Movement ]-------;

[State 7570:            Vel, 1]
type     = VelSet
trigger1 = Time = 0
trigger1 = !IsHelper(7571)
trigger1 = !IsHelper(7572)
x        = -15.0 * const(size.xscale)
y        = -20.0 * const(size.yscale)

[State 7570:            Vel, 1, 2]
type     = VelSet
trigger1 = Time = 0
trigger1 = IsHelper(7571)
x        = -2.5 * const(size.xscale)
y        = -21.25 * const(size.yscale)

[State 7570:            Vel, 1, 2]
type     = VelSet
trigger1 = Time = 0
trigger1 = IsHelper(7572)
x        = 12.5 * const(size.xscale)
y        = -22.5 * const(size.yscale)

[State 7570:            Vel, 2]
type     = VelMul
trigger1 = Time > 0
x        = 0.8
y        = 0.8

;-------[ States ]-------;

[State 7570:            Fire]
type     = ChangeState
trigger1 = IsHelper(7571)
trigger1 = Time >= 50
trigger2 = IsHelper(7572)
trigger2 = Time >= 58
trigger3 = !IsHelper(7571)
trigger3 = !IsHelper(7572)
trigger3 = Time >= 60
value    = 7571

;------------------------------------------------------------------------------;
; 発射
;------------------------------------------------------------------------------;
[Statedef 7571]
type        = A
movetype    = A
physics     = N
anim        = 7571
ctrl        = 0
sprpriority = 5

;-------[ Movement ]-------;

[State 7571:            Vel, 1]
type     = VelSet
trigger1 = Time = 0
x        = 17.5 * const(size.xscale)
y        = 17.5 * const(size.yscale)

[State 7571:            Vel, 2]
type     = VelSet
trigger1 = FrontEdgeBodyDist <= Floor(0 * const(size.xscale))
x        = -17.5 * Parent,const(size.xscale)

[State 7571:            Turn, 1]
type     = Turn
trigger1 = FrontEdgeBodyDist <= Floor(0 * const(size.xscale))

;-------[ Effects ]-------;

[State 7571:            Explod]
type        = Explod
trigger1    = Time = 0
anim        = 7580
postype     = p1
pos         = 0, 0
scale       = const(size.xscale), const(size.yscale)
sprpriority = 6

;-------[ Sounds ]-------;

[State 7571:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 3, 121

;-------[ Hit Defs ]-------;

[State 7571:            Hit Def, 1]
type                       = HitDef
trigger1                   = Time = 0
animtype                   = Medium
attr                       = , SP
damage                     = Ceil(20 * Root,fvar(0)), 0
hitflag                    = MAFD
guardflag                  = HA
pausetime                  = 0, 6
sparkno                    = S6030 + Random % 8
guard.sparkno              = S6061
sparkxy                    = -10, Floor(30 * const(size.yscale))
hitsound                   = S7, 7
guardsound                 = S8, 0
ground.type                = Low
ground.hittime             = 13
ground.slidetime           = 12
ground.velocity            = -12.5 * const(size.xscale)
ground.cornerpush.veloff   = 0
guard.cornerpush.veloff    = 0
guard.ctrltime             = 11
air.hittime                = 12
air.velocity               = -7.5 * const(size.xscale), -7.5 * const(size.yscale)
air.cornerpush.veloff      = 0
airguard.cornerpush.veloff = 0
fall                       = 0
air.fall                   = 1
fall.recover               = 0
id                         = 7570
getpower                   = 60, 30
sprpriority                = 5

;-------[ States ]-------;

[State 7571:            Landing]
type     = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= Floor(-24 * const(size.yscale))
value    = 7572

;------------------------------------------------------------------------------;
; 着地
;------------------------------------------------------------------------------;
[Statedef 7572]
type        = S
movetype    = I
physics     = N
anim        = 7572
ctrl        = 0
sprpriority = 5

;-------[ Effects ]-------;

[State 7572:            No Shadow]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow

;-------[ Movement ]-------;

[State 7572:            Vel, 1]
type     = VelSet
trigger1 = Time = 0
x        = 0
y        = 0

[State 7572:            Pos, 1]
type     = PosSet
trigger1 = Time = 0
y        = 0

;-------[ Sounds ]-------;

[State 7572:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 3, 50

;-------[ States ]-------;

[State 7572:            Destroy]
type     = DestroySelf
trigger1 = AnimTime = 0


;==============================================================================;
; リフレクトエフェクト
;
; ID = 7700 : 立ちリフレクト
;      7701 : しゃがみリフレクト
;      7702 : 空中リフレクト
;==============================================================================;
;------------------------------------------------------------------------------;
; メインエフェクト
;------------------------------------------------------------------------------;
[Statedef 7700]
type        = A
movetype    = I
physics     = N
anim        = 7700
ctrl        = 0
velset      = 0, 0
sprpriority = 2

;-------[ Effects ]-------;

[State 7700:            Trans]
type     = Trans
trigger1 = 1
trans    = Add

[State 7700:            No Shadow]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow

[State 7700:            Palette]
type     = PalFX
trigger1 = 1
add      = ifelse((Root,PalNo % 3 = 0), -96, 16), ifelse((Root,PalNo % 3 = 1), -96, 16), ifelse((Root,PalNo % 3 = 2), -96, 16)
time     = 1

;-------[ Movement ]-------;

[State 7700:            Bind]
type       = BindToRoot
trigger1   = !IsHelper(7701)
trigger1   = !IsHelper(7702)
pos        = Floor(-6 * Root,const(size.xscale)), Floor(-230 * Root,const(size.yscale))
persistent = 1

[State 7700:            Bind]
type       = BindToRoot
trigger1   = IsHelper(7701)
pos        = Floor(10 * Root,const(size.xscale)), Floor(-140 * Root,const(size.yscale))
persistent = 1

[State 7700:            Bind]
type       = BindToRoot
trigger1   = IsHelper(7702)
pos        = Floor(18 * Root,const(size.xscale)), Floor(-220 * Root,const(size.yscale))
persistent = 1

;-------[ States ]-------;

[State 7700:            Remove]
type     = DestroySelf
trigger1 = AnimTime = 0

;------------------------------------------------------------------------------;
; サブエフェクト
;------------------------------------------------------------------------------;
[Statedef 7701]
type        = A
movetype    = I
physics     = N
anim        = 7600
ctrl        = 0
velset      = 0, 0
sprpriority = 3

;-------[ Vars ]-------;

[State 7700:            Var, 1, Pal Group]
type     = VarSet
trigger1 = Time = 0
v        = 0
value    = Root,PalNo % 3

[State 7700:            Var, 2, Effect Pal (R)]
type     = VarSet
trigger1 = Time = 0
v        = 1
value    = ifelse(var(0) = 1, -128, ifelse(var(0) = 2, 32, -32))

[State 7700:            Var, 2, Effect Pal (G)]
type     = VarSet
trigger1 = Time = 0
v        = 2
value    = ifelse(var(0) = 1, -32, ifelse(var(0) = 2, -128, 32))

[State 7700:            Var, 2, Effect Pal (B)]
type     = VarSet
trigger1 = Time = 0
v        = 3
value    = ifelse(var(0) = 1, 32, ifelse(var(0) = 2, -32, -128))

;-------[ Effects ]-------;

[State 7700:            Trans]
type     = Trans
trigger1 = 1
trans    = Add

[State 7700:            No Shadow]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow

[State 7700:            Palette]
type     = PalFX
trigger1 = 1
add      = var(1), var(2), var(3)
time     = 1

;-------[ Movement ]-------;

[State 7700:            Bind]
type       = BindToRoot
trigger1   = !IsHelper(7701)
trigger1   = !IsHelper(7702)
pos        = Floor(-6 * Root,const(size.xscale)), Floor(-230 * Root,const(size.yscale))
persistent = 1

[State 7700:            Bind]
type       = BindToRoot
trigger1   = IsHelper(7701)
pos        = Floor(10 * Root,const(size.xscale)), Floor(-140 * Root,const(size.yscale))
persistent = 1

[State 7700:            Bind]
type       = BindToRoot
trigger1   = IsHelper(7702)
pos        = Floor(18 * Root,const(size.xscale)), Floor(-220 * Root,const(size.yscale))
persistent = 1

;-------[ States ]-------;

[State 7700:            Remove]
type     = DestroySelf
trigger1 = AnimTime = 0

;------------------------------------------------------------------------------;
; リフレクト成功エフェクト
;------------------------------------------------------------------------------;
[Statedef 7710]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ Vars ]-------;

[State 7700:            Var, 1, Pal Group]
type     = VarSet
trigger1 = Time = 0
v        = 0
value    = Root,PalNo % 3

[State 7700:            Var, 2, Effect Pal (R)]
type     = VarSet
trigger1 = Time = 0
v        = 1
value    = ifelse(var(0) = 1, -128, ifelse(var(0) = 2, 32, -32))

[State 7700:            Var, 2, Effect Pal (G)]
type     = VarSet
trigger1 = Time = 0
v        = 2
value    = ifelse(var(0) = 1, -32, ifelse(var(0) = 2, -128, 32))

[State 7700:            Var, 2, Effect Pal (B)]
type     = VarSet
trigger1 = Time = 0
v        = 3
value    = ifelse(var(0) = 1, 32, ifelse(var(0) = 2, -32, -128))

;-------[ Effects ]-------;

[State 7700:            Trans]
type     = Trans
trigger1 = 1
trans    = Add

[State 7700:            No Shadow]
type     = AssertSpecial
trigger1 = 1
flag     = NoShadow

[State 7700:            Palette]
type     = PalFX
trigger1 = 1
add      = var(1), var(2), var(3)
time     = 1

[State 7710:            Light, 1]
type          = Explod
trigger1      = Time = 0
anim          = 7711
id            = 7711
postype       = p1
pos           = 0, 0
ownpal        = 0
sprpriority   = 5
scale         = const(size.xscale), const(size.yscale)
supermovetime = 30
pausemovetime = 30

[State 7710:            Light, 2]
type          = Explod
trigger1      = Time = 12
anim          = 7710
id            = 7710
postype       = p1
pos           = 0, 0
ownpal        = 0
sprpriority   = 5
scale         = const(size.xscale), const(size.yscale)
supermovetime = 30
pausemovetime = 30

[State 7710:            Light, 3]
type          = Explod
trigger1      = Time = 15
anim          = 7712
id            = 7712
postype       = p1
pos           = 0, 0
ownpal        = 0
sprpriority   = 5
scale         = const(size.xscale), const(size.yscale)
supermovetime = 30
pausemovetime = 30

[State 7710:            Light, 4]
type          = Explod
trigger1      = Time = 15
anim          = 7713
id            = 7713
postype       = p1
pos           = 0, 0
ownpal        = 0
sprpriority   = 5
scale         = const(size.xscale), const(size.yscale)
supermovetime = 30
pausemovetime = 30

;-------[ States ]-------;

[State 7710:            Destroy]
type     = DestroySelf
trigger1 = Time >= 25


;==============================================================================;
; サポートゲージ
;
; var(0)    : 表示中ゲージアニメ番号
; var(1)    : 表示ゲージレベルアニメ
; var(2)    : サポートカウンターフラグ
; var(10)   : ゲージレベル (下位)
; var(11)   : ゲージレベル (上位)
; var(12)   : サポートカウンター判定
; var(50)   : ゲージ表示位置 (X)
; var(51)   : ゲージ表示位置 (Y)
; var(53)   : サポートカウンター表示位置 (Y)
; fvar(12)  : サポートカウンター初期時間
;==============================================================================;
[Statedef 8200]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 1
add = 0, -128, 0

[State 0, VarSet]
type = VarSet
trigger1 = Root,palno != 12
v = 0
value = 60 - 9*Root,fvar(35)
ignorehitpause = 1

[State 0, VarSet]
type = VarSet
trigger1 = Root,palno = 12
v = 0
value = 60 - 15*Root,fvar(35)
ignorehitpause = 1

[State 8200:            Gauge Level (1P)]
type          = Explod
trigger1      = RoundState < 3
trigger1      = TeamSide = 1
trigger1      = (Root,StateNo != [3020,3099]) || Root,MoveType = H
anim          = 8210 + root,fvar(35)
id            = 8210
postype       = Left
pos           = root,var(22) - 60,root,var(23) + 130
ownpal        = 1
sprpriority   = 99
ontop         = 0
bindtime      = -1
removetime    = -2
scale         = const(size.xscale) * Root,sysfvar(3), const(size.yscale) * Root,sysfvar(3)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 8200:            Gauge Level (2P)]
type          = Explod
trigger1      = RoundState < 3
trigger1      = TeamSide = 2
trigger1      = (Root,StateNo != [3020,3099]) || Root,MoveType = H
anim          = 8210 + root,fvar(35)
id            = 8210
postype       = Right
pos           = root,var(22) - 100,root,var(23) + 130
ownpal        = 1
sprpriority   = 99
ontop         = 0
bindtime      = -1
removetime    = -2
scale         = const(size.xscale) * Root,sysfvar(3), const(size.yscale) * Root,sysfvar(3)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 8200:            Heart (1P)]
type          = Explod
trigger1      = RoundState < 3
trigger1      = TeamSide = 1
trigger1      = !NumExplod(8230)
trigger1      = (Root,StateNo != [3020,3099]) || Root,MoveType = H
anim          = 8220 + ifelse(Root,palno=12,Root,fvar(35)>=3,Root,fvar(35)>=5)
id            = 8220 + 10*ifelse(Root,palno=12,Root,fvar(35)>=3,Root,fvar(35)>=5)
postype       = Left
pos           = root,var(22) - 40,root,var(23) + 130
ownpal        = 0
sprpriority   = 100
ontop         = 1
bindtime      = -1
removetime    = -2
scale         = const(size.xscale) * Root,sysfvar(3), const(size.yscale) * Root,sysfvar(3)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 8200:            Heart (2P)]
type          = Explod
trigger1      = RoundState < 3
trigger1      = TeamSide = 2
trigger1      = !NumExplod(8230)
trigger1      = (Root,StateNo != [3020,3099]) || Root,MoveType = H
anim          = 8220 + ifelse(Root,palno=12,Root,fvar(35)>=3,Root,fvar(35)>=5)
id            = 8220 + 10*ifelse(Root,palno=12,Root,fvar(35)>=3,Root,fvar(35)>=5)
postype       = Right
pos           = root,var(22) - 120,root,var(23) + 130
ownpal        = 0
sprpriority   = 100
ontop         = 1
bindtime      = -1
removetime    = -2
scale         = const(size.xscale) * Root,sysfvar(3), const(size.yscale) * Root,sysfvar(3)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 8200:            Dokidoki (1P)]
type          = Explod
trigger1      = RoundState < 3
trigger1      = root,fvar(35) > 0
trigger1      = gametime%var(0) = 0
trigger1      = TeamSide = 1
trigger1      = (Root,StateNo != [3020,3099]) || Root,MoveType = H
anim          = 7022
id            = 8221
postype       = Left
pos           = root,var(22) - 40,root,var(23) + 130
ownpal        = 0
sprpriority   = 99
ontop         = 0
bindtime      = -1
removetime    = -2
scale         = const(size.xscale) * Root,sysfvar(3), const(size.yscale) * Root,sysfvar(3)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 8200:            Dokidoki (2P)]
type          = Explod
trigger1      = RoundState < 3
trigger1      = root,fvar(35) > 0
trigger1      = gametime%var(0) = 0
trigger1      = TeamSide = 2
trigger1      = (Root,StateNo != [3020,3099]) || Root,MoveType = H
anim          = 7022
id            = 8221
postype       = Right
pos           = root,var(22) - 120,root,var(23) + 130
ownpal        = 0
sprpriority   = 99
ontop         = 0
bindtime      = -1
removetime    = -2
scale         = const(size.xscale) * Root,sysfvar(3), const(size.yscale) * Root,sysfvar(3)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 0, RemoveExplod]
type = null;RemoveExplod
trigger1 = 1
ignorehitpause = 1

;==============================================================================;
[Statedef 8520]
type = A
velset = 0, 0
anim = 8520
sprpriority = 100

[State 8520, Assert]
type = assertspecial
trigger1 = 1
flag = noshadow
ignoreHitPause = 1

[State 8520, Assert]
type = assertspecial
trigger1 = time < 40
flag = nobardisplay
flag2 = noBG
flag3 = noFG

[State 8520, Rotate]
type = angleset
trigger1 = !time
value = 6 * (random % 60)

[State 8520, Rotate]
type = angleadd
trigger1 = 1
value = -6

[State 8520, Scale]
type = angledraw
trigger1 = time < 16
scale = (0.03125 * time), (0.03125 * time)
ignoreHitPause = 1

[State 8520, Scale]
type = angledraw
trigger1 = time >= 16
scale = 0.5, 0.5
ignoreHitPause = 1

[State 8520, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256, 256
ignoreHitPause = 1

[State 8520, Lines]
type = explod
trigger1 = time = 0 || time = 8 || time = 16 || time = 24
anim = 8521
ID = ifelse(time = 24, 4, ifelse(time = 16, 3, ifelse(time = 8, 2, 1)))
sprpriority = 100
postype = p1
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
removetime = 16
bindtime = -1
supermovetime = -1

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(1)
ID = 1
scale = 1 -(0.0625 * time), 1 -(0.0625 * time)
trans = addalpha
alpha = ifelse(time < 4, 64 * time, 256), 256

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(2)
ID = 2
scale = 1 -(0.0625 * (time -8)), 1 -(0.0625 * (time -8))
trans = addalpha
alpha = ifelse((time -8) < 4, 64 * (time -8), 256), 256

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(3)
ID = 3
scale = 1 -(0.0625 * (time -16)), 1 -(0.0625 * (time -16))
trans = addalpha
alpha = ifelse((time -16) < 4, 64 * (time -16), 256), 256

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(4)
ID = 4
scale = 1 -(0.0625 * (time -24)), 1 -(0.0625 * (time -24))
trans = addalpha
alpha = ifelse((time -24) < 4, 64 * (time -24), 256), 256

[State 8520, Circle]
type = explod
trigger1 = time = 24
anim = 8522
ID = 10
sprpriority = 100
postype = p1
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
removetime = 32
bindtime = -1
supermovetime = -1

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(10)
ID = 10
scale = 2 -(0.125 * (time -24)), 2 -(0.125 * (time -24))
trans = addalpha
alpha = ifelse((time -24) < 4, 64 * (time -24), 256), 256

[State 8520, Safety]
type = removeexplod
trigger1 = time >= 40

[State 8520, End]
type = destroyself
trigger1 = time >= 40

;==============================================================================;
[Statedef 9999]
type     = A
movetype = I
physics  = N
anim     = 9999
ctrl     = 0

;-------[ Movement ]-------;

[State 9999:            Self]
type           = SelfState
trigger1       = !IsHelper
value          = 0
ctrl           = 1
ignorehitpause = 1

[State 9999:            In Visible]
type           = AssertSpecial
trigger1       = 1
flag           = NoShadow
flag2          = InVisible
ignorehitpause = 1

;-------[ Check AI or Player ]-------;

[State 10000, AI Switch]
type=varset
trigger1=command="up"&&root,command="up"
trigger2=command="down"&&root,command="down"
trigger3=command="back"&&root,command="back"
trigger4=command="fwd"&&root,command="fwd"
trigger5=command="a"&&root,command="a"
trigger6=command="b"&&root,command="b"
trigger7=command="c"&&root,command="c"
trigger8=command="x"&&root,command="x"
trigger9=command="y"&&root,command="y"
trigger10=command="z"&&root,command="z"
trigger11=command="start"&&root,command="start"
var(59)=-1

[State 10000, DestroySelf]
Type = DestroySelf
triggerAll = isHelper
Trigger1 = root,var(59)||var(59)=-1
trigger2=command="up"&&root,command="up"
trigger3=command="down"&&root,command="down"
trigger4=command="back"&&root,command="back"
trigger5=command="fwd"&&root,command="fwd"
trigger6=command="a"&&root,command="a"
trigger7=command="b"&&root,command="b"
trigger8=command="c"&&root,command="c"
trigger9=command="x"&&root,command="x"
trigger10=command="y"&&root,command="y"
trigger11=command="z"&&root,command="z"
trigger12=command="start"&&root,command="start"

[State 10000, AION]
type=varset
triggerall=var(59)!=-1
trigger1=root,command="up"
trigger2=root,command="down"
trigger3=root,command="back"
trigger4=root,command="fwd"
trigger5=root,command="a"
trigger6=root,command="b"
trigger7=root,command="c"
trigger8=root,command="x"
trigger9=root,command="y"
trigger10=root,command="z"
trigger11=root,command="start"
var(59)=1

;==============================================================================;
[Statedef 10000, Stiff calculation]
anim = 9999
ctrl = 0

[State 10000]
type = assertspecial
trigger1 = 1
flag = invisible
flag2 = noshadow

[State 10000]
type = NotHitBy
value = SCA
trigger1 = 1

[State 10000]
type = PlayerPush
trigger1 = 1
value = 0

[State 10000]
type = SprPriority
trigger1 = 1
value = -5

[State 10000]
type=selfstate
trigger1=!ishelper
value=0

[State -2]
type=varadd
trigger1=var(0) > 0
var(0)=-1
ignorehitpause=1

[State -2]
type=varset
triggerall=var(0)>0
trigger1=EnemyNear(root,var(58)),Movetype!=H
var(0)=0

[State -2]
type=varset
triggerall=EnemyNear(root,var(58)),Movetype=H
triggerall=EnemyNear(root,var(58)),stateno < 200
triggerall=EnemyNear(root,var(58)),Statetype=A
trigger1=!EnemyNear(root,var(58)),gethitvar(fall)
trigger1=!(EnemyNear(root,var(58)),hitshakeover)
trigger1=EnemyNear(root,var(58)),time=1 || var(0)=0
var(0)=EnemyNear(root,var(58)),gethitvar(ctrltime)+EnemyNear(root,var(58)),gethitvar(hitshaketime)+1
ignorehitpause=1

[State -2]
type=varset
triggerall=EnemyNear(root,var(58)),Movetype=H
triggerall=EnemyNear(root,var(58)),stateno < 200
triggerall=EnemyNear(root,var(58)),Statetype!=A
trigger1=!EnemyNear(root,var(58)),gethitvar(fall)
trigger1=!(EnemyNear(root,var(58)),hitshakeover)
trigger1=EnemyNear(root,var(58)),time=1 || var(0)=0
var(0)=ifelse(EnemyNear(root,var(58)),gethitvar(ctrltime)<EnemyNear(root,var(58)),gethitvar(hittime),EnemyNear(root,var(58)),gethitvar(ctrltime),EnemyNear(root,var(58)),gethitvar(hittime))+EnemyNear(root,var(58)),gethitvar(hitshaketime)+1
ignorehitpause=1

[State -2]
type=varset
triggerall=EnemyNear(root,var(58)),Movetype=H
triggerall=EnemyNear(root,var(58)),stateno > 199
trigger1=!EnemyNear(root,var(58)),gethitvar(fall)
trigger1=!(EnemyNear(root,var(58)),hitshakeover)
trigger1=EnemyNear(root,var(58)),time=1
var(0)=EnemyNear(root,var(58)),gethitvar(hittime)+EnemyNear(root,var(58)),gethitvar(hitshaketime)+1
ignorehitpause=1

[State -3, �¶μ�¼]
Type = VarSet
triggerall = var(55) = 0
trigger1 = root,Statetype = S
trigger1 = root,StateNo != [120,159]
trigger1 = EnemyNear(root,Var(58)),StateType != C
trigger1 = root,MoveType = H
;trigger1 = root,StateNo = [5000,5001]
trigger1 = (root,PrevStateNo=[120,130])||(root,PrevStateNo=[150,151])
V = 55
Value = EnemyNear(root,Var(58)),StateNo
ignorehitpause=1

[State -3, �жμ�¼]
Type = VarSet
triggerall = var(56) = 0
trigger1 = root,Statetype = C
trigger1 = root,StateNo != [120,159]
trigger1 = EnemyNear(root,Var(58)),StateType != A
trigger1 = root,MoveType = H
;trigger1 = root,StateNo = [5000,5011]
trigger1 = (root,PrevStateNo=131)||(root,PrevStateNo=[151,153])
V = 56
Value = EnemyNear(root,Var(58)),StateNo
ignorehitpause=1

;===========================================================================
;var(50��53)�������`�w�ӵ��ߌ���

;�饦����_ʼֱ��
[State 100000]
type=varset
trigger1=var(57)=0
var(52)=enemynear,numhelper

[State 100000]
type=varset
trigger1 = var(57)=0
var(53)=enemynear,numproj

[State 100000]
type=varset
trigger1=var(54)>=0&&var(57)=0
;trigger1=roundstate=1||roundstate=2&&time<5
trigger1=root,ctrl
var(57)=-60

[State 100000]
type=varadd
trigger1=roundstate=2
trigger1=var(57)<-1
var(57)=1

[State 100000]
type=varset
trigger1=roundstate=2
trigger1=var(57)>=1
trigger1=enemynear,numhelper=var(52)
trigger2=var(57)=[-2,-1]
var(57)=1

;���ډ������å�
[State 100000]
type=varset
trigger1=!var(50)
trigger1=!var(52)
trigger1=root,prevstateno=[190,194]
var(52)=enemynear,numhelper

[State 100000]
type=varset
trigger1 = !var(51)
trigger1 = !var(53)
trigger1=root,prevstateno=[190,194]
var(53)=enemynear,numproj

;�ѥ�`����֪
[State 100000]
type=varset
trigger1=roundstate=2
trigger1=var(57)>0
trigger1=enemynear,numhelper>var(52)
var(54)=enemynear,stateno

[State 100000]
type=varadd
trigger1=roundstate=2
trigger1=var(54)>0
trigger1=var(57)>0
trigger1=enemynear,numhelper>var(52)
trigger1=enemynear,stateno=var(54)
var(57)=1

;�F�ڤΥإ�ѩ`������
[State 100000]
type=varadd
trigger1=var(57)>0
trigger1=roundstate = 2
trigger1=enemynear,numhelper>var(52)
var(50)=1

[State 100000]
type=varset
trigger1=enemynear,numhelper=var(52)
trigger2=root,stateno=[150,155]
trigger3=var(50)>60
trigger4=enemynear,movetype=H||root,statetype=A;���ߺϷ�ֹ
trigger5=var(57)!=[1,5]
var(50)=0

[State 100000]
type=varadd
trigger1=enemynear,numproj>var(53)
var(51)=1

[State 100000]
type=varset
triggerall=roundstate = 2
trigger1=enemynear,numproj=var(53)
trigger2=root,stateno=[150,155]
trigger3=var(51)>60
var(51)=0

[State 100000]
type=varset
triggerall=!var(50)
trigger1=enemynear,ctrl
trigger2=root,stateno=[150,155]
var(52)=enemynear,numhelper

[State 100000]
type=varset
triggerall=!var(51)
trigger1=enemynear,ctrl
trigger2=root,stateno=[150,155]
var(53)=enemynear,numproj

[State 10000, DestroySelf]
Type = DestroySelf
triggerAll = isHelper
Trigger1 = ishelper && (root,life <= 0 || !root,Alive)

;==============================================================================;
[Statedef 11000, Edge distance measurement]
Type = A
Ctrl = 0
Anim = 0
Velset = ifelse(ishelper(11005),5,-5),0
Movetype = I
Physics = N
Sprpriority = 1

[State 11000]
type = assertspecial
trigger1 = 1
flag = invisible
flag2 = noshadow

[State 11000]
type = NotHitBy
value = SCA
trigger1 = 1

[State 11000]
type = PlayerPush
trigger1 = 1
value = 0

[State 11000]
type = SprPriority
trigger1 = 1
value = -5

[State 11000]
type=selfstate
trigger1=!ishelper
value=0

[state 11000]
Type=Projectile
Trigger1 = time = 0
Velocity = ifelse(ishelper(11005),5,-5),0
ProjID = ifelse(ishelper(11005),11005,11000)
Projanim = 0
projhits = 9999
projpriority = 9999
Offset = 0,9999
projstagebound = const(size.ground.front)
Projedgebound = 100000
Projremovetime = -1
supermovetime = 9999
pausemovetime = 9999

[state 21000]
type = velset
Trigger1 = !Root,NumProjID(ifelse(ishelper(11005),11005,11000)) && time
x = 0
y = 0

[State 21000]
Type = DestroySelf
Trigger1 = ishelper && (RoundState > 3 || Root,Life <= 0)

;==============================================================================;
; $Id$
;==============================================================================;
