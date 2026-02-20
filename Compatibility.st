; vim: set ts=4 sw=4 sts=4 expandtab: =========================================;
;                  [ „É´„Éä„ÉªÂß´Êú® from „É¥„Ç°„É≥„Ç¨„Éº„Éâ„Éó„É™„É≥„Çª„Çπ ]                  ;
;==============================================================================;

;------------------------------------------------------------------------------;
; Initialize (at the start of the round)
;------------------------------------------------------------------------------;
[Statedef 5900]
type            = S
movetype        = I
physics         = N
velset          = 0, 0
ctrl            = 0
sprpriority     = 0
movehitpersist  = 0
hitdefpersist   = 0
hitcountpersist = 0

;-------[ Variables ]-------;

[State 5900:            Var, 1, Clear all int variables]
type     = VarRangeSet
trigger1 = !RoundsExisted
value    = 0

[State 5900:            Var, 2, Clear all float variables]
type     = VarRangeSet
trigger1 = !RoundsExisted
fvalue   = 0

;-------[ Palettes ]-------;

;[State 5900:            Remap Pal, 1, Set Palette of selection palette number]
;type     = RemapPal
;trigger1 = 1
;source   = 1, 1
;dest     = 1, PalNo

;-------[ Scale Compatibilities ]-------;

[State 5900:            SysFVar, 0, Game Window Width]
type       = VarSet
trigger1   = Time >= 0
sysfvar(0) = 320

[State 5900:            SysFVar, 1, Game Window Height]
type       = VarSet
trigger1   = Time >= 0
sysfvar(1) = 240

[State 5900:            SysFVar, 2, QVGA Pixel Ratio]
type       = VarSet
trigger1   = Time >= 0
sysfvar(2) = 1.0

[State 5900:            SysFVar, 3, VGA Pixel Ratio]
type       = VarSet
trigger1   = Time >= 0
sysfvar(3) = 0.5

[State 5900:            SysFVar, 4, HDTV Pixel Ratio]
type       = VarSet
trigger1   = Time >= 0
sysfvar(4) = 0.25

;-------[ Helpers ]-------;

[State 5900:            Call Config Helper]
type          = Helper
trigger1      = Time = 0
helpertype    = Normal
name          = "Config Helper"
stateno       = 9000
id            = 9000
ownpal        = 0
keyctrl       = 0
supermovetime = 2147483647
pausemovetime = 2147483647

;-------[ Initialize Bulletes ]-------;

[State 5900:            Set Bullets]
type     = VarSet
trigger1 = 1
v        = 27
value    = 9

[State 5900:            Set Last-Shooting Count]
type     = VarSet
trigger1 = 1
v        = 28
value    = 2

;-------[ States ]-------;

[State 5900:            State, 1, Intro for Round 1]
type     = ChangeState
trigger1 = RoundNo = 1
value    = 190

[State 5900:            State, 2, All other rounds]
type     = ChangeState
trigger1 = 1
value    = 0

;==============================================================================;
; States for AI
;==============================================================================;
;---------------------------------------------------------------------------
; «∞Ω¯Walk AI”√ 
[Statedef 19]
type    = S
physics = S
sprpriority = 0
anim = 20
ctrl = 0

[State 19, 1]
type = Turn
trigger1 = P2dist X < 0

[State 19, 2]
type = VelSet
trigger1 = 1
x = const(velocity.walk.fwd.x)

[State 19, 5]
type = changestate
trigger1 = roundstate != 2
trigger2 = P2BodyDist X < 45
trigger3 = inguarddist
trigger3 = random <= 100*var(59)
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; ∫ÛÕÀWalk AI”√ 
[Statedef 21]
type    = S
physics = S
sprpriority = 0
anim = 21
ctrl = 0

[State 21, 1]
type = Turn
trigger1 = P2dist X < 0

[State 21, 2]
type = VelSet
trigger1 = 1
x = const(velocity.walk.back.x)

[State 21, 5]
type = changestate
trigger1 = roundstate != 2
trigger2 = P2BodyDist X > 340
trigger3 = inguarddist
trigger3 = random <= 100*var(59)
trigger4 = BackEdgeBodyDist <= 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; AI«∞–°Ã¯ 
[Statedef 31]
type        = S
movetype    = I
physics     = N
ctrl        = 0
sprpriority = 1

;-------[ Anim ]-------;

[State 40:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 40

[State 40:          Anim, 2, Dash Jump]
type       = ChangeAnim
triggerall = Time = 0
trigger1   = PrevStateNo = 100
trigger1   = sysvar(1) = 1
trigger2   = PrevStateNo = 52       ; ÈÄ£Á∂ö„Ç∏„É£„É≥„Éó
value      = 40
elem       = 2

;-------[ Movement ]-------;

[State 40:          Invincible for Throw]
type     = NotHitBy
trigger1 = 1
value    = SCA, NT, ST, HT
time     = 1

[State 40:          Forward Jump]
type       = VarSet
trigger1   = time = 0
sysvar(1)  = 1

[State 40:          Small Jump]
type       = VarSet
trigger1   = time = 0
sysvar(4)  = -1

[State 40:          Vel, Normal Jump]
type     = VelSet
trigger1 = AnimTime = 0
x        = ifelse(sysvar(1) = 0, const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x))) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.45, 0.75))
y        = const(velocity.jump.y) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.15, 0.75))

[State 40:          Vel, Dash Jump]
type     = VelSet
trigger1 = AnimTime = 0
trigger1 = PrevStateNo = 100
trigger1 = sysvar(1) = 1
x        = const(velocity.runjump.fwd.x)
y        = const(velocity.runjump.y)

[State 40, 8]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AI‘≠µÿ–°Ã¯
[Statedef 32]
type        = S
movetype    = I
physics     = N
ctrl        = 0
sprpriority = 1

;-------[ Anim ]-------;

[State 40:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 40

[State 40:          Anim, 2, Dash Jump]
type       = ChangeAnim
triggerall = Time = 0
trigger1   = PrevStateNo = 100
trigger1   = sysvar(1) = 1
trigger2   = PrevStateNo = 52       ; ÈÄ£Á∂ö„Ç∏„É£„É≥„Éó
value      = 40
elem       = 2

;-------[ Movement ]-------;

[State 40:          Invincible for Throw]
type     = NotHitBy
trigger1 = 1
value    = SCA, NT, ST, HT
time     = 1

[State 40:          Reset Dir]
type       = VarSet
trigger1   = time = 0
sysvar(1)  = 0

[State 40:          Small Jump]
type       = VarSet
trigger1   = time = 0
sysvar(4)  = -1

[State 40:          Vel, Normal Jump]
type     = VelSet
trigger1 = AnimTime = 0
x        = ifelse(sysvar(1) = 0, const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x))) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.45, 0.75))
y        = const(velocity.jump.y) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.15, 0.75))

[State 40:          Vel, Dash Jump]
type     = VelSet
trigger1 = AnimTime = 0
trigger1 = PrevStateNo = 100
trigger1 = sysvar(1) = 1
x        = const(velocity.runjump.fwd.x)
y        = const(velocity.runjump.y)

[State 40, 8]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AI∫Û–°Ã¯
[Statedef 33]
type        = S
movetype    = I
physics     = N
ctrl        = 0
sprpriority = 1

;-------[ Anim ]-------;

[State 40:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 40

[State 40:          Anim, 2, Dash Jump]
type       = ChangeAnim
triggerall = Time = 0
trigger1   = PrevStateNo = 100
trigger1   = sysvar(1) = 1
trigger2   = PrevStateNo = 52       ; ÈÄ£Á∂ö„Ç∏„É£„É≥„Éó
value      = 40
elem       = 2

;-------[ Movement ]-------;

[State 40:          Invincible for Throw]
type     = NotHitBy
trigger1 = 1
value    = SCA, NT, ST, HT
time     = 1

[State 40:          Back Jump]
type       = VarSet
trigger1   = time = 0
sysvar(1)  = -1

[State 40:          Small Jump]
type       = VarSet
trigger1   = time = 0
sysvar(4)  = -1

[State 40:          Vel, Normal Jump]
type     = VelSet
trigger1 = AnimTime = 0
x        = ifelse(sysvar(1) = 0, const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x))) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.45, 0.75))
y        = const(velocity.jump.y) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.15, 0.75))

[State 40:          Vel, Dash Jump]
type     = VelSet
trigger1 = AnimTime = 0
trigger1 = PrevStateNo = 100
trigger1 = sysvar(1) = 1
x        = const(velocity.runjump.fwd.x)
y        = const(velocity.runjump.y)

[State 40, 8]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AI«∞Ã¯
[Statedef 34]
type        = S
movetype    = I
physics     = N
ctrl        = 0
sprpriority = 1

;-------[ Anim ]-------;

[State 40:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 40

[State 40:          Anim, 2, Dash Jump]
type       = ChangeAnim
triggerall = Time = 0
trigger1   = PrevStateNo = 100
trigger1   = sysvar(1) = 1
trigger2   = PrevStateNo = 52       ; ÈÄ£Á∂ö„Ç∏„É£„É≥„Éó
value      = 40
elem       = 2

;-------[ Movement ]-------;

[State 40:          Invincible for Throw]
type     = NotHitBy
trigger1 = 1
value    = SCA, NT, ST, HT
time     = 1

[State 40:          Forward Jump]
type       = VarSet
trigger1   = time = 0
sysvar(1)  = 1

[State 40:          Reset High]
type       = VarSet
trigger1   = time = 0
sysvar(4)  = 0

[State 40:          Vel, Normal Jump]
type     = VelSet
trigger1 = AnimTime = 0
x        = ifelse(sysvar(1) = 0, const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x))) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.45, 0.75))
y        = const(velocity.jump.y) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.15, 0.75))

[State 40:          Vel, Dash Jump]
type     = VelSet
trigger1 = AnimTime = 0
trigger1 = PrevStateNo = 100
trigger1 = sysvar(1) = 1
x        = const(velocity.runjump.fwd.x)
y        = const(velocity.runjump.y)

[State 40, 8]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AI‘≠µÿÃ¯
[Statedef 35]
type        = S
movetype    = I
physics     = N
ctrl        = 0
sprpriority = 1

;-------[ Anim ]-------;

[State 40:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 40

[State 40:          Anim, 2, Dash Jump]
type       = ChangeAnim
triggerall = Time = 0
trigger1   = PrevStateNo = 100
trigger1   = sysvar(1) = 1
trigger2   = PrevStateNo = 52       ; ÈÄ£Á∂ö„Ç∏„É£„É≥„Éó
value      = 40
elem       = 2

;-------[ Movement ]-------;

[State 40:          Invincible for Throw]
type     = NotHitBy
trigger1 = 1
value    = SCA, NT, ST, HT
time     = 1

[State 40:          Reset Dir]
type       = VarSet
trigger1   = time = 0
sysvar(1)  = 0

[State 40:          Reset High]
type       = VarSet
trigger1   = time = 0
sysvar(4)  = 0

[State 40:          Vel, Normal Jump]
type     = VelSet
trigger1 = AnimTime = 0
x        = ifelse(sysvar(1) = 0, const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x))) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.45, 0.75))
y        = const(velocity.jump.y) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.15, 0.75))

[State 40:          Vel, Dash Jump]
type     = VelSet
trigger1 = AnimTime = 0
trigger1 = PrevStateNo = 100
trigger1 = sysvar(1) = 1
x        = const(velocity.runjump.fwd.x)
y        = const(velocity.runjump.y)

[State 40, 8]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AI∫ÛÃ¯
[Statedef 36]
type        = S
movetype    = I
physics     = N
ctrl        = 0
sprpriority = 1

;-------[ Anim ]-------;

[State 40:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 40

[State 40:          Anim, 2, Dash Jump]
type       = ChangeAnim
triggerall = Time = 0
trigger1   = PrevStateNo = 100
trigger1   = sysvar(1) = 1
trigger2   = PrevStateNo = 52       ; ÈÄ£Á∂ö„Ç∏„É£„É≥„Éó
value      = 40
elem       = 2

;-------[ Movement ]-------;

[State 40:          Invincible for Throw]
type     = NotHitBy
trigger1 = 1
value    = SCA, NT, ST, HT
time     = 1

[State 40:          Back Jump]
type       = VarSet
trigger1   = time = 0
sysvar(1)  = -1

[State 40:          Reset High]
type       = VarSet
trigger1   = time = 0
sysvar(4)  = 0

[State 40:          Vel, Normal Jump]
type     = VelSet
trigger1 = AnimTime = 0
x        = ifelse(sysvar(1) = 0, const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x))) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.45, 0.75))
y        = const(velocity.jump.y) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.15, 0.75))

[State 40:          Vel, Dash Jump]
type     = VelSet
trigger1 = AnimTime = 0
trigger1 = PrevStateNo = 100
trigger1 = sysvar(1) = 1
x        = const(velocity.runjump.fwd.x)
y        = const(velocity.runjump.y)

[State 40, 8]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AI«∞¥ÛÃ¯
[Statedef 37]
type        = S
movetype    = I
physics     = N
ctrl        = 0
sprpriority = 1

;-------[ Anim ]-------;

[State 40:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 40

[State 40:          Anim, 2, Dash Jump]
type       = ChangeAnim
triggerall = Time = 0
trigger1   = PrevStateNo = 100
trigger1   = sysvar(1) = 1
trigger2   = PrevStateNo = 52       ; ÈÄ£Á∂ö„Ç∏„É£„É≥„Éó
value      = 40
elem       = 2

;-------[ Movement ]-------;

[State 40:          Invincible for Throw]
type     = NotHitBy
trigger1 = 1
value    = SCA, NT, ST, HT
time     = 1

[State 40:          Forward Jump]
type       = VarSet
trigger1   = time = 0
sysvar(1)  = 1

[State 40:          High Jump]
type       = VarSet
trigger1   = time = 0
sysvar(4)  = 1

[State 40:          Vel, Normal Jump]
type     = VelSet
trigger1 = AnimTime = 0
x        = ifelse(sysvar(1) = 0, const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x))) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.45, 0.75))
y        = const(velocity.jump.y) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.15, 0.75))

[State 40:          Vel, Dash Jump]
type     = VelSet
trigger1 = AnimTime = 0
trigger1 = PrevStateNo = 100
trigger1 = sysvar(1) = 1
x        = const(velocity.runjump.fwd.x)
y        = const(velocity.runjump.y)

[State 40, 8]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AI‘≠µÿ¥ÛÃ¯
[Statedef 38]
type        = S
movetype    = I
physics     = N
ctrl        = 0
sprpriority = 1

;-------[ Anim ]-------;

[State 40:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 40

[State 40:          Anim, 2, Dash Jump]
type       = ChangeAnim
triggerall = Time = 0
trigger1   = PrevStateNo = 100
trigger1   = sysvar(1) = 1
trigger2   = PrevStateNo = 52       ; ÈÄ£Á∂ö„Ç∏„É£„É≥„Éó
value      = 40
elem       = 2

;-------[ Movement ]-------;

[State 40:          Invincible for Throw]
type     = NotHitBy
trigger1 = 1
value    = SCA, NT, ST, HT
time     = 1

[State 40:          Reset Dir]
type      = VarSet
trigger1  = Time = 0
sysvar(1) = 0

[State 40:          High Jump]
type       = VarSet
trigger1   = time = 0
sysvar(4)  = 1

[State 40:          Vel, Normal Jump]
type     = VelSet
trigger1 = AnimTime = 0
x        = ifelse(sysvar(1) = 0, const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x))) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.45, 0.75))
y        = const(velocity.jump.y) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.15, 0.75))

[State 40:          Vel, Dash Jump]
type     = VelSet
trigger1 = AnimTime = 0
trigger1 = PrevStateNo = 100
trigger1 = sysvar(1) = 1
x        = const(velocity.runjump.fwd.x)
y        = const(velocity.runjump.y)

[State 40, 8]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AI∫Û¥ÛÃ¯
[Statedef 39]
type        = S
movetype    = I
physics     = N
ctrl        = 0
sprpriority = 1

;-------[ Anim ]-------;

[State 40:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 40

[State 40:          Anim, 2, Dash Jump]
type       = ChangeAnim
triggerall = Time = 0
trigger1   = PrevStateNo = 100
trigger1   = sysvar(1) = 1
trigger2   = PrevStateNo = 52       ; ÈÄ£Á∂ö„Ç∏„É£„É≥„Éó
value      = 40
elem       = 2

;-------[ Movement ]-------;

[State 40:          Invincible for Throw]
type     = NotHitBy
trigger1 = 1
value    = SCA, NT, ST, HT
time     = 1

[State 40:          Back Jump]
type       = VarSet
trigger1   = time = 0
sysvar(1)  = -1

[State 40:          High Jump]
type       = VarSet
trigger1   = time = 0
sysvar(4)  = 1

[State 40:          Vel, Normal Jump]
type     = VelSet
trigger1 = AnimTime = 0
x        = ifelse(sysvar(1) = 0, const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x))) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.45, 0.75))
y        = const(velocity.jump.y) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.15, 0.75))

[State 40:          Vel, Dash Jump]
type     = VelSet
trigger1 = AnimTime = 0
trigger1 = PrevStateNo = 100
trigger1 = sysvar(1) = 1
x        = const(velocity.runjump.fwd.x)
y        = const(velocity.runjump.y)

[State 40, 8]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; AI‘≠µÿ–°Ã¯£®∂‘ø’£© 
[Statedef 60]
type        = S
movetype    = I
physics     = N
ctrl        = 0
sprpriority = 1

;-------[ Anim ]-------;

[State 40:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 40

[State 40:          Anim, 2, Dash Jump]
type       = ChangeAnim
triggerall = Time = 0
trigger1   = PrevStateNo = 100
trigger1   = sysvar(1) = 1
trigger2   = PrevStateNo = 52       ; ÈÄ£Á∂ö„Ç∏„É£„É≥„Éó
value      = 40
elem       = 2

;-------[ Movement ]-------;

[State 40:          Invincible for Throw]
type     = NotHitBy
trigger1 = 1
value    = SCA, NT, ST, HT
time     = 1

[State 40:          Reset Dir]
type       = VarSet
trigger1   = time = 0
sysvar(1)  = 0

[State 40:          Small Jump]
type       = VarSet
trigger1   = time = 0
sysvar(4)  = -1

[State 40:          Vel, Normal Jump]
type     = VelSet
trigger1 = AnimTime = 0
x        = ifelse(sysvar(1) = 0, const(velocity.jump.neu.x), ifelse(sysvar(1) = 1, const(velocity.jump.fwd.x), const(velocity.jump.back.x))) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.45, 0.75))
y        = const(velocity.jump.y) * ifelse(sysvar(4) = 0, 1.0, ifelse(sysvar(4) > 0, 1.15, 0.75))

[State 40:          Vel, Dash Jump]
type     = VelSet
trigger1 = AnimTime = 0
trigger1 = PrevStateNo = 100
trigger1 = sysvar(1) = 1
x        = const(velocity.runjump.fwd.x)
y        = const(velocity.runjump.y)

[State 40, 8]
type = ChangeState
trigger1 = AnimTime = 0
value = 61
ctrl = 0

;------------------------------------------------------------------------------;
[Statedef 61]
type    = A
physics = A
ctrl    = 0

;-------[ Anim ]-------;

[State 50:          Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = ifelse((Vel X) = 0, 41, ifelse((Vel X) > 0, 42, 43))

[State 50:          Anim, 2]
type       = ChangeAnim
trigger1   = Vel Y > (sysfvar(4) * -8)
trigger1   = SelfAnimExist(Anim + 3)
value      = Anim + 3
persistent = 0

;-------[ Sounds ]-------;

[State 50:          SE, 1]
type     = PlaySnd
trigger1 = Time = 0
trigger1 = PrevStateNo != 45
value    = 9, 5 + (sysvar(4) > 0)

[State 50:          SE, 2]
type     = PlaySnd
trigger1 = Time = 0
trigger1 = PrevStateNo = 45
value    = 9, 23

;-------[ Effects ]-------;

[State 50:          AfterImage]
type        = AfterImage
trigger1    = Time = 0
trigger1    = sysvar(4) > 0
time        = 42
palbright   = 1, 1, 1
palcontrast = 128, 128, 128
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
length      = 9
trans       = Add1
timegap     = 2
framegap    = 4
persistent  = 0

;-------[ Vars ]-------;

[State 50:          Reset Dir]
type      = VarSet
trigger1  = Time = 0
sysvar(1) = 0

[State 50:          Reset High]
type      = VarSet
trigger1  = Time = 0
sysvar(4) = 0

[State 1350:            Fall]
type     = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value    = 52

;==============================================================================;
; Â∏∏ÊôÇÁõ£Ë¶ñ„Çπ„ÉÜ„Éº„Éà -3
;------------------------------------------------------------------------------;
; 1. ÊôÇÈñìÂÅúÊ≠¢‰∏≠„ÇÇÂÆüË°å„Åï„Çå„Çã
; 2. Áõ∏Êâã„Å´„Çπ„ÉÜ„Éº„Éà„ÇíÂ•™„Çè„Çå„Å¶„ÅÑ„Çã„Å®ÂÆüË°å„Åï„Çå„Å™„ÅÑ
; 3. PlayerÊâ±„ÅÑ„ÅÆ„Éò„É´„Éë„Éº„ÅåÂèÇÁÖß„Åô„Çã
;==============================================================================;
[Statedef -3]

[State -3, PlaySnd]
Type = PlaySnd
triggerall = !IsHelper
triggerall = StateNo = [19,21]
trigger1 = Anim = 20
trigger1 = animelemtime(2) = 1
trigger2 = Anim = 21
trigger2 = animelemtime(6) = 1
Value = S9, 8
Channel = 8

[State -3, PlaySnd]
Type = PlaySnd
triggerall = !IsHelper
triggerall = StateNo = [19,21]
trigger1 = Anim = 20
trigger1 = animelemtime(7) = 1
trigger2 = Anim = 21
trigger2 = animelemtime(12) = 1
Value = S9, 9
Channel = 9

;===============================================================================
;AI
;===============================================================================
;-------------------------------------------------------------------------------

[State -3, ∞‘ÃÂ∏–÷™]
type = VarSet
triggerall = !ishelper
triggerall = Var(59)
triggerall = palno != 12
triggerall = !NumTarget
triggerall = EnemyNear(Var(58)),StateNo != [5000,5210]
triggerall = EnemyNear(Var(58)),StateNo != [120,159]
trigger1   = MoveContact = 1
trigger2   = ProjContact = 1
v = 52
value = Var(13)
ignorehitpause = 1

[State -3, ∞‘ÃÂ∏–÷™]
type = Null
triggerall = !ishelper
triggerall = Var(59)
triggerall = RoundState < 2
triggerall = !Var(52)
trigger1   = Var(52) := -1 || 1

[State -3, ¡¨∂Œ≈–∂œ3]
type = VarAdd
triggerall = !ishelper
triggerall = Var(59)
triggerall = fvar(36) < 2
triggerall = EnemyNear(Var(58)),alive
triggerall = EnemyNear(Var(58)),MoveType = H
triggerall = EnemyNear(Var(58)),StateType = S
triggerall = EnemyNear(Var(58)),facing != facing
trigger1   = StateNo = 1521
trigger1   = AnimElem = 4
fv = 36
value = 1

[State -3, ¡¨∂Œ≈–∂œ3]
type = VarAdd
triggerall = !ishelper
triggerall = Var(59)
triggerall = fvar(36) > 0
triggerall = EnemyNear(Var(58)),alive
triggerall = EnemyNear(Var(58)),StateType != A
triggerall = StateNo = 1521
trigger1   = ProjContactTime(7100) = 1
trigger2   = MoveContact = 1
fv = 36
value = -1
ignorehitpause = 1

[State -3, ¡¨∂Œ≈–∂œ2]
type = VarSet
triggerall = !ishelper
triggerall = Var(59)
triggerall = EnemyNear(Var(58)),MoveType = H
triggerall = EnemyNear(Var(58)),StateType = A
trigger1   = EnemyNear(Var(58)),StateNo = [4000,4001]
trigger1   = Var(27) < 6
v = 18
value = 1

[State -3, ¡¨∂Œ≈–∂œ2ª÷∏¥]
type = VarSet
triggerall = !ishelper
triggerall = Var(59)
trigger1 = EnemyNear(Var(58)),MoveType != H
trigger2 = EnemyNear(Var(58)),StateType = L
trigger3 = EnemyNear(Var(58)),StateNo = [120,159]
v = 18
value = 0

[State -3, ¡¨∂Œ≈–∂œ1]
type = VarAdd
triggerall = !ishelper
triggerall = Var(59)
triggerall = EnemyNear(Var(58)),MoveType = H
triggerall = EnemyNear(Var(58)),StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
triggerall = EnemyNear(Var(58)),StateNo != [120,159]
trigger1   = NumHelper(20000) && Helper(20000),StateNo = 20200 && Helper(20000),time = 2
trigger2   = NumHelper(20000) && Helper(20000),StateNo = 20210 && Helper(20000),time = 2
trigger3   = NumHelper(21000) && Helper(21000),StateNo = 21200 && Helper(21000),time = 2
trigger4   = NumHelper(21000) && Helper(21000),StateNo = 21210 && Helper(21000),time = 2
v = 16
value = 1

[State -3, ¡¨∂Œ≈–∂œ1ª÷∏¥]
type = VarSet
triggerall = !ishelper
triggerall = Var(59)
trigger1 = EnemyNear(Var(58)),MoveType != H
trigger2 = EnemyNear(Var(58)),StateType = L
trigger3 = EnemyNear(Var(58)),StateNo = [120,159]
v = 16
value = 0

[State -3, ‘§±∏◊”µØ ˝1]
type = VarSet
triggerall = !ishelper
triggerall = Var(59)
trigger1   = StateNo = 1505
trigger2   = StateNo = 1515
v = 14
value = 1

[State -3, ‘§±∏◊”µØ ˝2]
type = VarSet
triggerall = !ishelper
triggerall = Var(59)
trigger1   = StateNo = 1525
trigger2   = StateNo = 1535
trigger3   = StateNo = 1545
trigger4   = StateNo = 1565
v = 14
value = 2

[State -3, ‘§±∏◊”µØ ˝3]
type = VarSet
triggerall = !ishelper
triggerall = Var(59)
trigger1   = StateNo = 1555
trigger2   = StateNo = 1575
v = 14
value = 3

[State -3, ‘§±∏◊”µØ ˝ªπ‘≠]
type = VarSet
triggerall = !ishelper
triggerall = Var(59)
trigger1   = StateNo = 1000
trigger2   = StateNo != 1505
trigger2   = StateNo != 1515
trigger2   = StateNo != 1525
trigger2   = StateNo != 1535
trigger2   = StateNo != 1545
trigger2   = StateNo != 1555
trigger2   = StateNo != 1565
trigger2   = StateNo != 1575
v = 14
value = 0
ignorehitpause = 1

[State -3, ∑«π•ª˜◊¥Ã¨∂‘ ÷◊¥Ã¨∫≈º«¬º]
type = VarSet
triggerall = !ishelper
triggerall = Var(59)
trigger1   = MoveType != A
v = 15
value = EnemyNear(Var(58)),StateNo
ignorehitpause = 1

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;∑¿”˘∫Û«–∑¥ 
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -3, 5A]
Type = ChangeState
Value = 200
Triggerall = !ishelper
Triggerall = Var(59)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),Stateno != Var(57)
Triggerall = EnemyNear(Var(58)),Stateno != Var(56)
Triggerall = EnemyNear(Var(58)),Stateno != Var(54)
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = RoundState = 2
Triggerall = P2Dist X >= 0
Triggerall = P2BodyDist X <= 45
Triggerall = P2BodyDist Y >= -65+ifelse((P2BodyDist X-10>0),(P2BodyDist X-10),0)
Triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),MoveType = I
Triggerall = !EnemyNear(Var(58)),Ctrl
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
Triggerall = Random <= Var(59)*100
Triggerall = Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 4
Triggerall = !Enemy,NumProj || Var(8) > 0
Trigger1 = PrevStateNo = [140,159]
Trigger2 = PrevStateNo = 52
Trigger3 = StateNo = 901
Trigger4 = PrevStateNo = 901
Trigger4 = PrevStateNo = [5200,5210]

[State -3, 2A]
Type = ChangeState
Value = 400
Triggerall = !ishelper
Triggerall = Var(59)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),Stateno != Var(57)
Triggerall = EnemyNear(Var(58)),Stateno != Var(56)
Triggerall = EnemyNear(Var(58)),Stateno != Var(54)
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = RoundState = 2
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2BodyDist Y >= -35
Triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),MoveType = I
Triggerall = !EnemyNear(Var(58)),Ctrl
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
Triggerall = Random <= Var(59)*100
Triggerall = Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 5
Triggerall = !Enemy,NumProj || Var(8) > 0
Trigger1 = PrevStateNo = [140,159]
Trigger2 = PrevStateNo = 52
Trigger3 = StateNo = 901
Trigger4 = PrevStateNo = 901
Trigger4 = PrevStateNo = [5200,5210]

[State -3, 5B]
Type = ChangeState
Value = 210
Triggerall = !ishelper
Triggerall = Var(59)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),Stateno != Var(57)
Triggerall = EnemyNear(Var(58)),Stateno != Var(56)
Triggerall = EnemyNear(Var(58)),Stateno != Var(54)
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = RoundState = 2
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2BodyDist Y >= -90
Triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),MoveType = I
Triggerall = !EnemyNear(Var(58)),Ctrl
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
Triggerall = Random <= Var(59)*100
Triggerall = Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 6
Triggerall = !Enemy,NumProj || Var(8) > 0
Trigger1 = PrevStateNo = [140,159]
Trigger2 = PrevStateNo = 52
Trigger3 = StateNo = 901
Trigger4 = PrevStateNo = 901
Trigger4 = PrevStateNo = [5200,5210]

[State -3, 2B]
Type = ChangeState
Value = 410
Triggerall = !ishelper
Triggerall = Var(59)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),Stateno != Var(57)
Triggerall = EnemyNear(Var(58)),Stateno != Var(56)
Triggerall = EnemyNear(Var(58)),Stateno != Var(54)
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = RoundState = 2
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 46
TriggerAll = P2BodyDist Y >= -30+ifelse((P2BodyDist X-26>0),(P2BodyDist X-26),0)
Triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),MoveType = I
Triggerall = !EnemyNear(Var(58)),Ctrl
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
Triggerall = Random <= Var(59)*100
Triggerall = Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 7
Triggerall = !Enemy,NumProj || Var(8) > 0
Trigger1 = PrevStateNo = [140,159]
Trigger2 = PrevStateNo = 52
Trigger3 = StateNo = 901
Trigger4 = PrevStateNo = 901
Trigger4 = PrevStateNo = [5200,5210]

[State -3, 5C]
Type = ChangeState
Value = 220
Triggerall = !ishelper
Triggerall = Var(59)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),Stateno != Var(57)
Triggerall = EnemyNear(Var(58)),Stateno != Var(56)
Triggerall = EnemyNear(Var(58)),Stateno != Var(54)
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = RoundState = 2
Triggerall = P2Dist X >= 0
Triggerall = P2BodyDist X <= 70
Triggerall = P2BodyDist Y >= -70
Triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),MoveType = I
Triggerall = !EnemyNear(Var(58)),Ctrl
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
Triggerall = Random <= Var(59)*100
Triggerall = Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 9
Triggerall = !Enemy,NumProj || Var(8) > 0
Trigger1 = PrevStateNo = [140,159]
Trigger2 = PrevStateNo = 52
Trigger3 = StateNo = 901
Trigger4 = PrevStateNo = 901
Trigger4 = PrevStateNo = [5200,5210]

[State -3, Gun Port Roar]]
Type = ChangeState
Value = 1100
Triggerall = !ishelper
Triggerall = Var(59)
Triggerall = Power >= 1000
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = RoundState = 2
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist X = [-5,75]
TriggerAll = P2BodyDist Y >= -165+ifelse(P2BodyDist X>0,P2BodyDist X,0)
Triggerall = StateNo = [150,155]
Triggerall = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),MoveType = I
Triggerall = !EnemyNear(Var(58)),Ctrl
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
Triggerall = Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 16
Triggerall = !Enemy,NumProj || palno = 12 || Var(8) > 0
Trigger1 = Random <= (1+1*(palno>=7)+2*(palno>=11))*Var(59)

[State -3, Revolver Method 1]
Type = ChangeState
Value = 1501
Triggerall = !ishelper
Triggerall = Var(59)
Triggerall = Var(27)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 130 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 130 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 130 || palno = 12
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = RoundState = 2
Triggerall = !InGuardDist || EnemyNear(Var(58)),facing = facing || EnemyNear(Var(58)),HitDefAttr = SCA,AT || palno >= 7 || (StateNo = [150,155])
Triggerall = P2Dist X >= 0
Triggerall = P2BodyDist X >= 210 || (P2BodyDist X >= 110 && NumProjID(20220)) || EnemyNear(Var(58)),StateNo != Var(52) || EnemyNear(Var(58)),MoveType = A
TriggerAll = P2BodyDist Y >= -70
Triggerall = Ctrl || StateNo = 19 || StateNo = 21 || ((StateNo = [150,155]) && Power >= 1000)
Triggerall = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),MoveType = I
Triggerall = !EnemyNear(Var(58)),Ctrl
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
Triggerall = Random <= Var(59)*100
Triggerall = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 7+floor(P2BodyDist X/Ceil(144*const(size.xscale)))) || EnemyNear(Var(58)),HitDefAttr = SCA,AT
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = PrevStateNo = [140,159]
Trigger2 = PrevStateNo = 52
Trigger3 = StateNo = 901
Trigger4 = PrevStateNo = 901
Trigger4 = PrevStateNo = [5200,5210]
Trigger5 = StateNo = [150,155]
Trigger5 = Power >= 1000
Trigger5 = Random <= (1+1*(palno>=7)+2*(palno>=11))*Var(59)

[State -3, Revolver Method 2]
Type = ChangeState
Value = 1511
Triggerall = !ishelper
Triggerall = Var(59)
Triggerall = Var(27)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 120 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 120 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 120 || palno = 12
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = RoundState = 2
Triggerall = EnemyNear(Var(58)),HitDefAttr != SCA,AA,AT,AP || EnemyNear(Var(58)),HitDefAttr = SCA,AT || palno >= 7 || (StateNo = [150,155])
Triggerall = P2Dist X >= 0
Triggerall = P2BodyDist X <= 50+ifelse((EnemyNear(Var(58)),vel X<0),0,floor(14*(EnemyNear(Var(58)),vel X)))
Triggerall = P2BodyDist Y = [-145-floor(14*(EnemyNear(Var(58)),vel Y)+(14*(14+1)/2)*fvar(37)),-40]
Triggerall = Ctrl || StateNo = 19 || StateNo = 21 || StateNo = 1505 || ((StateNo = [150,155]) && Power >= 1000)
Triggerall = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),MoveType = I
Triggerall = !EnemyNear(Var(58)),Ctrl
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
Triggerall = Random <= Var(59)*100
Triggerall = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 15) || (EnemyNear(Var(58)),StateType = A && EnemyNear(Var(58)),Pos Y <= -40)
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = PrevStateNo = [140,159]
Trigger2 = PrevStateNo = 52
Trigger3 = StateNo = 901
Trigger4 = PrevStateNo = 901
Trigger4 = PrevStateNo = [5200,5210]
Trigger5 = StateNo = [150,155]
Trigger5 = Power >= 1000
Trigger5 = Random <= (1+1*(palno>=7)+2*(palno>=11))*Var(59)

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;∞º&«–∑¥ 
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -3, µÿ√Ê∏Òµ≤]
type = ChangeState
value = 900 + 10*(Enemynear(Var(58)),statetype = C||Enemynear(Var(58)),HitdefAttr = C,AA||(Enemynear(Var(58)),HitdefAttr = C,AA,AT&&palno >= 7))
Triggerall = !ishelper
triggerall = var(59)
triggerall = roundstate = 2
triggerall = StateType != A
triggerall = StateNo!=[150,155] 
triggerall = Enemynear(Var(58)),movetype = A
triggerall = EnemyNear(Var(58)),facing != facing || (stateno=[1500,1599]) || (((stateno=[200,499])||stateno=52)&&palno=12)
triggerall = !EnemyNear(Var(58)),MoveReversed
triggerall = Enemynear(Var(58)),HitdefAttr = SCA,AA || (Enemynear(Var(58)),HitdefAttr = SCA,AA,AT && palno >= 7) || (Enemynear(Var(58)),HitdefAttr = SCA,AA,AT,AP && (StateNo = [1500,1599]))
triggerall = P2Dist X >= 0 || (((stateno=[200,499])||stateno=52)&&palno=12)
triggerall = (P2BodyDist X = [-5,110]) || (((stateno=[200,499])||stateno=52)&&palno=12)
triggerall = P2BodyDist Y >= -100 || (((stateno=[200,499])||stateno=52)&&palno=12) 
trigger1 = Enemynear(Var(58)),Animtime <= -7-6*(EnemyNear(Var(58)),StateType=C) || (StateNo = [1500,1599])
trigger1 = (Random <=Var(45)*(100-(100*Life/const(data.life))) + 200*(stateno=[1500,1599])) || Var(45) >= 10
trigger1 = ctrl||stateno=19||stateno=21||(stateno=[120,139])||stateno=1505||stateno=1515||stateno=1525||stateno=1535||stateno=1545||stateno=1555||stateno=1565||stateno=1575
trigger2 = palno = 12
trigger2 = (Random <=400+Var(45)*(200-(100*Life/const(data.life)))) || Var(45) >= 10
trigger2 = (stateno=[200,499])||stateno=52
trigger2 = EnemyNear(Var(58)),StateNo != Var(15)
IgnoreHitPause = 1

[State -3, ø’÷–∏Òµ≤]
type = ChangeState
value = 920
Triggerall = !ishelper
triggerall = var(59)
triggerall = roundstate = 2
triggerall = StateType = A
triggerall = StateNo!=[150,155] 
triggerall = Enemynear(Var(58)),movetype = A
triggerall = EnemyNear(Var(58)),facing != facing || ((stateno=215||(stateno=[600,699]))&&palno=12)
triggerall = !EnemyNear(Var(58)),MoveReversed
triggerall = Enemynear(Var(58)),HitdefAttr = SCA,AA || (Enemynear(Var(58)),HitdefAttr = SCA,AA,AT && palno >= 7)
triggerall = P2Dist X >= 0 || ((stateno=215||(stateno=[600,699]))&&palno=12)
triggerall = (P2BodyDist X = [-5,110]) || ((stateno=215||(stateno=[600,699]))&&palno=12)
triggerall = (P2BodyDist Y = [-115,80]) || ((stateno=215||(stateno=[600,699]))&&palno=12)
trigger1 = Enemynear(Var(58)),Animtime <= -4-3*(EnemyNear(Var(58)),StateType!=A)
trigger1 = (Random <=Var(45)*(100-(100*Life/const(data.life)))) || Var(45) >= 10
trigger1 = ctrl||(stateno=[120,139])
trigger2 = palno = 12
trigger2 = (Random <=400+Var(45)*(200-(100*Life/const(data.life)))) || Var(45) >= 10
trigger2 = stateno=215||(stateno=[600,699])
trigger2 = EnemyNear(Var(58)),StateNo != Var(15)
IgnoreHitPause = 1

[State -3, ∑…––µ¿æﬂ∏Òµ≤]
type = HitOverRide
Triggerall = !ishelper
triggerall = var(59)
triggerall = StateType != A
triggerall = StateNo!=[150,155] 
trigger1 = Random <=200+Var(45)*(100-(100*Life/const(data.life))) + 200*(stateno=901||stateno=911) + 200*(stateno=[1500,1599])
trigger1 = ctrl||stateno=19||stateno=21||(stateno=[120,139])||stateno=1505||stateno=1515||stateno=1525||stateno=1535||stateno=1545||stateno=1555||stateno=1565||stateno=1575
trigger2 = Random <=var(45)*150
trigger2 = (stateno=901||stateno=911) && time>=13
trigger3 = Var(45) >= 10
trigger3 = ctrl||stateno=19||stateno=21||(stateno=[120,139])||stateno=1505||stateno=1515||stateno=1525||stateno=1535||stateno=1545||stateno=1555||stateno=1565||stateno=1575
trigger4 = palno = 12
trigger4 = (Random <=400+Var(45)*(200-(100*Life/const(data.life)))) || Var(45) >= 10
trigger4 = (stateno=[200,499])||stateno=52
time = 1
attr = SCA, AA,AP
stateno = 901 + 10*(PlayerID(Var(58)),statetype = C||PlayerID(Var(58)),HitdefAttr = C,AA,AP)
IgnoreHitPause = 1

[State -3, ø’÷–∑…––µ¿æﬂ∏Òµ≤]
type = HitOverRide
Triggerall = !ishelper
triggerall = var(59)
triggerall = StateType = A
triggerall = StateNo!=[150,155] 
trigger1 = Random <=200+Var(45)*(100-(100*Life/const(data.life))) + 200*stateno=921
trigger1 = ctrl||(stateno=[120,139])
trigger2 = Random <=var(45)*150
trigger2 = stateno=921 && time>=13
trigger3 = Var(45) >= 10
trigger3 = ctrl||(stateno=[120,139])
trigger4 = palno = 12
trigger4 = (Random <=400+Var(45)*(200-(100*Life/const(data.life)))) || Var(45) >= 10
trigger4 = stateno=215||(stateno=[600,699])
time = 1
attr = SCA, AA,AP
stateno = 921
IgnoreHitPause = 1

[State -3, Final Attack]
Type = ChangeState
Value = 3000
Triggerall = !ishelper
TriggerAll = Var(59) > 8
TriggerAll = !NumHelper(22000) 
triggerall = EnemyNear(Var(58)),Life >= 400 || Life <= ceil(0.2*LifeMax) || Var(50) > 0 || palno >= 11
Triggerall = EnemyNear(Var(58)),facing != facing
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
triggerall = Power >= ifelse(palno=12,3000,5000)
triggerall = fvar(35) >= ifelse(palno=12,3,5)
TriggerAll = StateType != A
TriggerAll = RoundState = 2
triggerall = P2BodyDist X <= 290
triggerall = P2BodyDist Y >= -85 || palno = 12
TriggerAll = Ctrl||StateNo=19||StateNo=21||Var(10)||(StateNo=[120,139])
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = Random<=Var(59)*60 || Var(59) > 10
TriggerAll = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime)>=ceil((P2Dist X+BackEdgeDist)/(80*const(size.xscale)))) || EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

[State -3, Final Attack]
Type = ChangeState
Value = 3000
Triggerall = !ishelper
TriggerAll = Var(59) > 8
TriggerAll = !NumHelper(22000) 
triggerall = EnemyNear(Var(58)),Life >= 400 || Life <= ceil(0.2*LifeMax) || Var(50) > 0 || palno >= 11
Triggerall = EnemyNear(Var(58)),facing != facing
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
triggerall = Power >= ifelse(palno=12,3000,5000)
triggerall = fvar(35) >= ifelse(palno=12,3,5)
TriggerAll = StateType != A
TriggerAll = RoundState = 2
triggerall = P2BodyDist X <= 290
triggerall = P2BodyDist Y >= -85 || palno = 12
TriggerAll = StateNo=1505||StateNo=1515||StateNo=1525||StateNo=1535||StateNo=1545||StateNo=1555||StateNo=1565||StateNo=1575
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = Random<=Var(59)*60 || Var(59) > 10
TriggerAll = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime)>=ceil((P2Dist X+BackEdgeDist)/(80*const(size.xscale)))) || EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

[State -3, Expose]
Type = ChangeState
Value = 2500
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),facing != facing
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = !EnemyNear(Var(58)),MoveReversed
triggerall = (Life<(0.20+0.20*(palno=12))*LifeMax) || (EnemyNear,Life<(0.20+0.20*(palno=12))*EnemyNear,LifeMax)
TriggerAll = StateType != A
TriggerAll = RoundState = 2
triggerall = Power >= ifelse(palno=12,2500,5000)
triggerall = P2BodyDist X <= 110
triggerall = P2BodyDist Y >= -115
TriggerAll = Ctrl||StateNo=19||StateNo=21||Var(10)||(StateNo=[120,139])
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = Random<=Var(59)*60
TriggerAll = EnemyNear(Var(58)),AnimTime <= -6 || EnemyNear(Var(58)),StateType = A || Var(59)<7
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

[State -3, EX Gun Port Roar]
Type = ChangeState
Value = 2100
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = EnemyNear(Var(58)),facing != facing
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = RoundState = 2
TriggerAll = P2BodyDist X = [-5,75]
TriggerAll = P2BodyDist Y >= -165+ifelse(P2BodyDist X>0,P2BodyDist X,0)
TriggerAll = Ctrl||StateNo=19||StateNo=21||Var(10)||(StateNo=[120,139])||StateNo=1545||StateNo=1555
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = EnemyNear(Var(58)),HitDefAttr = SCA,AA,AT,AP || palno >= 7
TriggerAll = Random<=Var(59)*(60+40*(fvar(31)=0))
TriggerAll = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 16) || StateNo=1545 || StateNo=1555 || Var(59)<7
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

[State -3, EX Blast Rain]
Type = ChangeState
Value = 2200
Triggerall = !ishelper
TriggerAll = Var(59)
triggerall = var(27)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = EnemyNear(Var(58)),facing != facing
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
TriggerAll = EnemyNear(Var(58)),StateNo != Var(52)
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = RoundState = 2
TriggerAll = P2Dist X >= 0
Triggerall = P2BodyDist X <= 70
Triggerall = P2BodyDist Y >= -140
TriggerAll = Ctrl||StateNo=19||StateNo=21||Var(10)||(StateNo=[120,139])||StateNo=1545||StateNo=1555
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = Random<=Var(59)*(60+40*(fvar(32)=0))
TriggerAll = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 4) || (EnemyNear(Var(58)),StateType = A && EnemyNear(Var(58)),Pos Y < -30) || Var(59)<7
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

[State -3, Terminal Emission]
Type = ChangeState
Value = 2000
Triggerall = !ishelper
TriggerAll = Var(59) > 8
triggerall = var(27)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),facing != facing
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = RoundState = 2
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 260
Triggerall = P2BodyDist Y >= -70
TriggerAll = StateNo = 1545 || StateNo = 1555
TriggerAll = EnemyNear(Var(58)),MoveType != H
Trigger1 = Random<=Var(59)*(50+50*(fvar(30)=0)+50*(EnemyNear(Var(58)),MoveType=A||InGuardDist))

[State -3, Gun Port Roar]
Type = ChangeState
Value = 1100
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = EnemyNear(Var(58)),facing != facing
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = StateType != A
TriggerAll = RoundState = 2
TriggerAll = P2BodyDist X = [-5,75]
TriggerAll = P2BodyDist Y >= -165+ifelse(P2BodyDist X>0,P2BodyDist X,0)
TriggerAll = Ctrl||StateNo=19||StateNo=21||Var(10)||(StateNo=[120,139])
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = EnemyNear(Var(58)),HitDefAttr = SCA,AA || palno >= 7
TriggerAll = Random<=Var(59)*60
TriggerAll = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 16) || Var(59)<7
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Triggerall = !Enemy,NumProj || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

[State -3, Revolver Method 2]
Type = ChangeState
Value = 1511
Triggerall = !ishelper
TriggerAll = Var(59)
triggerall = var(27)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),facing != facing
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
;TriggerAll = (EnemyNear(Var(58)),StateNo = [200,1999]) || palno >= 7
Triggerall = EnemyNear(Var(58)),HitDefAttr != SCA,AA,AT,AP || EnemyNear(Var(58)),HitDefAttr = SCA,AT || palno >= 7
TriggerAll = StateType != A
TriggerAll = RoundState = 2
TriggerAll = P2Dist X >= 0
Triggerall = P2BodyDist X <= 50+ifelse((EnemyNear(Var(58)),vel X<0),0,floor(14*(EnemyNear(Var(58)),vel X)))
Triggerall = P2BodyDist Y = [-145-floor(14*(EnemyNear(Var(58)),vel Y)+(14*(14+1)/2)*fvar(37)),-40]
TriggerAll = Ctrl||StateNo=19||StateNo=21||Var(10)||(StateNo=[120,139])||StateNo=1505
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = Random<=Var(59)*60
TriggerAll = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 15) || (EnemyNear(Var(58)),StateType = A && EnemyNear(Var(58)),Pos Y <= -40) || EnemyNear(Var(58)),HitDefAttr = SCA,AT || Var(59)<7
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

[State -3, Revolver Method 1]
Type = ChangeState
Value = 1501
Triggerall = !ishelper
TriggerAll = Var(59)
triggerall = var(27)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 130 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 130 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 130 || palno = 12
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
;TriggerAll = (EnemyNear(Var(58)),StateNo = [200,1999]) || palno >= 7
Triggerall = EnemyNear(Var(58)),StateType != C
Triggerall = !InGuardDist || EnemyNear(Var(58)),facing = facing || EnemyNear(Var(58)),HitDefAttr = SCA,AT || palno >= 7
TriggerAll = StateType != A
TriggerAll = RoundState = 2
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist Y >= -70
TriggerAll = Ctrl||StateNo=19||StateNo=21||Var(10)||(StateNo=[120,139])
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = Random<=Var(59)*60
TriggerAll = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime)>=7+floor(P2BodyDist X/Ceil(144*const(size.xscale))))||(EnemyNear(Var(58)),StateType=A&&EnemyNear(Var(58)),Pos Y<-30)||EnemyNear(Var(58)),HitDefAttr=SCA,AT||Var(59)<7
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

[State -3, Ready, 3, Attack]
Type = ChangeState
Value = 1521
Triggerall = !ishelper
TriggerAll = Var(59)
triggerall = var(27)
triggerall = fVar(36) < 2 || palno >= 7
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 120 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 120 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 120 || palno = 12
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
;TriggerAll = (EnemyNear(Var(58)),StateNo = [200,1999]) || palno >= 7
Triggerall = EnemyNear(Var(58)),StateType != C
Triggerall = !InGuardDist || (EnemyNear(Var(58)),HitDefAttr = SCA,AP && palno >= 7) || palno = 12
TriggerAll = StateType != A
TriggerAll = RoundState = 2
TriggerAll = P2BodyDist Y >= -105
TriggerAll = StateNo=1505||StateNo=1515
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = Random<=Var(59)*60
TriggerAll = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime)>=11+floor(P2BodyDist X/Ceil(144*const(size.xscale))))||(EnemyNear(Var(58)),StateType=A&&EnemyNear(Var(58)),Pos Y<-30)||Var(59)<7
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

[State -3, Ready, 4, Attack]
Type = ChangeState
Value = 1531
Triggerall = !ishelper
TriggerAll = Var(59)
triggerall = var(27)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 65 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 65 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 65 || palno = 12
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
;TriggerAll = (EnemyNear(Var(58)),StateNo = [200,1999]) || palno >= 7
Triggerall = !InGuardDist || (EnemyNear(Var(58)),HitDefAttr = SCA,AP && palno >= 7) || palno = 12
TriggerAll = StateType != A
TriggerAll = RoundState = 2
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist Y >= -75
TriggerAll = StateNo=1515||StateNo=1525
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = Random<=Var(59)*60
TriggerAll = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 17+floor(P2BodyDist X/Ceil(144*const(size.xscale)))) || (EnemyNear(Var(58)),StateType = A && EnemyNear(Var(58)),Pos Y < -30) || Var(59)<7
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

[State -3, Ready, 6, Attack]
Type = ChangeState
Value = 1551
Triggerall = !ishelper
TriggerAll = Var(59)
triggerall = var(27)
TriggerAll = !NumHelper(22000) 
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 67 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 67 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 67 || palno = 12
Triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = EnemyNear(Var(58)),StateNo >= 200
;TriggerAll = (EnemyNear(Var(58)),StateNo = [200,1999]) || palno >= 7
Triggerall = !InGuardDist || (EnemyNear(Var(58)),HitDefAttr = SCA,AP && palno >= 7) || palno = 12
TriggerAll = StateType != A
TriggerAll = RoundState = 2
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist Y >= -40
TriggerAll = StateNo=1535||StateNo=1575
TriggerAll = EnemyNear(Var(58)),MoveType = A
TriggerAll = Random<=Var(59)*60
TriggerAll = (Abs(EnemyNear(Var(58)),HitPauseTime)+Abs(EnemyNear(Var(58)),AnimTime) >= 21+floor(P2BodyDist X/Ceil(144*const(size.xscale)))) || (EnemyNear(Var(58)),StateType = A && EnemyNear(Var(58)),Pos Y < -30) || Var(59)<7
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || (!Time && var(59)>9) || Var(59) > 5
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;ª˘±æ∑¿”˘
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -3, ‘≠µÿ–°Ã¯]
type = ChangeState
value = 32
Triggerall = !ishelper
Triggerall = Var(59)
triggerall = roundstate = 2
triggerall = P2Dist X >= 0
Triggerall = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = Ctrl || StateNo = 19 || StateNo = 21 || (StateNo = [120,149])
Triggerall = EnemyNear(Var(58)),HitDefAttr = SC,AT
Triggerall = P2BodyDist X <= 40
Triggerall = EnemyNear(Var(58)),vel X < 3
Triggerall = EnemyNear(Var(58)),MoveType = A
Triggerall = Random <= Var(59)*60 || Var(59) > 9
Triggerall = EnemyNear(Var(58)),Time >= Var(44) || (!Time&&Var(59) > 9) || Var(59) > 10
Triggerall = !Enemy,NumProj || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]
Trigger3 = PrevStateNo = [120,159]

[State -3, «∞–°Ã¯]
type = ChangeState
value = 31
Triggerall = !ishelper
Triggerall = Var(59)
triggerall = roundstate = 2
triggerall = P2Dist X >= 0
Triggerall = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = Ctrl || StateNo = 19 || StateNo = 21 || (StateNo = [120,149])
Triggerall = EnemyNear(Var(58)),HitDefAttr = SC,AT
Triggerall = P2BodyDist X = [30,130]
Triggerall = EnemyNear(Var(58)),vel X < 3
Triggerall = EnemyNear(Var(58)),MoveType = A
Triggerall = Random <= Var(59)*60 || Var(59) > 9
Triggerall = EnemyNear(Var(58)),Time >= Var(44) || (!Time&&Var(59) > 9) || Var(59) > 10
Triggerall = !Enemy,NumProj || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]
Trigger3 = PrevStateNo = [120,159]

[State -3, ∫Û–°Ã¯]
type = ChangeState
value = 33
Triggerall = !ishelper
Triggerall = Var(59)
triggerall = roundstate = 2
Triggerall = EnemyNear(Var(58)),StateNo >= 200
Triggerall = StateType != A
Triggerall = Ctrl || StateNo = 19 || StateNo = 21 || (StateNo = [120,149])
Triggerall = EnemyNear(Var(58)),HitDefAttr = SC,AT
Triggerall = P2BodyDist X <= 40
Triggerall = EnemyNear(Var(58)),vel X < 3
Triggerall = EnemyNear(Var(58)),MoveType = A
Triggerall = Random <= Var(59)*60 || Var(59) > 9
Triggerall = EnemyNear(Var(58)),Time >= Var(44) || (!Time&&Var(59) > 9) || Var(59) > 10
Triggerall = Random <= Var(59)
TriggerAll = BackEdgeBodyDist > 30
Triggerall = !Enemy,NumProj || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
Trigger2 = PrevStateNo = [5000,5270]
Trigger3 = PrevStateNo = [120,159]

[State -3, ∑¿”˘]
Type = ChangeState
Value = 120
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = RoundState = 2
TriggerAll = StateNo != [120,155]
TriggerAll = Ctrl || stateno = 19 || stateno = 21
TriggerAll = inguarddist || (P2Dist X <= 0 && P2MoveType = A)
Trigger1 = Random <= Var(59)*60 || Var(59)>9
Trigger2 = P2BodyDist X > 45 || EnemyNear(Var(58)),Time > 50
Trigger2 = Random <= Var(59)*150
Trigger3 = (Enemy,NumProj || Enemy,NumHelper > Var(46)) && !Var(8)
Trigger3 = Random <= Var(59)*100

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;—π∆…Ì
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -3, Invisible]
Type = ChangeState
value = 2300
triggerall = !IsHelper
TriggerAll = Var(59)
triggerall = RoundState = 2
TriggerAll = StateType != A
triggerall = Power >= ifelse(palno=12,1500,3000)
triggerall = var(8) <= 0
triggerall = !inguarddist || palno = 12
TriggerAll = EnemyNear(Var(58)),StateType = L
TriggerAll = Random <= (40+60*(fvar(33)=0))*Var(59)
TriggerAll = Ctrl || StateNo=19 || StateNo=21
TriggerAll = P2BodyDist X >= 60-60*(palno=12)+30*(EnemyNear(Var(58)),StateNo=5120&&palno!=12)
TriggerAll = !Enemy,NumProj || palno = 12 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),StateNo = [5100,5120]

[State -3, Charm Bullet]
Type = ChangeState
value = 1200
triggerall = !IsHelper
TriggerAll = Var(59)
triggerall = RoundState = 2
TriggerAll = StateType != A
triggerall = !NumHelper(7020)
triggerall = !inguarddist || palno >= 7
TriggerAll = EnemyNear(Var(58)),StateType = L
TriggerAll = Random <= 40*Var(59)
TriggerAll = Ctrl || StateNo=19 || StateNo=21
TriggerAll = P2BodyDist X >= 120-120*(palno>=7)+60*(EnemyNear(Var(58)),StateNo=5120&&palno<7)
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),StateNo = [5100,5120]

[State -3, ∫ÛÃ¯]
Type = ChangeState
value = 36
triggerall = !IsHelper
TriggerAll = Var(59)
triggerall = RoundState = 2
TriggerAll = StateType != A
triggerall = !inguarddist
TriggerAll = EnemyNear(Var(58)),StateType = L
TriggerAll = Random <= 60*Var(59)
TriggerAll = Ctrl || StateNo=19 || StateNo=21
TriggerAll = P2BodyDist X = [-5,60]
Trigger1 = EnemyNear(Var(58)),StateNo = [5100,5120]
trigger1 = ifelse((facing=1),(helper(11005+id),RootDist X>110),(helper(11000+id),RootDist X>110))

[State -3, «∞¥ÛÃ¯]
Type = ChangeState
value = 37
triggerall = !IsHelper
TriggerAll = Var(59)
triggerall = RoundState = 2
TriggerAll = StateType != A
triggerall = !inguarddist
TriggerAll = EnemyNear(Var(58)),StateType = L
TriggerAll = Random <= 60*Var(59)
TriggerAll = Ctrl || StateNo=19 || StateNo=21
TriggerAll = P2BodyDist X = [-5,90]
Trigger1 = EnemyNear(Var(58)),StateNo = [5100,5120]
trigger1 = ifelse((facing=1),(helper(11005+id),RootDist X<=110),(helper(11000+id),RootDist X<=110))

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;ƒø—∫
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -3, 5A]
type = ChangeState
value = 200
triggerall = !IsHelper
triggerall = Var(59) > 8
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
triggerall = EnemyNear(Var(58)),MoveType = H
triggerall = !EnemyNear(Var(58)),MoveReversed
triggerall = !InGuardDist
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
Triggerall = P2BodyDist X <= 45+floor(3*(EnemyNear(Var(58)),vel X))
Triggerall = P2BodyDist Y >= -65+ifelse((P2BodyDist X-10>0),(P2BodyDist X-10),0)-floor(3*(EnemyNear(Var(58)),vel Y)+(3*(3+1)/2)*fvar(37))
triggerall = Ctrl || StateNo=19 || StateNo=21
Triggerall = !Enemy,NumProj || Var(8) > 0
triggerall = Numhelper(10000) && Helper(10000),Var(0) >= 4
trigger1 = !NumHelper(20000) || (NumHelper(20000) && Helper(20000),StateNo != 20210) || (Helper(20000),StateNo = 20210 && Helper(20000),AnimElemTime(11) > 0)
trigger1 = EnemyNear(Var(58)),StateNo = [5000,5070]
trigger2 = !NumHelper(20000) || Helper(20000),StateNo != 20200
trigger2 = EnemyNear(Var(58)),StateNo = [120,159]

[State -3, 5B]
type = ChangeState
value = 210
triggerall = !IsHelper
triggerall = Var(59) > 8
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
triggerall = EnemyNear(Var(58)),MoveType = H
triggerall = !EnemyNear(Var(58)),MoveReversed
triggerall = !InGuardDist
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 50+floor(5*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -90-floor(5*(EnemyNear(Var(58)),vel Y)+(5*(5+1)/2)*fvar(37))
triggerall = Ctrl || StateNo=19 || StateNo=21
Triggerall = !Enemy,NumProj || Var(8) > 0
triggerall = Numhelper(10000) && Helper(10000),Var(0) >= 6
trigger1 = !NumHelper(20000) || (NumHelper(20000) && Helper(20000),StateNo != 20210) || (Helper(20000),StateNo = 20210 && Helper(20000),AnimElemTime(11) >= 0)
trigger1 = EnemyNear(Var(58)),StateNo = [5000,5070]
trigger2 = !NumHelper(20000) || Helper(20000),StateNo != 20200
trigger2 = EnemyNear(Var(58)),StateNo = [120,159]

[State -3, 5C]
type = ChangeState
value = 220
triggerall = !IsHelper
triggerall = Var(59) > 8
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
triggerall = EnemyNear(Var(58)),MoveType = H
triggerall = !EnemyNear(Var(58)),MoveReversed
triggerall = !InGuardDist
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
Triggerall = P2BodyDist X <= 70+floor(8*(EnemyNear(Var(58)),vel X))
Triggerall = P2BodyDist Y >= -70-floor(8*(EnemyNear(Var(58)),vel Y)+(8*(8+1)/2)*fvar(37))
triggerall = Ctrl || StateNo=19 || StateNo=21
Triggerall = !Enemy,NumProj || Var(8) > 0
triggerall = Numhelper(10000) && Helper(10000),Var(0) >= 9
trigger1 = !NumHelper(20000) || (NumHelper(20000) && Helper(20000),StateNo != 20210) || (Helper(20000),StateNo = 20210 && Helper(20000),AnimElemTime(11) >= 0)
trigger1 = EnemyNear(Var(58)),StateNo = [5000,5070]
trigger2 = !NumHelper(20000) || Helper(20000),StateNo != 20200
trigger2 = EnemyNear(Var(58)),StateNo = [120,159]

[State -3, 2B]
type = ChangeState
value = 410
triggerall = !IsHelper
triggerall = Var(59) > 8
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
triggerall = EnemyNear(Var(58)),MoveType = H
triggerall = !EnemyNear(Var(58)),MoveReversed
triggerall = !InGuardDist
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 46+floor(6*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -30+ifelse((P2BodyDist X-26>0),(P2BodyDist X-26),0)-floor(6*(EnemyNear(Var(58)),vel Y)+(6*(6+1)/2)*fvar(37))
triggerall = Ctrl || StateNo=19 || StateNo=21
Triggerall = !Enemy,NumProj || Var(8) > 0
triggerall = Numhelper(10000) && Helper(10000),Var(0) >= 7
trigger1 = !NumHelper(20000) || (NumHelper(20000) && Helper(20000),StateNo != 20210) || (Helper(20000),StateNo = 20210 && Helper(20000),AnimElemTime(11) >= 0)
trigger1 = EnemyNear(Var(58)),StateNo = [5000,5070]
trigger2 = !NumHelper(20000) || Helper(20000),StateNo != 20200
trigger2 = EnemyNear(Var(58)),StateNo = [120,159]

[State -3, 2A]
type = ChangeState
value = 400
triggerall = !IsHelper
triggerall = Var(59) > 8
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
triggerall = EnemyNear(Var(58)),MoveType = H
triggerall = !EnemyNear(Var(58)),MoveReversed
triggerall = !InGuardDist
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 65+floor(4*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -35-floor(4*(EnemyNear(Var(58)),vel Y)+(4*(4+1)/2)*fvar(37))
triggerall = Ctrl || StateNo=19 || StateNo=21
Triggerall = !Enemy,NumProj || Var(8) > 0
triggerall = Numhelper(10000) && Helper(10000),Var(0) >= 5
trigger1 = !NumHelper(20000) || (NumHelper(20000) && Helper(20000),StateNo != 20210) || (Helper(20000),StateNo = 20210 && Helper(20000),AnimElemTime(11) >= 0)
trigger1 = EnemyNear(Var(58)),StateNo = [5000,5070]
trigger2 = !NumHelper(20000) || Helper(20000),StateNo != 20200
trigger2 = EnemyNear(Var(58)),StateNo = [120,159]

[State -3, Revolver Method 1]
type = ChangeState
value = 1501
triggerall = !IsHelper
triggerall = Var(59) > 8
triggerall = Var(27)
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
triggerall = EnemyNear(Var(58)),StateType != C || NumHelper(20000) || NumHelper(21000) || NumHelper(22000)
triggerall = EnemyNear(Var(58)),MoveType = H
triggerall = !EnemyNear(Var(58)),MoveReversed
triggerall = !InGuardDist || palno >= 7
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist Y > -70
triggerall = Ctrl || StateNo=19 || StateNo=21
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
triggerall = Numhelper(10000) && Helper(10000),Var(0) >= 7+floor(P2BodyDist X/Ceil(144*const(size.xscale)))
trigger1 = Var(16)<2 || EnemyNear(Var(58)),StateType=C || fvar(36)>=2 || ifelse((facing=1),(helper(11000+id),RootDist X<=160),(helper(11005+id),RootDist X<=160))
trigger1 = !NumHelper(20000) || (NumHelper(20000) && Helper(20000),StateNo != 20210) || (Helper(20000),StateNo = 20210 && Helper(20000),AnimElemTime(11) >= 0) || P2BodyDist X > 120 || EnemyNear(Var(58)),StateType=C || fvar(36)>=2
trigger1 = EnemyNear(Var(58)),StateNo = [5000,5070]
trigger2 = EnemyNear(Var(58)),StateType != C
trigger2 = !NumHelper(20000) || Helper(20000),StateNo != 20200
trigger2 = EnemyNear(Var(58)),StateNo = [120,159]

[State -3, EX Blast Rain]
type = ChangeState
value = 2200
triggerall = !IsHelper
triggerall = Var(59) > 8
triggerall = Var(27)
triggerall = Power >= 1000
triggerall = palno = 12
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
triggerall = EnemyNear(Var(58)),StateType = A
triggerall = EnemyNear(Var(58)),MoveType = H
triggerall = !EnemyNear(Var(58)),MoveReversed
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
Triggerall = P2BodyDist X <= 70
Triggerall = P2BodyDist Y >= -140
triggerall = Ctrl || StateNo=19 || StateNo=21 || StateNo=1545 || StateNo=1555
triggerall = Numhelper(10000) && Helper(10000),Var(0) >= 4
trigger1 = EnemyNear(Var(58)),StateNo = [120,159]

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;◊•”≤÷±
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -3, 5A]
type = ChangeState
value = 200
triggerall = !IsHelper
triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = !inguarddist
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
Triggerall = P2BodyDist X <= 45
Triggerall = P2BodyDist Y >= -65+ifelse((P2BodyDist X-10>0),(P2BodyDist X-10),0)
triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),AnimTime <= -4
triggerall = EnemyNear(Var(58)),Movetype = I
triggerall = !EnemyNear(Var(58)),ctrl
Triggerall = !Enemy,NumProj || Var(8) > 0
triggerall = EnemyNear(Var(58)),StateNo > 29
triggerall = EnemyNear(Var(58)),StateNo != [120,159]
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
trigger1 = EnemyNear(Var(58)),Vel X >= 0

[State -3, 2A]
type = ChangeState
value = 400
triggerall = !IsHelper
triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = !inguarddist
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2BodyDist Y >= -35
triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),AnimTime <= -5
triggerall = EnemyNear(Var(58)),Movetype = I
triggerall = !EnemyNear(Var(58)),ctrl
Triggerall = !Enemy,NumProj || Var(8) > 0
triggerall = EnemyNear(Var(58)),StateNo > 29
triggerall = EnemyNear(Var(58)),StateNo != [120,159]
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
trigger1 = EnemyNear(Var(58)),Vel X >= 0

[State -3, 5B]
type = ChangeState
value = 210
triggerall = !IsHelper
triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = !inguarddist
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2BodyDist Y >= -90
triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),AnimTime <= -6
triggerall = EnemyNear(Var(58)),Movetype = I
triggerall = !EnemyNear(Var(58)),ctrl
Triggerall = !Enemy,NumProj || Var(8) > 0
triggerall = EnemyNear(Var(58)),StateNo > 29
triggerall = EnemyNear(Var(58)),StateNo != [120,159]
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
trigger1 = EnemyNear(Var(58)),Vel X >= -3

[State -3, 2B]
type = ChangeState
value = 410
triggerall = !IsHelper
triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = !inguarddist
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 46
TriggerAll = P2BodyDist Y >= -30+ifelse((P2BodyDist X-26>0),(P2BodyDist X-26),0)
triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),AnimTime <= -7
triggerall = EnemyNear(Var(58)),Movetype = I
triggerall = !EnemyNear(Var(58)),ctrl
Triggerall = !Enemy,NumProj || Var(8) > 0
triggerall = EnemyNear(Var(58)),StateNo > 29
triggerall = EnemyNear(Var(58)),StateNo != [120,159]
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
trigger1 = EnemyNear(Var(58)),Vel X >= -2

[State -3, 5C]
type = ChangeState
value = 220
triggerall = !IsHelper
triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = !inguarddist
Triggerall = Random <= Var(59)*100
Triggerall = P2Dist X >= 0
Triggerall = P2BodyDist X <= 70
Triggerall = P2BodyDist Y >= -70
triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),AnimTime <= -9
triggerall = EnemyNear(Var(58)),Movetype = I
triggerall = !EnemyNear(Var(58)),ctrl
Triggerall = !Enemy,NumProj || Var(8) > 0
triggerall = EnemyNear(Var(58)),StateNo > 29
triggerall = EnemyNear(Var(58)),StateNo != [120,159]
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
trigger1 = EnemyNear(Var(58)),Vel X >= 0

[State -3, Revolver Method 1]
type = ChangeState
value = 1501
triggerall = !IsHelper
triggerall = Var(59)
triggerall = Var(27)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 130 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 130 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 130 || palno = 12
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
triggerall = EnemyNear(Var(58)),StateType != C
Triggerall = !inguarddist || palno >= 7
Triggerall = Random <= Var(59)*100
TriggerAll = P2Dist X > 0 
Triggerall = P2BodyDist X >= 210 || (P2BodyDist X >= 110 && NumProjID(20220)) || EnemyNear(Var(58)),StateNo != Var(52)
TriggerAll = P2BodyDist Y >= -70
triggerall = Ctrl || StateNo = 19 || StateNo = 21
Triggerall = EnemyNear(Var(58)),AnimTime <= -7-floor(P2BodyDist X/Ceil(144*const(size.xscale)))
triggerall = EnemyNear(Var(58)),Movetype = I
triggerall = !EnemyNear(Var(58)),ctrl
triggerall = EnemyNear(Var(58)),StateNo > 29
triggerall = EnemyNear(Var(58)),StateNo != [120,159]
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
Trigger1 = !Enemy,NumProj || palno >= 7 || Var(8) > 0

[State -3, Gun Port Roar(EX)]
type = ChangeState
value = 1100 + 1000*(Power>=1000)
triggerall = !IsHelper
triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = Random <= Var(59)*100
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 75
TriggerAll = P2BodyDist Y >= ceil(-165+ifelse(P2BodyDist X>0,P2BodyDist X,0))
triggerall = Ctrl || StateNo = 19 || StateNo = 21 || (StateNo = 1545 && Power >= 1000) || (StateNo = 1555 && Power >=1000)
Triggerall = EnemyNear(Var(58)),AnimTime <= -16
triggerall = EnemyNear(Var(58)),Movetype = I
triggerall = !EnemyNear(Var(58)),ctrl
Triggerall = !Enemy,NumProj || palno >= 7 || Power >= 1000 || Var(8) > 0
triggerall = EnemyNear(Var(58)),StateNo > 29
triggerall = EnemyNear(Var(58)),StateNo != [120,159]
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
trigger1 = EnemyNear(Var(58)),Vel X >= 0

[State -3, EX Blast Rain]
type = ChangeState
value = 2200
triggerall = !IsHelper
triggerall = Var(59)
triggerall = Var(27)
triggerall = Power >= 1000
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
TriggerAll = EnemyNear(Var(58)),StateNo != Var(52)
triggerall = RoundState = 2
triggerall = StateType != A
triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = Random <= Var(59)*100
TriggerAll = P2Dist X >= 0
Triggerall = P2BodyDist X <= 70
Triggerall = P2BodyDist Y >= -140
triggerall = Ctrl || StateNo = 19 || StateNo = 21 || StateNo = 1545 || StateNo = 1555
Triggerall = EnemyNear(Var(58)),AnimTime <= -4
triggerall = EnemyNear(Var(58)),Movetype = I
triggerall = !EnemyNear(Var(58)),ctrl
triggerall = EnemyNear(Var(58)),StateNo > 29
triggerall = EnemyNear(Var(58)),StateNo != [120,159]
triggerall = EnemyNear(Var(58)),StateNo != [5200,5201]
triggerall = EnemyNear(Var(58)),PrevStateNo != [5100,5110]
trigger1 = EnemyNear(Var(58)),Vel X >= -6

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;¡¨∂Œ
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -3, Final Attack]
Type = ChangeState
Value = 3000
triggerall = !IsHelper
TriggerAll = Var(59)>6&&Random<=Var(59)*100
triggerall = Power >= ifelse(palno=12,3000,5000)
triggerall = fvar(35) >= ifelse(palno=12,3,5)
triggerall = EnemyNear(Var(58)),Life >= 400 || Life <= ceil(0.2*LifeMax) || Var(50) > 0 || palno >= 11
triggerall = NumTarget
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = (EnemyNear(Var(58)),StateNo != [120,159]) || palno >= 7
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
Triggerall = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = MoveContact
Trigger1 = StateNo = [200,499]
Trigger2 = StateNo=1505||StateNo=1515||StateNo=1525||StateNo=1535||StateNo=1545||StateNo=1555||StateNo=1565||StateNo=1575
Trigger3 = Ctrl || StateNo = 19 || StateNo = 21 || (StateNo = [120,139])
Trigger3 = EnemyNear(Var(58)),StateNo = [4910,4912]

[State -3, Gun Port Roar(EX)]
Type = ChangeState
Value = 1100 + 1000*(Power>=1000)
triggerall = !IsHelper
TriggerAll = Var(59)&&Random<=Var(59)*(100-50*((palno<11)&&(fvar(35)>=5)))
TriggerAll = !Var(27)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 75+floor(15*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= ceil(-165+ifelse(P2BodyDist X>0,P2BodyDist X,0))-floor(15*(EnemyNear(Var(58)),vel Y)+(15*(15+1)/2)*fvar(37))
TriggerAll = MoveContact
Trigger1 = StateNo = 220 || StateNo = 420
Trigger2 = StateNo = 210 || StateNo = 410
Trigger2 = EnemyNear(Var(58)),StateType != A || P2BodyDist X > 70+floor(8*(EnemyNear(Var(58)),vel X))
Trigger3 = StateNo = 200 || StateNo = 400
Trigger3 = P2BodyDist X > 50+floor(5*(EnemyNear(Var(58)),vel X))

[State -3, Death Bloom]
Type = ChangeState
Value = 2400
triggerall = !IsHelper
TriggerAll = Var(59)>6&&Random<=Var(59)*(100-50*(fvar(32)=0)-50*((palno<11)&&(fvar(35)>=5)))
triggerall = var(27) >= ifelse(palno=12,1,3)
TriggerAll = Var(16) >= 2
triggerall = Power >= ifelse(palno=12,1500,3000)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = MoveHit = 1
Trigger1 = StateNo = 220 || StateNo = 420
Trigger2 = StateNo = 210 || StateNo = 410
Trigger2 = P2BodyDist X > 70+floor(8*(EnemyNear(Var(58)),vel X))
Trigger3 = StateNo = 200 || StateNo = 400
Trigger3 = P2BodyDist X > 50+floor(5*(EnemyNear(Var(58)),vel X))

[State -3, Death Bloom]
Type = ChangeState
Value = 2400
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*(40+60*(fvar(34)=0)+20*(palno>=11)))
triggerall = var(27) >= ifelse(palno=12,1,3)
triggerall = Power >= ifelse(palno=12,1500,3000)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = Var(16) >= 1 || EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = (StateNo = 1545 && !NumHelper(21000)) || StateNo = 1555
Trigger1 = ifelse((facing=1),(helper(11000+id),RootDist X>100),(helper(11005+id),RootDist X>100))
Trigger2 = EnemyNear(Var(58)),StateNo = [5411,5412]

[State -3, Invisible]
Type = ChangeState
Value = 2300
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*(30+70*(fvar(33)=0)+20*(palno>=11)))
triggerall = var(8) <= 0
triggerall = Power >= ifelse(palno=12,1500,3000)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = Var(16) >= 1 || EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = (StateNo = 1545 && !NumHelper(21000)) || StateNo = 1555
Trigger1 = ifelse((facing=1),(helper(11000+id),RootDist X>100),(helper(11005+id),RootDist X>100))
Trigger2 = EnemyNear(Var(58)),StateNo = [5411,5412]

[State -3, EX Blast Rain]
Type = ChangeState
Value = 2200
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*((40+60*(fvar(32)=0)+10*(palno>=11))+60*(EnemyNear(Var(58)),PrevStateNo!=4001)))
TriggerAll = Var(27)
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
Triggerall = P2BodyDist X <= 100+15*(palno>=7)
Triggerall = P2BodyDist Y >= -140-floor(3*(EnemyNear(Var(58)),vel Y)+(3*(3+1)/2)*fvar(37))
Trigger1 = (StateNo = 1545 && !NumHelper(21000)) || StateNo = 1555
Trigger1 = EnemyNear(Var(58)),StateType = A
Trigger2 = (StateNo = 1545 && !NumHelper(21000)) || StateNo = 1555
Trigger2 = ifelse((facing=1),(helper(11000+id),P2Dist X>90),(helper(11005+id),P2Dist X>90))
Trigger3 = Var(27) < 6 || fvar(32) = 0
Trigger3 = StateNo = 220 || StateNo = 420
Trigger3 = MoveHit
Trigger3 = Var(16) >= 2
Trigger3 = EnemyNear(Var(58)),StateType = A

[State -3, EX Gun Port Roar]
Type = ChangeState
Value = 2100
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*((20+80*(fvar(31)=0)+10*(palno>=11))+20*(EnemyNear(Var(58)),Life<=100)))
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !NumHelper(20000) || Helper(20000),StateNo = 20200
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist Y >= -80-floor(35*(EnemyNear(Var(58)),vel Y)+(35*(35+1)/2)*fvar(37)) || (Var(27) < 6 && Var(16) >=2)
Trigger1 = (StateNo = 1545 && !NumHelper(21000)) || StateNo = 1555
Trigger1 = EnemyNear(Var(58)),StateType = A
Trigger2 = (StateNo = 1545 && !NumHelper(21000)) || StateNo = 1555
Trigger2 = P2BodyDist X > 120 || ifelse((facing=1),(helper(11000+id),P2Dist X>90),(helper(11005+id),P2Dist X>90))
Trigger2 = Var(16) = 1
Trigger3 = Var(27) < 6
Trigger3 = StateNo = 220 || StateNo = 420
Trigger3 = MoveHit
Trigger3 = Var(16) >= 2
Trigger3 = EnemyNear(Var(58)),StateType = A

[State -3, Terminal Emission]
Type = ChangeState
Value = 2000
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*((20+80*(fvar(30)=0)+10*(palno>=11))+20*(EnemyNear(Var(58)),Life<=100)))
TriggerAll = Var(27)
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
;TriggerAll = P2BodyDist X <= 260 || (Var(27) < 6 && Var(16) >=2)
Triggerall = P2BodyDist Y >= -100 || (Var(27) < 6 && Var(16) >=2)
Trigger1 = (StateNo = 1545 && !NumHelper(21000)) || StateNo = 1555
Trigger1 = EnemyNear(Var(58)),StateType = A
Trigger2 = (StateNo = 1545 && !NumHelper(21000)) || StateNo = 1555
Trigger2 = P2BodyDist X > 120 || ifelse((facing=1),(helper(11000+id),P2Dist X>90),(helper(11005+id),P2Dist X>90))
Trigger2 = Var(16) = 1 || (NumHelper(20000) && Helper(20000),StateNo != 20210)
Trigger3 = Var(27) < 6
Trigger3 = StateNo = 220 || StateNo = 420
Trigger3 = MoveHit
Trigger3 = Var(16) >= 2
Trigger3 = EnemyNear(Var(58)),StateType = A

[State -3, Blast Rain]
Type = ChangeState
Value = 1640
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = Var(27)
Triggerall = EnemyNear(Var(58)),Stateno != Var(57) || palno = 12 || P2BodyDist X > 60
Triggerall = EnemyNear(Var(58)),Stateno != Var(56) || palno = 12 || P2BodyDist X > 60
Triggerall = EnemyNear(Var(58)),Stateno != Var(54) || palno = 12 || P2BodyDist X > 60
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = !NumTarget || (EnemyNear(Var(58)),StateNo = [120,159])
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno = 12 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
;TriggerAll = P2BodyDist X <= 30+floor(9*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= ceil(-90+ifelse(P2BodyDist X>30,(P2BodyDist X-18),0))-floor(9*(EnemyNear(Var(58)),vel Y)+(9*(9+1)/2)*fvar(37))
Trigger1 = StateNo = 1565

[State -3, Ready, 5]
Type = ChangeState
Value = 1520
triggerall = !IsHelper
TriggerAll = (Var(59)>8&&Random<=Var(59)*40)
TriggerAll = Var(27)
TriggerAll = fvar(36)>=2
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),StateNo = [120,159]
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno = 12 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X >= 110 || palno = 12
Trigger1 = StateNo = 1505
Trigger2 = StateNo = 1515

[State -3, Ready, 5]
Type = ChangeState
Value = 1540
triggerall = !IsHelper
TriggerAll = (Var(59)>8&&Random<=Var(59)*(40+60*(PrevStateNo=1520)))
TriggerAll = Var(27)
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno = 12 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X >= 110 || palno = 12
Trigger1 = StateNo = 1525
Trigger1 = EnemyNear(Var(58)),MoveType = H
Trigger1 = EnemyNear(Var(58)),StateNo = [120,159]
Trigger2 = StateNo = 1535
Trigger2 = Random <= Var(59)*30
Trigger2 = EnemyNear(Var(58)),MoveType != H || (EnemyNear(Var(58)),StateNo = [120,159])
Trigger2 = !InGuardDist || palno = 12

[State -3, Ready, 5]
Type = ChangeState
Value = 1540 + 10*(P2BodyDist X<110)
triggerall = !IsHelper
TriggerAll = (Var(59)>8&&Random<=Var(59)*40)
TriggerAll = Var(27)
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno = 12 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
Trigger1 = StateNo = 1535
Trigger1 = EnemyNear(Var(58)),MoveType != H || (EnemyNear(Var(58)),StateNo = [120,159])
Trigger1 = !InGuardDist || palno = 12

[State -3, Ready, 8]
Type = ChangeState
Value = 1600
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType != H || P2BodyDist X < 160
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),StateNo = [120,159]
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno = 12 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X > 115+floor(3*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -95-floor(3*(EnemyNear(Var(58)),vel Y)+(3*(3+1)/2)*fvar(37))
Trigger1 = StateNo = 1565

[State -3, Ready, 8]
Type = ChangeState
Value = 1620
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
Triggerall = EnemyNear(Var(58)),Stateno != Var(57)
Triggerall = EnemyNear(Var(58)),Stateno != Var(56)
Triggerall = EnemyNear(Var(58)),Stateno != Var(54)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType != A
TriggerAll = EnemyNear(Var(58)),StateType = S
TriggerAll = EnemyNear(Var(58)),MoveType != H || (EnemyNear(Var(58)),StateNo = [120,159])
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno = 12 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 105+floor(12*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= 0
Trigger1 = StateNo = 1565

[State -3, Ready, 8]
Type = ChangeState
Value = 1610
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
;TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno = 12 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2BodyDist X = [-5,45]
TriggerAll = StateNo = 1575
Trigger1 = EnemyNear(Var(58)),StateType != A
trigger2 = EnemyNear(Var(58)),StateType = A
trigger2 = P2BodyDist Y >= -140-floor(2*(EnemyNear(Var(58)),vel Y)+(2*(2+1)/2)*fvar(37))

[State -3, Ready, 8]
Type = ChangeState
Value = 1570
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
Triggerall = EnemyNear(Var(58)),Stateno != Var(57)
Triggerall = EnemyNear(Var(58)),Stateno != Var(56)
Triggerall = EnemyNear(Var(58)),Stateno != Var(54)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno = 12 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 115+floor(17*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -100-floor(17*(EnemyNear(Var(58)),vel Y)+(17*(17+1)/2)*fvar(37))
TriggerAll = StateNo = 1565
Trigger1 = EnemyNear(Var(58)),MoveType != A
Trigger1 = EnemyNear(Var(58)),StateType = C
Trigger2 = EnemyNear(Var(58)),MoveType = H
Trigger2 = EnemyNear(Var(58)),StateNo != [120,159]

[State -3, Ready, 7]
Type = ChangeState
Value = 1560
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = fVar(36) >= 2 || EnemyNear(Var(58)),StateType = C
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = (!NumHelper(20000) && !NumHelper(21000)) || (!NumHelper(21000) && Helper(20000),time > 60) || (!NumHelper(20000) && Helper(21000),time > 60) || (EnemyNear(Var(58)),StateNo = [120,159])
TriggerAll = !Enemy,NumProj || palno = 12 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 110+floor(15*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -100-floor(15*(EnemyNear(Var(58)),vel Y)+(15*(15+1)/2)*fvar(37))
TriggerAll = StateNo = 1505
trigger1 = ifelse((facing=1),(helper(11000+id),P2Dist X>90),(helper(11005+id),P2Dist X>90))
Trigger2 = Random <= Var(59)*50
Trigger2 = Var(16) >= 1 || NumHelper(22000) || (EnemyNear(Var(58)),StateNo = [120,159])

[State -3, Throw]
Type = ChangeState
Value = 1630
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
;TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = (!NumHelper(20000) && !NumHelper(21000)) || (!NumHelper(21000) && Helper(20000),time > 60) || (!NumHelper(20000) && Helper(21000),time > 60)
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 120+floor(18*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= 0
Trigger1 = Var(16) >= 2
Trigger1 = StateNo = 1525
Trigger2 = Var(16) >= 1 || NumHelper(22000) || (EnemyNear(Var(58)),StateNo = [120,159])
Trigger2 = StateNo = 1505
Trigger2 = EnemyNear(Var(58)),StateType = C || fVar(36) >= 2

[State -3, Gun Port Roar]
Type = ChangeState
Value = 1100
triggerall = !IsHelper
TriggerAll = (Var(59)<7&&Random<=Var(59)*100)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 75+floor(15*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= ceil(-165+ifelse(P2BodyDist X>0,P2BodyDist X,0))-floor(15*(EnemyNear(Var(58)),vel Y)+(15*(15+1)/2)*fvar(37))
TriggerAll = MoveContact
Trigger1 = StateNo = 220 || StateNo = 420
Trigger2 = StateNo = 210 || StateNo = 410
Trigger2 = P2BodyDist X > 70+floor(8*(EnemyNear(Var(58)),vel X))
Trigger3 = StateNo = 200 || StateNo = 400
Trigger3 = P2BodyDist X > 50+floor(5*(EnemyNear(Var(58)),vel X))

[State -3, …œ◊”µØ]
type = ChangeState
value = 1000
triggerall = !IsHelper
TriggerAll = (Var(59)&&Random<=Var(59)*100)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = !InGuardDist || palno = 12 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
triggerall = (EnemyNear(Var(58)),MoveType=H&&EnemyNear(Var(58)),Vel X<=0)||P2BodyDist X>60||(EnemyNear(Var(58)),MoveType=H&&!Var(27))
Trigger1 = StateNo = 1505 && (EnemyNear(Var(58)),StateType = C || !NumTarget || (EnemyNear(Var(58)),MoveType=H&&!Var(27)) || (fVar(36)>=2&&EnemyNear(Var(58)),StateType!=A&&(EnemyNear(Var(58)),StateNo!=[4500,4503])))
Trigger2 = StateNo = 1515 && (EnemyNear(Var(58)),StateType = C || (EnemyNear(Var(58)),MoveType=H&&!Var(27)))
Trigger3 = StateNo = 1525 && ((EnemyNear(Var(58)),StateNo = [120,159]) || !NumTarget || P2Dist X < 0 || (EnemyNear(Var(58)),MoveType=H&&!Var(27)))
Trigger4 = StateNo = 1535 && (!NumTarget || P2Dist X < 0 || (EnemyNear(Var(58)),MoveType=H&&!Var(27)))
Trigger5 = StateNo = 1545 && (Var(45)*(100-(100*Life/const(data.life)))+200*(stateno=[1500,1599])<1000);((EnemyNear(Var(58)),StateNo = [120,159]) || !NumTarget || P2Dist X < 0)
Trigger6 = StateNo = 1555 && ((Var(45)*(100-(100*Life/const(data.life)))+200*(stateno=[1500,1599])<1000)||(EnemyNear(Var(58)),MoveType=H&&!Var(27)))
Trigger7 = StateNo = 1565 && (EnemyNear(Var(58)),MoveType = H && (P2BodyDist X >= 160 || (EnemyNear(Var(58)),StateNo = [5410,5412]))) 
Trigger7 = StateNo = 1575 && (EnemyNear(Var(58)),MoveType = H && (P2BodyDist X >= 160 || (Numhelper(10000) && Helper(10000),Var(0) > 28))) 

[State -3, …œ◊”µØ]
type = ChangeState
value = 1000
triggerall = !IsHelper
TriggerAll = (Var(59)&&Random<=Var(59)*100)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = EnemyNear(Var(58)),StateNo = [5000,5099]
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),StateType != A
TriggerAll = !InGuardDist || palno = 12 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = StateNo = 1525
Trigger1 = (NumHelper(20000) && Helper(20000),StateNo = 20210) || (NumHelper(21000) && (Helper(21000),StateNo = [21200,21201]) && Var(16))
Trigger1 = P2Dist X >= 0
Trigger1 = P2BodyDist X <= 120
Trigger1 = ifelse((facing=1),(helper(11000+id),P2Dist X<=90),(helper(11005+id),P2Dist X<=90))
Trigger2 = StateNo = 1545
Trigger2 = NumHelper(21000)
Trigger2 = Var(16)

[State -3, Ã¯]
type = ChangeState
value = 31 + (P2BodyDist X<=25) + 3*(P2BodyDist X>120) + 3*(P2BodyDist X>=210)
triggerall = !IsHelper
TriggerAll = (Var(59)&&Random<=Var(59)*100)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist Y >= 0
TriggerAll = Ctrl || StateNo=19 || StateNo=21
Trigger1 = !NumHelper(22000)
Trigger1 = EnemyNear(Var(58)),StateNo = 930
Trigger2 = EnemyNear(Var(58)),StateNo = 4911
Trigger2 = EnemyNear(Var(58)),time < 150
Trigger3 = NumHelper(20000) && Helper(20000),StateNo = 20210 && Helper(20000),AnimElemTime(16) < 0
Trigger3 = ifelse((facing=1),(helper(11000+id),P2Dist X<=90),(helper(11005+id),P2Dist X<=90))

[State -3, Ready, 8]
Type = ChangeState
Value = 1570
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = Var(16) >= 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) && !NumHelper(21000)
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 130+floor(17*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= 100-floor(17*(EnemyNear(Var(58)),vel Y)+(17*(17+1)/2)*fvar(37))
Trigger1 = StateNo = 1535

[State -3, Ready, 5, Attack]
Type = ChangeState
Value = 1541
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = Var(16) >= 2
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) && !NumHelper(21000)
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 150
Trigger1 = StateNo = 1575 || (StateNo = 1535 && Var(16) >= 2)

[State -3, Ready, 6, Attack]
Type = ChangeState
Value = 1551
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist Y >= -40-floor(20*(EnemyNear(Var(58)),vel Y)+(20*(20+1)/2)*fvar(37))
Trigger1 = StateNo = 1535

[State -3, Ready, 5, Attack]
Type = ChangeState
Value = 1541
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*(50+50*ifelse((facing=1),(helper(11000+id),P2Dist X<=30),(helper(11005+id),P2Dist X<=30))))
TriggerAll = Var(27)
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) && !NumHelper(21000)
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist Y >= 0
TriggerAll = StateNo = 1525
triggerall = Numhelper(10000) && Helper(10000),Var(0) >= 19
Trigger1 = P2BodyDist X <= 70
Trigger1 = ifelse((facing=1),(helper(11000+id),P2Dist X>30),(helper(11005+id),P2Dist X>30))
Trigger2 = P2BodyDist X <= 120
Trigger2 = ifelse((facing=1),(helper(11000+id),P2Dist X<=30),(helper(11005+id),P2Dist X<=30))

[State -3, Ready, 4, Attack]
Type = ChangeState
Value = 1531
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist Y >= -75-floor(16*(EnemyNear(Var(58)),vel Y)+(16*(16+1)/2)*fvar(37))
Trigger1 = StateNo = 1525
;Trigger1 = ifelse((facing=1),(helper(11000+id),P2Dist X>90),(helper(11005+id),P2Dist X>90)) || P2BodyDist X > 120 || EnemyNear(Var(58)),StateType = A || !NumHelper(21000) || Helper(21000)
Trigger2 = StateNo = 1515 && EnemyNear(Var(58)),StateType = C

[State -3, Revolver Method 2]
Type = ChangeState
Value = 1511
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = Var(16) >= 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = ifelse((facing=1),(helper(11000+id),P2Dist X<=90),(helper(11005+id),P2Dist X<=90))
TriggerAll = P2BodyDist X <= 120
;Triggerall = P2BodyDist X <= 50+ifelse((EnemyNear(Var(58)),vel X<0),0,floor(14*(EnemyNear(Var(58)),vel X)))
;Triggerall = P2BodyDist Y = [-145-floor(14*(EnemyNear(Var(58)),vel Y)+(14*(14+1)/2)*fvar(37)),-40]
Trigger1 = StateNo = 1505

[State -3, Ready, 3, Attack]
Type = ChangeState
Value = 1521
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = fVar(36) < 2 || EnemyNear(Var(58)),StateType = A
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateType != C
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2BodyDist Y >= -105-floor(10*(EnemyNear(Var(58)),vel Y)+(10*(10+1)/2)*fvar(37))
Trigger1 = StateNo = 1505 
Trigger1 = (!NumHelper(20000) && !NumHelper(21000)) || (Helper(20000),StateNo != 20210 && Helper(21000),StateNo != 21200) || (Helper(20000),StateNo = 20210 && Helper(20000),Time > 30) || (Helper(21000),StateNo = 21200 && Helper(21000),Time > 35)
Trigger2 = StateNo = 1515

[State -3, Revolver Method 1]
Type = ChangeState
Value = 1501
triggerall = !IsHelper
TriggerAll = (Var(59)>6&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist Y >= -70
TriggerAll = MoveContact
Trigger1 = StateNo = 220 || StateNo = 420
Trigger2 = EnemyNear(Var(58)),StateType != C
Trigger2 = StateNo = 210 || StateNo = 410
Trigger2 = P2BodyDist X > 70+floor(8*(EnemyNear(Var(58)),vel X))
Trigger3 = EnemyNear(Var(58)),StateType != C || (NumHelper(20000) && Helper(20000),StateNo = 20200 && Var(16)) || (NumHelper(21000) && Helper(21000),StateNo = 21210)
Trigger3 = StateNo = 200 || StateNo = 400
Trigger3 = P2BodyDist X > 50+floor(5*(EnemyNear(Var(58)),vel X))

[State -3, 5C]
Type = ChangeState
Value = 220
triggerall = !IsHelper
TriggerAll = (Var(59)&&Random<=Var(59)*100)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
Triggerall = P2BodyDist X <= 70+floor(8*(EnemyNear(Var(58)),vel X))
Triggerall = P2BodyDist Y >= -70-floor(8*(EnemyNear(Var(58)),vel Y)+(8*(8+1)/2)*fvar(37))
Trigger1 = StateNo = 210 || StateNo = 410
Trigger1 = MoveContact

[State -3, 5B]
Type = ChangeState
Value = 210
triggerall = !IsHelper
TriggerAll = (Var(59)&&Random<=Var(59)*100)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 50+floor(5*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -90-floor(5*(EnemyNear(Var(58)),vel Y)+(5*(5+1)/2)*fvar(37))
Trigger1 = StateNo = 200 || StateNo = 400
Trigger1 = MoveContact

[State -3, 2B]
Type = ChangeState
Value = 410
triggerall = !IsHelper
TriggerAll = (Var(59)&&Random<=Var(59)*100)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 46+floor(6*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -30+ifelse((P2BodyDist X-26>0),(P2BodyDist X-26),0)-floor(6*(EnemyNear(Var(58)),vel Y)+(6*(6+1)/2)*fvar(37))
Trigger1 = StateNo = 200 || StateNo = 400
Trigger1 = MoveContact

[State -3, JB]
Type = ChangeState
Value = 610
triggerall = !IsHelper
TriggerAll = (Var(59)>4&&Random<=Var(59)*100)
TriggerAll = StateType = A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = !InGuardDist || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
triggerall = P2BodyDist X <= 23+floor(6*(EnemyNear(Var(58)),vel X)+floor(6*vel X))
;triggerall = P2BodyDist Y >= -140-floor(6*(EnemyNear(Var(58)),vel Y)+(6*(6+1)/2)*fvar(37)-floor(6*vel Y)-(6*(6+1)/2)*0.5)
;triggerall = P2BodyDist Y <= -10-floor(6*(EnemyNear(Var(58)),vel Y)+(6*(6+1)/2)*fvar(37)-floor(6*vel Y)-(6*(6+1)/2)*0.5)
Trigger1 = StateNo = 600
Trigger1 = MoveContact

[State -3, JC]
Type = ChangeState
Value = 620
triggerall = !IsHelper
TriggerAll = (Var(59)>4&&Random<=Var(59)*100)
TriggerAll = StateType = A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || Var(8) > 0
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = P2Dist X >= 0
triggerall = P2BodyDist X <= 25+floor(19*(EnemyNear(Var(58)),vel X)+floor(19*vel X))
;triggerall = P2BodyDist Y >= -85-floor(19*(EnemyNear(Var(58)),vel Y)+(19*(19+1)/2)*fvar(37)-floor(19*vel Y)-(19*(19+1)/2)*0.5)
;triggerall = P2BodyDist Y <= -10-floor(19*(EnemyNear(Var(58)),vel Y)+(19*(19+1)/2)*fvar(37)-floor(19*vel Y)-(19*(19+1)/2)*0.5)
Trigger1 = StateNo = 600 || StateNo = 610
Trigger1 = MoveContact

;=============================================¬‰œ¬◊∑ª˜===================================================

[State -3, Gun Port Roar(EX)]
Type = ChangeState
Value = 1100 + 1000*(Power>=1000)
triggerall = !IsHelper
TriggerAll = (Var(59)>8&&Random<=Var(59)*100)
TriggerAll = Var(27) <= 6
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = EnemyNear(Var(58)),StateNo = [5411,5412]
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 75+floor(15*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y = [ceil(-165+ifelse(P2BodyDist X>0,P2BodyDist X,0))-floor(15*(EnemyNear(Var(58)),vel Y)+(15*(15+1)/2)*fvar(37)),-1]
Trigger1 = Ctrl || StateNo = 19 || StateNo = 21 || ((StateNo = 1545 || StateNo = 1555) && Power >= 1000)

[State -3, Charm Bullet]
Type = ChangeState
Value = 1200
triggerall = !IsHelper
TriggerAll = (Var(59)>8&&Random<=Var(59)*100)
TriggerAll = Var(27) <= 4
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = EnemyNear(Var(58)),StateNo = [5411,5412]
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X > 75+floor(15*(EnemyNear(Var(58)),vel X))
Trigger1 = Ctrl || StateNo = 19 || StateNo = 21

[State -3, 2A]
Type = ChangeState
Value = 400
triggerall = !IsHelper
TriggerAll = (Var(59)>7&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = EnemyNear(Var(58)),StateNo != [4000,4001]
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = (EnemyNear(Var(58)),StateNo != [4910,4912]) || EnemyNear(Var(58)),time >= 150
TriggerAll = EnemyNear(Var(58)),StateNo != [5100,5120]
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 65+floor(4*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y = [-35-floor(4*(EnemyNear(Var(58)),vel Y)+(4*(4+1)/2)*fvar(37)),-1]
Trigger1 = Ctrl || StateNo = 19 || StateNo = 21

[State -3, 5B]
Type = ChangeState
Value = 210
triggerall = !IsHelper
TriggerAll = (Var(59)>7&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = EnemyNear(Var(58)),StateNo != [4000,4001]
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = (EnemyNear(Var(58)),StateNo != [4910,4912]) || EnemyNear(Var(58)),time >= 150
TriggerAll = EnemyNear(Var(58)),StateNo != [5100,5120]
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),GetHitVar(fall)
TriggerAll = !InGuardDist || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 50+floor(5*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y = [-90-floor(5*(EnemyNear(Var(58)),vel Y)+(5*(5+1)/2)*fvar(37)),-1]
Trigger1 = Ctrl || StateNo = 19 || StateNo = 21

[State -3, 5C]
Type = ChangeState
Value = 220
triggerall = !IsHelper
TriggerAll = (Var(59)>7&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = (EnemyNear(Var(58)),StateNo != [4910,4912]) || EnemyNear(Var(58)),time >= 150
TriggerAll = EnemyNear(Var(58)),StateNo != [5100,5120]
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),GetHitVar(fall)
TriggerAll = !InGuardDist || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || Var(8) > 0
TriggerAll = P2Dist X >= 0
Triggerall = P2BodyDist X <= 70+floor(8*(EnemyNear(Var(58)),vel X))
Triggerall = P2BodyDist Y = [-70+30-floor(8*(EnemyNear(Var(58)),vel Y)+(8*(8+1)/2)*fvar(37)),-1]
Trigger1 = Ctrl || StateNo = 19 || StateNo = 21

[State -3, Revolver Method 2]
Type = ChangeState
Value = 1511
triggerall = !IsHelper
TriggerAll = (Var(59)>7&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = EnemyNear(Var(58)),StateNo != [4000,4001]
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = (EnemyNear(Var(58)),StateNo != [4910,4912]) || EnemyNear(Var(58)),time >= 150
TriggerAll = EnemyNear(Var(58)),StateNo != [5100,5120]
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = P2Dist X >= 0
Triggerall = P2BodyDist X <= 50+ifelse((EnemyNear(Var(58)),vel X<0),0,floor(14*(EnemyNear(Var(58)),vel X)))
Triggerall = P2BodyDist Y = [-145-floor(14*(EnemyNear(Var(58)),vel Y)+(14*(14+1)/2)*fvar(37)),-40]
Trigger1 = Ctrl || StateNo = 19 || StateNo = 21 || StateNo = 1505

[State -3, Revolver Method 1]
Type = ChangeState
Value = 1501
triggerall = !IsHelper
TriggerAll = (Var(59)>7&&Random<=Var(59)*100)
TriggerAll = Var(27)
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),Alive
TriggerAll = EnemyNear(Var(58)),MoveType = H
TriggerAll = EnemyNear(Var(58)),StateNo != [120,159]
TriggerAll = EnemyNear(Var(58)),StateNo != [4000,4001]
TriggerAll = EnemyNear(Var(58)),StateNo != [4500,4503]
TriggerAll = (EnemyNear(Var(58)),StateNo != [4910,4912]) || EnemyNear(Var(58)),time >= 150
TriggerAll = EnemyNear(Var(58)),StateNo != [5100,5120]
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = !InGuardDist || palno >= 7 || Var(8) > 0
TriggerAll = !NumHelper(22000) || !Helper(22000),NumTarget
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist Y = [-70,-20+19*(EnemyNear(Var(58)),Vel Y <= 0)]
TriggerAll = Ctrl || StateNo = 19 || StateNo = 21
Trigger1 = P2BodyDist X > 70+floor(8*(EnemyNear(Var(58)),vel X))

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;ª˘±æ“∆∂Ø
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -1, ∫ÛÕÀ]
type = ChangeState
value = 21
Triggerall = !ishelper
triggerall = Var(59)
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = BackEdgeBodyDist > 0
triggerall = !inguarddist
triggerall = stateno != [10,12]
triggerall = ctrl || (stateno = 19 && time > 10)
trigger1 = EnemyNear(Var(58)),movetype != H
trigger1 = P2BodyDist X = [390,420]
trigger1 = random <= Var(59)
trigger2 = EnemyNear(Var(58)),movetype != H
trigger2 = P2BodyDist X = [270,390]
trigger2 = random <= 3*Var(59)
trigger3 = EnemyNear(Var(58)),movetype != H
trigger3 = P2BodyDist X = [0,270]
trigger3 = random <= 5*Var(59)
;trigger4 = EnemyNear(Var(58)),statetype = L
trigger4 = P2BodyDist X < 45
trigger4 = random <= 15*Var(59)
trigger5 = EnemyNear(Var(58)),movetype = H
trigger5 = EnemyNear(Var(58)),statetype = A
trigger5 = P2BodyDist X <= 5
trigger5 = EnemyNear(Var(58)),BackEdgeBodyDist <= 0 || EnemyNear(Var(58)),FrontEdgeBodyDist <= 0
trigger5 = random <= 100*Var(59)
trigger6 = P2BodyDist X < 270
trigger6 = EnemyNear(Var(58)),StateType = L
trigger6 = random <= 100*Var(59)

[State -1, «∞Ω¯]
type = ChangeState
value = 19
Triggerall = !ishelper
triggerall = Var(59)
triggerall = roundstate = 2
triggerall = statetype != A
triggerall = frontedgebodydist > 0
triggerall = !inguarddist
triggerall = ctrl || (stateno = 21 && time > 10)
triggerall = EnemyNear(Var(58)),StateType != L
triggerall = stateno != [10,12]
trigger1 = P2BodyDist X >= 390
trigger1 = random <= 50*Var(59)
trigger2 = P2BodyDist X = [270,390]
trigger2 = random <= 25*Var(59)
trigger3 = P2BodyDist X = [160,270]
trigger3 = random <= 15*Var(59)
trigger3 = EnemyNear(Var(58)),stateno != [5000,5210]
trigger4 = EnemyNear(Var(58)),MoveType = H
trigger4 = EnemyNear(Var(58)),StateNo = [4000,4999]
trigger4 = P2BodyDist X > 45
trigger4 = random <= 100*Var(59)

[State -1, «∞Ã¯]
Type = ChangeState
value = 34
Triggerall = !ishelper
triggerall = Var(59)
triggerall = roundstate = 2
triggerall = StateType != A
triggerall = ctrl || stateno = 19 || stateno = 21
triggerall = !inguarddist
triggerall = EnemyNear(Var(58)),movetype != H
triggerall = EnemyNear(Var(58)),movetype != A
triggerall = EnemyNear(Var(58)),StateType != A
triggerall = EnemyNear(Var(58)),StateNo!=[5000,5120]
triggerall = !EnemyNear(Var(58)),numproj || Var(8) > 0
trigger1 = P2BodyDist X = [90,160]
trigger1 = random <= 5+30*(NumHelper(22000)&&(Helper(22000),StateNo=20300||Helper(22000),StateNo=21300)&&Helper(22000),time<=72)*Var(59)

[State -1, «∞–°Ã¯]
Type = ChangeState
value = 31
Triggerall = !ishelper
triggerall = Var(59)
triggerall = roundstate = 2
triggerall = StateType != A
triggerall = ctrl || stateno = 19 || stateno = 21
triggerall = EnemyNear(Var(58)),movetype != H
triggerall = P2BodyDist X = [30,120]
triggerall = !EnemyNear(Var(58)),numproj || Var(8) > 0
triggerall = EnemyNear(Var(58)),StateNo!=[5000,5120]
trigger1 = EnemyNear(Var(58)),movetype = A
trigger1 = EnemyNear(Var(58)),statetype = C
trigger1 = EnemyNear(Var(58)),HitDefAttr = SCA, NA
trigger1 = EnemyNear(Var(58)),StateNo != [400,410]
trigger1 = random <= (1+30*(NumHelper(22000)&&(Helper(22000),StateNo=20300||Helper(22000),StateNo=21300)&&Helper(22000),time<=72))*var(59)
trigger2 = !inguarddist
trigger2 = EnemyNear(Var(58)),movetype != A
trigger2 = EnemyNear(Var(58)),statetype = C
trigger2 = random <= (2+30*(NumHelper(22000)&&(Helper(22000),StateNo=20300||Helper(22000),StateNo=21300)&&Helper(22000),time<=72))*var(59)

[State -1, «∞¥ÛÃ¯]
Type = ChangeState
value = 37
Triggerall = !ishelper
triggerall = Var(59)
triggerall = roundstate = 2
triggerall = StateType != A
triggerall = ctrl || stateno = 19 || stateno = 21
triggerall = EnemyNear(Var(58)),StateNo!=[5000,5120]
trigger1 = EnemyNear(Var(58)),movetype != H
trigger1 = P2BodyDist X >= 210
trigger1 = Enemy,NumProj || EnemyNear(Var(58)),HitDefAttr = SC,NP,SP,HP
trigger1 = EnemyNear(Var(58)),StateType != A
trigger1 = !EnemyNear(Var(58)),Ctrl
trigger1 = EnemyNear(Var(58)),time >= 30
trigger1 = random <= 5+30*(NumHelper(22000)&&(Helper(22000),StateNo=20300||Helper(22000),StateNo=21300)&&Helper(22000),time<=72)*Var(59)

[State -1, ∫ÛÃ¯]
Type = ChangeState
value = 36
Triggerall = !ishelper
triggerall = Var(59)
triggerall = roundstate = 2
triggerall = StateType != A
triggerall = ctrl || stateno = 19 || stateno = 21
triggerall = !inguarddist
triggerall = BackEdgeBodyDist > 30
triggerall = EnemyNear(Var(58)),movetype != H
triggerall = (EnemyNear(Var(58)),MoveType != A && EnemyNear(Var(58)),StateType != A)
triggerall = EnemyNear(Var(58)),StateNo!=[5000,5120]
trigger1 = P2BodyDist X = [60,120]
trigger1 = random <= floor(Var(59)/2)

[State -1, ∫Û¥ÛÃ¯]
Type = ChangeState
value = 39
Triggerall = !ishelper
triggerall = Var(59)
triggerall = roundstate = 2
triggerall = StateType != A
triggerall = ctrl || stateno = 19 || stateno = 21
triggerall = !inguarddist
triggerall = BackEdgeBodyDist > 60
triggerall = EnemyNear(Var(58)),movetype != H
triggerall = EnemyNear(Var(58)),StateNo!=[5000,5120]
trigger1 = P2BodyDist X = [60,90]
trigger1 = random <= floor(Var(59)/2)

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;ª˘±æ¡¢ªÿ
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

;==============================================∂‘ø’π•ª˜==================================================

[State -3, Ready, 3, Attack]
Type = ChangeState
value = 1521
Triggerall = !ishelper
Triggerall = Var(59)
Triggerall = Var(27)
Triggerall = !NumHelper(22000)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 120 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 120 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 120 || palno = 12
Triggerall = RoundState = 2
Triggerall = StateType != A
Triggerall = !InGuardDist || (EnemyNear(Var(58)),HitDefAttr = SCA,AP && palno >= 7) || palno = 12
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = EnemyNear(Var(58)),MoveType != H
Triggerall = P2BodyDist Y >= -105-floor(10*(EnemyNear(Var(58)),vel Y)+(10*(10+1)/2)*fvar(37))
Triggerall = StateNo = 1515 && PrevStateNo = 1511
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno = 12 || Var(8) > 0
Trigger1 = Random <= 100*Var(59) 

[State -3, Revolver Method 2]
Type = ChangeState
value = 1511
Triggerall = !ishelper
Triggerall = Var(59)
Triggerall = Var(27)
Triggerall = !NumHelper(22000)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 120 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 120 || palno = 12
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 120 || palno = 12
Triggerall = RoundState = 2
Triggerall = StateType != A
TriggerAll = !InGuardDist || EnemyNear(Var(58)),HitDefAttr = SCA,AT || palno >= 7
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = EnemyNear(Var(58)),MoveType != H
TriggerAll = P2Dist X >= 0
Triggerall = P2BodyDist X <= 50+ifelse((EnemyNear(Var(58)),vel X<0),0,floor(14*(EnemyNear(Var(58)),vel X)))
Triggerall = P2BodyDist Y = [-145-floor(14*(EnemyNear(Var(58)),vel Y)+(14*(14+1)/2)*fvar(37)),-40]
Triggerall = Ctrl || StateNo = 19 || StateNo = 21 || StateNo = 1505
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
Trigger1 = Random <= 40*Var(59)  

[State -3, Gun Port Roar]
Type = ChangeState
value = 1100
Triggerall = !ishelper
TriggerAll = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),MoveType != H
TriggerAll = !InGuardDist || EnemyNear(Var(58)),HitDefAttr = SCA,AA || palno >= 7
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 75+floor(15*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y = [ceil(-165+ifelse(P2BodyDist X>0,P2BodyDist X,0))-floor(15*(EnemyNear(Var(58)),vel Y)+(15*(15+1)/2)*fvar(37)),-1]
TriggerAll = Ctrl || StateNo = 19 || StateNo = 21
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
Trigger1 = Random <= Var(59)*40

[State -3, EX Gun Port Roar]
Type = ChangeState
value = 2100
Triggerall = !ishelper
TriggerAll = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Power >= 1000
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),MoveType != H
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 75+floor(15*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y = [ceil(-165+ifelse(P2BodyDist X>0,P2BodyDist X,0))-floor(15*(EnemyNear(Var(58)),vel Y)+(15*(15+1)/2)*fvar(37)),-1]
TriggerAll = Ctrl || StateNo = 19 || StateNo = 21 || StateNo = 1545 || StateNo = 1555
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
Trigger1 = Random <= Var(59)*30

[State -3, JB]
Type = ChangeState
value = 610
Triggerall = !ishelper
TriggerAll = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = EnemyNear(Var(58)),StateType != L
Trigger1 = StateNo = 61

[State -3, ‘≠µÿ–°Ã¯£®∂‘ø’£©]
Type = ChangeState
value = 60
Triggerall = !ishelper
TriggerAll = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),MoveType != H
TriggerAll = !InGuardDist || EnemyNear(Var(58)),HitDefAttr = SC,AT
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 17+floor(6*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y = [-135-floor(6*(EnemyNear(Var(58)),vel Y)+(6*(6+1)/2)*fvar(37)),-15-floor(6*(EnemyNear(Var(58)),vel Y)+(6*(6+1)/2)*fvar(37))]
TriggerAll = EnemyNear(Var(58)),StateType = A
TriggerAll = Ctrl || StateNo=19 || StateNo=21
TriggerAll = EnemyNear(Var(58)),Time >= Var(44) || Var(59) > 10
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || Var(8) > 0
Trigger1 = Random <= Var(59)*30

;===========================================œ¬∂Œ ‘ÃΩ=================================================

[State -3, 5A]
Type = ChangeState
value = 200
Triggerall = !ishelper
TriggerAll = var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),MoveType != H
TriggerAll = !InGuardDist
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 45
TriggerAll = EnemyNear(Var(58)),StateType = S
TriggerAll = Ctrl || StateNo=19 || StateNo=21
Trigger1 = Random <= 10*var(59) - 40*Var(51)

[State -3, 2A]
Type = ChangeState
value = 400
Triggerall = !ishelper
TriggerAll = var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),MoveType != H
TriggerAll = !InGuardDist
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 65
TriggerAll = EnemyNear(Var(58)),StateType = S
TriggerAll = Ctrl || StateNo=19 || StateNo=21
Trigger1 = Random <= 10*var(59) - 40*Var(51)

[State -3, 2B]
Type = ChangeState
value = 410
Triggerall = !ishelper
TriggerAll = var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),MoveType != H
TriggerAll = !InGuardDist
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 60
TriggerAll = EnemyNear(Var(58)),StateType = S
TriggerAll = Ctrl || StateNo=19 || StateNo=21
Trigger1 = Random <= 7*var(59) - 30*Var(51)

[State -3, 2C]
Type = ChangeState
value = 420
Triggerall = !ishelper
TriggerAll = var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),MoveType != H
TriggerAll = !InGuardDist
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 65
TriggerAll = EnemyNear(Var(58)),StateType = S
TriggerAll = Ctrl || StateNo=19 || StateNo=21
Trigger1 = Random <= 3*var(59) - 15*Var(51)

;=========================================÷–∂Œ ‘ÃΩ==============================================

[State -3, 5B]
Type = ChangeState
value = 210
Triggerall = !ishelper
TriggerAll = var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),MoveType != H
TriggerAll = !InGuardDist
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 80
TriggerAll = EnemyNear(Var(58)),StateType = C
TriggerAll = Ctrl || StateNo=19 || StateNo=21
Trigger1 = Random <= 10*var(59) - 40*Var(51)

[State -3, 6B]
Type = ChangeState
value = 215
Triggerall = !ishelper
TriggerAll = var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),MoveType != H
TriggerAll = !InGuardDist
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || Var(8) > 0
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 130
TriggerAll = EnemyNear(Var(58)),StateType = C
TriggerAll = Ctrl || StateNo=19 || StateNo=21
Trigger1 = Random <= 3*var(59) - 15*Var(51)

;=============================================«£÷∆===================================================

[State -3, Revolver Method 1]
Type = ChangeState
value = 1501
Triggerall = !ishelper
Triggerall = Var(59)
Triggerall = Var(27)
Triggerall = !NumHelper(22000)
Triggerall = RoundState = 2
Triggerall = StateType != A
TriggerAll = !InGuardDist || EnemyNear(Var(58)),HitDefAttr = SCA,AT || palno >= 7
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = EnemyNear(Var(58)),MoveType != H
TriggerAll = EnemyNear(Var(58)),MoveType != A
TriggerAll = EnemyNear(Var(58)),StateNo < 200 || EnemyNear(Var(58)),time > 90 
Triggerall = P2BodyDist X >= 160+50*(EnemyNear(Var(58)),StateNo=Var(52)) || (P2BodyDist X >= 60+50*(EnemyNear(Var(58)),StateNo=Var(52)) && NumProjID(20220)) 
Triggerall = P2BodyDist Y >= -70
Triggerall = Ctrl || StateNo = 19 || StateNo = 21
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
Trigger1 = Random <= (10 + 20*(Var(8)>0) + 20*(NumProjID(20220)>0))*Var(59) - 40*Var(51)

[State -3, Gun Port Roar]
Type = ChangeState
value = 1100
Triggerall = !ishelper
Triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 135+floor(15*(EnemyNear(Var(58)),vel X))
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 135+floor(15*(EnemyNear(Var(58)),vel X))
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 135+floor(15*(EnemyNear(Var(58)),vel X))
Triggerall = !NumHelper(22000)
Triggerall = RoundState = 2
Triggerall = StateType != A
TriggerAll = !InGuardDist || EnemyNear(Var(58)),HitDefAttr = SCA,AA || palno >= 7
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = EnemyNear(Var(58)),StateType != A
Triggerall = EnemyNear(Var(58)),MoveType != H
TriggerAll = EnemyNear(Var(58)),MoveType != A
TriggerAll = EnemyNear(Var(58)),StateNo < 200
TriggerAll = P2Dist X >= 0
TriggerAll = (P2BodyDist X = [60+50*(EnemyNear(Var(58)),StateNo=Var(52)),75+50*(EnemyNear(Var(58)),StateNo=Var(52))+floor(15*(EnemyNear(Var(58)),vel X))]) || NumProjID(20220)
Triggerall = Ctrl || StateNo = 19 || StateNo = 21
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
Trigger1 = Random <= (5 + 20*(NumProjID(20220)>0))*Var(59) - 20*Var(51)

[State -3, EX Gun Port Roar]
Type = ChangeState
value = 2100
Triggerall = !ishelper
Triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57) || P2BodyDist X > 135+floor(15*(EnemyNear(Var(58)),vel X))
Triggerall = EnemyNear(Var(58)),StateNo != Var(56) || P2BodyDist X > 135+floor(15*(EnemyNear(Var(58)),vel X))
Triggerall = EnemyNear(Var(58)),StateNo != Var(54) || P2BodyDist X > 135+floor(15*(EnemyNear(Var(58)),vel X))
Triggerall = !NumHelper(22000)
Triggerall = RoundState = 2
Triggerall = StateType != A
Triggerall = Power >= 1000
TriggerAll = !InGuardDist || EnemyNear(Var(58)),HitDefAttr = SCA,AA || palno >= 7
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = EnemyNear(Var(58)),StateType != A
Triggerall = EnemyNear(Var(58)),MoveType != H
TriggerAll = EnemyNear(Var(58)),MoveType != A
TriggerAll = EnemyNear(Var(58)),StateNo < 200
TriggerAll = P2BodyDist X > 60+50*(EnemyNear(Var(58)),StateNo=Var(52))+floor(15*(EnemyNear(Var(58)),vel X))
Triggerall = Ctrl || StateNo = 19 || StateNo = 21 || StateNo = 1545 || StateNo = 1555
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
Trigger1 = Random <= 3*Var(59)  - 10*Var(51)

[State -3, 2A]
Type = ChangeState
value = 400
Triggerall = !ishelper
TriggerAll = var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
Triggerall = RoundState = 2
Triggerall = StateType != A
TriggerAll = !InGuardDist
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = EnemyNear(Var(58)),MoveType != H
TriggerAll = EnemyNear(Var(58)),MoveType != A
TriggerAll = EnemyNear(Var(58)),StateNo < 200
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 65+floor(4*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -35-floor(4*(EnemyNear(Var(58)),vel Y)+(4*(4+1)/2)*fvar(37))
TriggerAll = Ctrl || StateNo=19 || StateNo=21
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || Var(8) > 0
Trigger1 = Random <= 15*var(59) - 70*Var(51)

[State -3, 5B]
Type = ChangeState
value = 210
Triggerall = !ishelper
TriggerAll = var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
Triggerall = RoundState = 2
Triggerall = StateType != A
TriggerAll = !InGuardDist
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = EnemyNear(Var(58)),MoveType != H
TriggerAll = EnemyNear(Var(58)),MoveType != A
TriggerAll = EnemyNear(Var(58)),StateNo < 200
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 50+floor(5*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -90-floor(5*(EnemyNear(Var(58)),vel Y)+(5*(5+1)/2)*fvar(37))
TriggerAll = Ctrl || StateNo=19 || StateNo=21
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || Var(8) > 0
Trigger1 = Random <= 10*var(59) - 40*Var(51)

[State -3, 5C]
Type = ChangeState
value = 220
Triggerall = !ishelper
Triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),StateNo != Var(57)
Triggerall = EnemyNear(Var(58)),StateNo != Var(56)
Triggerall = EnemyNear(Var(58)),StateNo != Var(54)
Triggerall = !NumHelper(22000)
Triggerall = RoundState = 2
Triggerall = StateType != A
TriggerAll = !InGuardDist
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = EnemyNear(Var(58)),MoveType != H
TriggerAll = EnemyNear(Var(58)),MoveType != A
TriggerAll = EnemyNear(Var(58)),StateNo < 200
TriggerAll = P2Dist X >= 0
Triggerall = P2BodyDist X <= 70+floor(8*(EnemyNear(Var(58)),vel X))
Triggerall = P2BodyDist Y >= -70-floor(8*(EnemyNear(Var(58)),vel Y)+(8*(8+1)/2)*fvar(37))
Triggerall = Ctrl || StateNo = 19 || StateNo = 21
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || Var(8) > 0
Trigger1 = Random <= 5*Var(59)  - 20*Var(51)

;=============================================√˛Ω±===================================================

[State -3, Reflect]
Type = ChangeState
value = 900 + 10*(EnemyNear(Var(58)),statetype = C)
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),StateType != L
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
TriggerAll = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),Ctrl || ((InGuardDist || !EnemyNear(Var(58)),Ctrl) && palno = 12)
triggerall = !EnemyNear(Var(58)),MoveReversed
TriggerAll = Ctrl || stateno=19 || stateno=21
TriggerAll = P2Dist X >= 0
triggerall = P2BodyDist X <= 80
triggerall = P2BodyDist Y >= -150 
Trigger1 = Var(59) < 6
Trigger1 = Random <= Var(59)*20
Trigger2 = Var(59) = [5,9]
Trigger2 = Random <= (10-Var(59))*20
Trigger3 = Var(59) > 9
Trigger3 = Random <= 20 - 10*(Life/LifeMax)

[State -3, Charm Bullet]
Type = ChangeState
value = 1200
Triggerall = !ishelper
Triggerall = Var(59)
Triggerall = !NumHelper(22000)
Triggerall = RoundState = 2
Triggerall = StateType != A
TriggerAll = palno >= 7
TriggerAll = !NumHelper(7020)
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
TriggerAll = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),Ctrl || ((InGuardDist || !EnemyNear(Var(58)),Ctrl) && palno = 12)
triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
Triggerall = (P2BodyDist X = [90,160]) || (P2BodyDist X >= 110 && palno = 12)
Triggerall = Ctrl || StateNo = 19 || StateNo = 21
Trigger1 = Random <= (10 + 20*(palno=12))*Var(59)

[State -3, Final Attack]
Type = ChangeState
value = 3000
Triggerall = !ishelper
TriggerAll = Var(59)
Triggerall = !NumHelper(22000)
triggerall = EnemyNear(Var(58)),Life >= 400 || Life <= ceil(0.2*LifeMax) || Var(50) > 0 || palno >= 11
triggerall = Power >= ifelse(palno=12,3000,5000)
triggerall = fvar(35) >= ifelse(palno=12,3,5)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !NumHelper(20000) || palno >= 7
TriggerAll = !InGuardDist || palno >= 7
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
TriggerAll = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),Ctrl || ((InGuardDist || !EnemyNear(Var(58)),Ctrl) && palno = 12)
triggerall = !EnemyNear(Var(58)),MoveReversed
triggerall = P2BodyDist X <= 290
triggerall = P2BodyDist Y >= -85 || palno = 12
TriggerAll = Ctrl || stateno=19 || stateno=21
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
Trigger1 = Var(59) < 6
Trigger1 = Random <= Var(59)*30
Trigger2 = Var(59) = [5,9]
Trigger2 = Random <= (10-Var(59))*30
Trigger3 = Var(59) > 9
Trigger3 = Random <= (20+80*(palno=12))

[State -3, Death Bloom]
Type = ChangeState
value = 2400
Triggerall = !ishelper
TriggerAll = Var(59)
triggerall = var(27) >= ifelse(palno=12,1,3)
Triggerall = !NumHelper(22000)
TriggerAll = Power >= ifelse(palno=12,1500,3000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !NumHelper(20000) || palno >= 7
TriggerAll = !InGuardDist || palno >= 7
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
TriggerAll = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),Ctrl || ((InGuardDist || !EnemyNear(Var(58)),Ctrl) && palno = 12)
triggerall = !EnemyNear(Var(58)),MoveReversed
TriggerAll = P2BodyDist X > 110 || palno >= 7
TriggerAll = Ctrl || stateno=19 || stateno=21
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
Trigger1 = Var(59) < 6
Trigger1 = Random <= Var(59)*30
Trigger2 = Var(59) = [5,9]
Trigger2 = Random <= (10-Var(59))*30
Trigger3 = Var(59) > 9
Trigger3 = Random<=(20+30*(palno=12))+(10+40*(palno=12))*((Life>=(0.20+0.20*(palno=12))*LifeMax)&&(EnemyNear(Var(58)),Life<(0.20+0.20*(palno=12))*EnemyNear(Var(58)),LifeMax))

[State -3, Invisible]
Type = ChangeState
value = 2300
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = var(8) <= 0
TriggerAll = Power >= ifelse(palno=12,1500,3000)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
Triggerall = palno >= 11
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
triggerall = !EnemyNear(Var(58)),MoveReversed
TriggerAll = Ctrl || stateno=19 || stateno=21
Trigger1 = Var(59) < 6
Trigger1 = Random <= Var(59)*30
Trigger2 = Var(59) = [5,9]
Trigger2 = Random <= (10-Var(59))*30
Trigger3 = Var(59) > 9
Trigger3 = Random <= 20 + 20*((Life>=(0.20+0.20*(palno=12))*LifeMax)&&(EnemyNear(Var(58)),Life<(0.20+0.20*(palno=12))*EnemyNear(Var(58)),LifeMax))

[State -3, Expose]
Type = ChangeState
value = 2500
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = !NumHelper(22000) 
TriggerAll = Power >= ifelse(palno=12,2500,5000)
TriggerAll = (Life < (0.20+0.20*(palno=12))*LifeMax) || (EnemyNear(Var(58)),Life < (0.20+0.20*(palno=12))*EnemyNear(Var(58)),LifeMax)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
TriggerAll = (EnemyNear(Var(58)),MoveType = A && EnemyNear(Var(58)),HitDefAttr = SCA,AA) || EnemyNear(Var(58)),StateNo < 200 || palno = 12
triggerAll = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 60
TriggerAll = Ctrl || stateno=19 || stateno=21
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
Trigger1 = Var(59) < 6
Trigger1 = Random <= Var(59)*30
Trigger2 = Var(59) = [5,9]
Trigger2 = Random <= (10-Var(59))*30
Trigger3 = Var(59) > 9
Trigger3 = Random <= 30

[State -3, Blast Rain]
Type = ChangeState
value = 1300
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = Var(27)
Triggerall = !NumHelper(22000)
TriggerAll = RoundState = 2
TriggerAll = Pos Y <= 0
TriggerAll = !InGuardDist || palno >= 7
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
TriggerAll = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),StateNo < 200 || palno = 12
triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
triggerall = PrevStateNo != 1350
TriggerAll = P2BodyDist X = [60,250]
TriggerAll = P2BodyDist Y >= 0
TriggerAll = Ctrl || stateno=19 || stateno=21
TriggerAll = (!Enemy,NumProj && Enemy,NumHelper <= Var(46)) || palno >= 7 || Var(8) > 0
TriggerAll = Var(40) := 0+1*(P2BodyDist X>130)+1*(P2BodyDist X>180) || 1
Trigger1 = Var(59) < 6
Trigger1 = Random <= Var(59)*30
Trigger2 = Var(59) = [5,9]
Trigger2 = Random <= (10-Var(59))*30
Trigger3 = Var(59) > 9
Trigger3 = Random <= 20+20*(StateType!=A&&EnemyNear(Var(58)),StateType=C)

[State -3, Blast Rain]
Type = ChangeState
value = 1350
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = RoundState = 2
TriggerAll = Pos Y < 0
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
TriggerAll = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),Ctrl || ((InGuardDist || !EnemyNear(Var(58)),Ctrl) && palno = 12)
TriggerAll = EnemyNear(Var(58)),StateNo != 4910 && EnemyNear(Var(58)),StateNo != 4912
triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist Y >= -60
Triggerall = Var(40) := 2 || 1
trigger1 = StateNo = 1300
trigger1 = AnimElemTime(4) = 1
Trigger1 = Random <= 50*Var(59)
Trigger2 = StateType = A
Trigger2 = StateNo = [150,155]
Trigger2 = Power >= 1000
Trigger2 = Random <= (2+1*(palno>=7)+2*(palno>=11))*Var(59)

[State -3, Blast Rain]
Type = ChangeState
value = 1350
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = RoundState = 2
TriggerAll = Pos Y < 0
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
TriggerAll = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),Ctrl || ((InGuardDist || !EnemyNear(Var(58)),Ctrl) && palno = 12)
TriggerAll = EnemyNear(Var(58)),StateNo != 4910 && EnemyNear(Var(58)),StateNo != 4912
triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X = [0,140+ifelse((EnemyNear(Var(58)),vel X<0),floor(15*(EnemyNear(Var(58)),vel X)),0)]
TriggerAll = P2BodyDist Y >= -60
Triggerall = Var(40) := 1 || 1
trigger1 = StateNo = 1300
trigger1 = AnimElemTime(4) > 0
Trigger1 = Random <= 50*Var(59)
Trigger2 = StateType = A
Trigger2 = StateNo = [150,155]
Trigger2 = Power >= 1000
Trigger2 = Random <= (2+1*(palno>=7)+2*(palno>=11))*Var(59)

[State -3, Blast Rain]
Type = ChangeState
value = 1350
Triggerall = !ishelper
TriggerAll = Var(59)
TriggerAll = RoundState = 2
TriggerAll = Pos Y < 0
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
TriggerAll = EnemyNear(Var(58)),StateNo < 200 || EnemyNear(Var(58)),MoveType = A || NumHelper(20000) || NumHelper(21000) || palno >= 7 || (StateNo = [150,155])
TriggerAll = EnemyNear(Var(58)),StateNo != 4910 && EnemyNear(Var(58)),StateNo != 4912
triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 90+floor(15*(EnemyNear(Var(58)),vel X))
TriggerAll = P2BodyDist Y >= -60
Triggerall = Var(40) := 0 || 1
trigger1 = StateNo = 1300
trigger1 = AnimElemTime(4) > 0
Trigger1 = Random <= (50+50*(AnimElemTime(13)>0))*Var(59)
Trigger2 = StateType = A
Trigger2 = StateNo = [150,155]
Trigger2 = Power >= 1000
Trigger2 = Random <= (2+1*(palno>=7)+2*(palno>=11))*Var(59)

[State -3, Terminal Emission]
Type = ChangeState
value = 2000
Triggerall = !ishelper
Triggerall = Var(59)
triggerall = var(27)
Triggerall = !NumHelper(22000)
triggerall = Power >= 1000
Triggerall = RoundState = 2
Triggerall = StateType != A
TriggerAll = EnemyNear(Var(58)),MoveType != H || (!NumTarget && palno = 12)
TriggerAll = EnemyNear(Var(58)),MoveType = A || EnemyNear(Var(58)),Ctrl || ((InGuardDist || !EnemyNear(Var(58)),Ctrl) && palno = 12)
triggerall = !EnemyNear(Var(58)),MoveReversed || palno < 7
triggerall = EnemyNear(Var(58)),Vel Y >= -3
TriggerAll = P2Dist X >= 0
TriggerAll = P2BodyDist X <= 260
Triggerall = P2BodyDist Y >= -70
Triggerall = Ctrl || StateNo = 19 || StateNo = 21 || StateNo = 1545 || StateNo = 1555
Triggerall = ifelse((facing=1),(helper(11000+id),P2Dist X>=30),(helper(11005+id),P2Dist X>=30))
Trigger1 = Var(59) < 6
Trigger1 = Random <= Var(59)*30
Trigger2 = Var(59) = [5,9]
Trigger2 = Random <= (10-Var(59))*30
Trigger3 = Var(59) > 9
Trigger3 = Random <= 15 + 35*ifelse((facing=1),(helper(11005+id),RootDist X<30),(helper(11000+id),P2Dist X<30)) + 55*(palno=12)

;============================================Ã¯π•ª˜====================================================

[State -3, JA]
Type = ChangeState
value = 600
triggerall = !IsHelper
Triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),Stateno != Var(57)
Triggerall = EnemyNear(Var(58)),Stateno != Var(56)
Triggerall = EnemyNear(Var(58)),Stateno != Var(54)
Triggerall = RoundState = 2
Triggerall = StateType = A
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = EnemyNear(Var(58)),MoveType != H || (EnemyNear(Var(58)),StateNo = [120,159]) || EnemyNear(Var(58)),StateType = A
Triggerall = !InGuardDist || EnemyNear(Var(58)),HitDefAttr = SCA,AT
TriggerAll = P2Dist X >= 0
triggerall = P2BodyDist X <= 40+floor(10*(EnemyNear(Var(58)),vel X)+floor(10*vel X))
triggerall = P2BodyDist Y >= -95-floor(10*(EnemyNear(Var(58)),vel Y)+(10*(10+1)/2)*fvar(37)-floor(10*vel Y)-(10*(10+1)/2)*0.5)
triggerall = P2BodyDist Y <= -25-30*(EnemyNear(Var(58)),StateType=C)-floor(10*(EnemyNear(Var(58)),vel Y)+(10*(10+1)/2)*fvar(37)-floor(10*vel Y)-(10*(10+1)/2)*0.5)
triggerall = (EnemyNear(Var(58)),statetype != A && Vel Y >= -3) || EnemyNear(Var(58)),statetype = A
triggerall = !Enemy,NumProj || Var(8) > 0
Triggerall = Ctrl || (StateNo = [120,139])
Trigger1 = Random <= (40+60*(EnemyNear(Var(58)),MoveType=H&&(EnemyNear(Var(58)),StateNo!=[120,159])))*Var(59) - 200*(Var(51)&&(EnemyNear(Var(58)),MoveType!=H||(EnemyNear(Var(58)),StateNo=[120,159])))

[State -3, JB]
Type = ChangeState
value = 610
triggerall = !IsHelper
Triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),Stateno != Var(57)
Triggerall = EnemyNear(Var(58)),Stateno != Var(56)
Triggerall = EnemyNear(Var(58)),Stateno != Var(54)
Triggerall = RoundState = 2
Triggerall = StateType = A
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = EnemyNear(Var(58)),MoveType != H || (EnemyNear(Var(58)),StateNo = [120,159]) || EnemyNear(Var(58)),StateType = A
Triggerall = !InGuardDist || EnemyNear(Var(58)),HitDefAttr = SCA,AT 
TriggerAll = P2Dist X >= 0
triggerall = P2BodyDist X <= 23+floor(6*(EnemyNear(Var(58)),vel X)+floor(6*vel X))
triggerall = P2BodyDist Y >= -140-floor(6*(EnemyNear(Var(58)),vel Y)+(6*(6+1)/2)*fvar(37)-floor(6*vel Y)-(6*(6+1)/2)*0.5)
triggerall = P2BodyDist Y <= -10-30*(EnemyNear(Var(58)),StateType=C)-floor(6*(EnemyNear(Var(58)),vel Y)+(6*(6+1)/2)*fvar(37)-floor(6*vel Y)-(6*(6+1)/2)*0.5)
triggerall = (EnemyNear(Var(58)),statetype != A && Vel Y >= -3) || EnemyNear(Var(58)),statetype = A
triggerall = !Enemy,NumProj || Var(8) > 0
Triggerall = Ctrl || (StateNo = [120,139])
Trigger1 = Random <= (40+60*(EnemyNear(Var(58)),MoveType=H&&(EnemyNear(Var(58)),StateNo!=[120,159])))*Var(59) - 200*(Var(51)&&(EnemyNear(Var(58)),MoveType!=H||(EnemyNear(Var(58)),StateNo=[120,159])))

[State -3, JC]
Type = ChangeState
value = 620
triggerall = !IsHelper
Triggerall = Var(59)
Triggerall = EnemyNear(Var(58)),Stateno != Var(57)
Triggerall = EnemyNear(Var(58)),Stateno != Var(56)
Triggerall = EnemyNear(Var(58)),Stateno != Var(54)
Triggerall = RoundState = 2
Triggerall = StateType = A
Triggerall = EnemyNear(Var(58)),StateType != L
;Triggerall = EnemyNear(Var(58)),MoveType != H || (EnemyNear(Var(58)),StateNo = [120,159]) || (EnemyNear(Var(58)),StateNo = 930 && !NumHelper(22000)) || EnemyNear(Var(58)),StateNo = 4911
Triggerall = !InGuardDist || EnemyNear(Var(58)),HitDefAttr = SCA,AT 
TriggerAll = P2Dist X >= 0
triggerall = P2BodyDist X <= 25+floor(19*(EnemyNear(Var(58)),vel X)+floor(19*vel X))
triggerall = P2BodyDist Y >= -85-floor(19*(EnemyNear(Var(58)),vel Y)+(19*(19+1)/2)*fvar(37)-floor(19*vel Y)-(19*(19+1)/2)*0.5)
triggerall = P2BodyDist Y <= -10-floor(19*(EnemyNear(Var(58)),vel Y)+(19*(19+1)/2)*fvar(37)-floor(19*vel Y)-(19*(19+1)/2)*0.5)
triggerall = (EnemyNear(Var(58)),statetype != A && Vel Y >= -3) || EnemyNear(Var(58)),statetype = A
triggerall = !Enemy,NumProj || Var(8) > 0
Triggerall = Ctrl || (StateNo = [120,139])
Trigger1 = Random <= (60+40*(EnemyNear(Var(58)),MoveType=H&&(EnemyNear(Var(58)),StateNo!=[120,159])))*Var(59) - 300*(Var(51)&&(EnemyNear(Var(58)),MoveType!=H||(EnemyNear(Var(58)),StateNo=[120,159])))

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;æ€∆¯£®…œ◊”µØ£© 
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -3, …œ◊”µØ]
type       = ChangeState
triggerall = !IsHelper
TriggerAll = Var(59)
triggerall = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !Var(16) 
TriggerAll = (inguarddist&&palno<7&&!Var(8))||EnemyNear(Var(58)),MoveType!=H||(EnemyNear(Var(58)),StateNo!=[4500,4503])||(Enemy,NumProj&&Palno<7&&!Var(8))||StateNo=1555||((Power>=PowerMax)&&(Var(27)+Var(14)>=9))
trigger1   = StateNo = 1505 && PrevStateNo = 1500
trigger2   = StateNo = 1515 && PrevStateNo = 1510
trigger3   = StateNo = 1525 && PrevStateNo = 1520
trigger4   = StateNo = 1535 && PrevStateNo = 1530
trigger5   = StateNo = 1545
trigger6   = StateNo = 1555
value      = 1000

[State -3, ‘§±∏∂Ø◊˜5]
Type = ChangeState
value = 1550
triggerall = !IsHelper
TriggerAll = Var(59)
triggerall = RoundState = 2
TriggerAll = StateType != A
triggerall = !inguarddist || palno >= 7
triggerall = EnemyNear(Var(58)),MoveType = H
TriggerAll = Random <= 40*Var(59)
TriggerAll = StateNo = 1535
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),StateNo = [4500,4503]

[State -3, ‘§±∏∂Ø◊˜4]
Type = ChangeState
value = 1530
triggerall = !IsHelper
TriggerAll = Var(59)
triggerall = RoundState = 2
TriggerAll = StateType != A
triggerall = !inguarddist || palno >= 7 
triggerall = EnemyNear(Var(58)),MoveType = H
TriggerAll = Random <= 40*Var(59)
TriggerAll = StateNo = 1525
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),StateNo = [4500,4503]

[State -3, ‘§±∏∂Ø◊˜3]
Type = ChangeState
value = 1520
triggerall = !IsHelper
TriggerAll = Var(59)
triggerall = RoundState = 2
TriggerAll = StateType != A
triggerall = !inguarddist || palno >= 7 
triggerall = EnemyNear(Var(58)),MoveType = H
TriggerAll = Random <= 40*Var(59)
TriggerAll = StateNo = 1515
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),StateNo = [4500,4503]

[State -3, ‘§±∏∂Ø◊˜2]
Type = ChangeState
value = 1510
triggerall = !IsHelper
TriggerAll = Var(59)
triggerall = RoundState = 2
TriggerAll = StateType != A
triggerall = !inguarddist || palno >= 7 
triggerall = EnemyNear(Var(58)),MoveType = H
TriggerAll = Random <= 40*Var(59)
TriggerAll = StateNo = 1505
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),StateNo = [4500,4503]

[State -3, ‘§±∏∂Ø◊˜1]
Type = ChangeState
value = 1500
triggerall = !IsHelper
TriggerAll = Var(59)
TriggerAll = Power < PowerMax || Var(27) + Var(14) < 9
triggerall = RoundState = 2
TriggerAll = StateType != A
triggerall = !inguarddist || palno >= 7 
triggerall = EnemyNear(Var(58)),MoveType = H
TriggerAll = Random <= 40*Var(59)
TriggerAll = Ctrl || StateNo=19 || StateNo=21
TriggerAll = !Enemy,NumProj || palno >= 7 || Var(8) > 0
Trigger1 = EnemyNear(Var(58)),StateNo = [4500,4503]

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;ÃÙ–∆
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -3, Charm Bullet]
Type = ChangeState
Value = 2200
triggerall = !IsHelper
Triggerall = Var(59)
Triggerall = Var(27) 
Triggerall = StateType != A
Triggerall = RoundState = 3
Triggerall = EnemyNear(Var(58)),StateType != L
Triggerall = alive
Triggerall = P2Dist X >= 0
Triggerall = P2BodyDist X <= 100+15*(palno>=7)
Triggerall = P2BodyDist Y >= -140
Triggerall = Ctrl||StateNo=19||StateNo=21||var(10)||(StateNo=[120,139])
Triggerall = PrevStateNo != 2200
Triggerall = EnemyNear(Var(58)),StateNo != [2250,2255]
Triggerall = EnemyNear(Var(58)),StateNo != [3050,3099]
trigger1 = Random <= 100*Var(59)

[State -3, Charm Bullet]
Type = ChangeState
Value = 1200
triggerall = !IsHelper
Triggerall = Var(59)
Triggerall = StateType != A
Triggerall = RoundState = 3
Triggerall = alive
Triggerall = P2Dist X >= 0
Triggerall = Ctrl||StateNo=19||StateNo=21||var(10)||(StateNo=[120,139])
Triggerall = EnemyNear(Var(58)),StateNo != 2255
Triggerall = EnemyNear(Var(58)),StateNo != [2550,2554]
trigger1 = Random <= 100*Var(59)

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;πÃ∂®…œ◊”µØ 
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•

[State -3, …œ◊”µØ]
type       = ChangeState
Triggerall = !ishelper
triggerall = Var(59)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = EnemyNear(Var(58)),StateType = L
trigger1   = StateNo = 1505 && PrevStateNo = 1501
trigger2   = StateNo = 1515 && PrevStateNo = 1511
trigger3   = StateNo = 1525 && PrevStateNo = 1521
trigger4   = StateNo = 1535 && PrevStateNo = 1531
trigger5   = StateNo = 1545
trigger6   = StateNo = 1555
trigger7   = StateNo = 1565
trigger8   = StateNo = 1575
value      = 1000

[State -3, …œ◊”µØ]
type       = ChangeState
Triggerall = !ishelper
triggerall = Var(59)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !NumHelper(22000)
TriggerAll = EnemyNear(Var(58)),MoveType != H || ((EnemyNear(Var(58)),NumProj || InGuardDist) && palno < 7)
TriggerAll = Var(45)*(100-(100*Life/const(data.life)))+200*(stateno=[1500,1599])<1000
trigger1   = StateNo = 1505 && PrevStateNo = 1501
trigger2   = StateNo = 1515 && PrevStateNo = 1511
trigger3   = StateNo = 1525 && PrevStateNo = 1521
trigger4   = StateNo = 1535 && PrevStateNo = 1531
trigger5   = StateNo = 1545
trigger6   = StateNo = 1555
trigger7   = StateNo = 1565
trigger8   = StateNo = 1575
value      = 1000

[State -3, …œ◊”µØ]
type       = ChangeState
Triggerall = !ishelper
triggerall = Var(59)
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = time > 120
trigger1   = StateNo = 1505 && PrevStateNo = 1501
trigger2   = StateNo = 1515 && PrevStateNo = 1511
trigger3   = StateNo = 1525 && PrevStateNo = 1521
trigger4   = StateNo = 1535 && PrevStateNo = 1531
trigger5   = StateNo = 1545
trigger6   = StateNo = 1555
trigger7   = StateNo = 1565
trigger8   = StateNo = 1575
value      = 1000

[State -3, µÿ√Ê∂Ø◊˜œﬁ÷∆]
type = ChangeState
value = 0
Triggerall = !ishelper
Triggerall = Var(59) > 0
Triggerall = Statetype != A
Triggerall = Roundstate = 2
Trigger1 = Stateno = 10
Trigger2 = Stateno = 20
Trigger3 = Stateno = 40
ctrl = 1

;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
;÷ÿ¡¶º∆À„
;©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•©•
[state -3, yaccel]
type = VarSet
triggerall = !IsHelper
trigger1 = fvar(37) != EnemyNear(Var(58)),const(movement.yaccel)
trigger1 = EnemyNear(Var(58)),stateno != [5000,5210]
trigger1 = EnemyNear(Var(58)),Vel Y != 0
FV = 37
value = EnemyNear(Var(58)),const(movement.yaccel)
ignorehitpause = 1

[state -3, yaccel]
type = VarSet
triggerall = !IsHelper
trigger1 = fvar(37) != EnemyNear(Var(58)),GetHitVar(yaccel)
trigger1 = EnemyNear(Var(58)),stateno = [5000,5210]
FV = 37
value = EnemyNear(Var(58)),GetHitVar(yaccel)
ignorehitpause = 1

[state -3, yaccel]
type = VarSet
triggerall = !IsHelper
trigger1 = fvar(37) != 0
trigger1 = EnemyNear(Var(58)),Vel Y = 0
FV = 37
value = 0
ignorehitpause = 1

[State -3, À¿ÃÂ∑¥”¶]
Type = VarSet
triggerall = !IsHelper
trigger1 = NumEnemy > 1
trigger1 = EnemyNear(0),Life > 0
trigger2 = NumEnemy = 1
V = 58
Value = 0
IgnoreHitPause = 1

[State -3, À¿ÃÂ∑¥”¶]
Type = VarSet
triggerall = !IsHelper
trigger1 = NumEnemy > 1
trigger1 = EnemyNear(0),Life <= 0
V = 58
Value = 1
IgnoreHitPause = 1

[State -3, ø™ƒªµ–Helper ˝º«¬º]
type = VarSet
triggerall = !IsHelper
trigger1 = RoundState = 1
trigger2 = RoundState = 2
trigger2 = (Stateno = 0) && (!Ctrl)
trigger3 = StateNo = 5900 
v = 46
value = Enemy,NumHelper

[State -3, ∑¥”¶ ±º‰]
Type = VarRandom
triggerall = !IsHelper
trigger1 = var(59)
V = 44
Range = (20-Var(59)*2),(60-Var(59)*2)
