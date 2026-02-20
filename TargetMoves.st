; vim: set ts=4 sw=4 sts=4 expandtab: =========================================;
;                  [ „É´„Éä„ÉªÂß´Êú® from „É¥„Ç°„É≥„Ç¨„Éº„Éâ„Éó„É™„É≥„Çª„Çπ ]                  ;
;==============================================================================;

;==============================================================================;
; P2 Êäï„Åí
;==============================================================================;
;------------------------------------------------------------------------------;
; UP
;------------------------------------------------------------------------------;
[Statedef 2250]
type     = A
movetype = H
physics  = N
ctrl     = 0
velset   = 0,-15

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = !alive
flag = noshadow
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = !alive
value = 0
movecamera = 1,0
ignorehitpause = 1

;-------[ Anim ]-------;

[State 4000:            Anim, 1]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 2250

[State -2, RemoveExplod]
type = RemoveExplod
trigger1 = ishelper 
ignorehitpause = 1

[State -2, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

[State 0, SelfState]
type = ChangeState
trigger1 = !alive
trigger1 = time >= 60
value = 2255

[State 0, SelfState]
type = SelfState
trigger1 = alive
trigger1 = time > 300
value = 5050

;------------------------------------------------------------------------------;
[Statedef 2251]
type     = A
movetype = H
physics  = N
ctrl     = 0
velset   = 0,0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 0, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
value = 2251

[State 0, VelSet]
type = VelSet
trigger1 = 1
x = 0
y = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = 1
x = 0
y = -50
ignorehitpause = 1

[State 0, SelfState]
type = SelfState
trigger1 = time > 300
value = 5050

;------------------------------------------------------------------------------;
[Statedef 2252]
type     = A
movetype = H
physics  = N
ctrl     = 0
velset   = 0,0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 0, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
value = 4000

[State 0, VelSet]
type = VelSet
trigger1 = 1
x = 0
y = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = 1
x = 0
y = -50
ignorehitpause = 1

[State 0, SelfState]
type = SelfState
trigger1 = time > 300
value = 5050

;------------------------------------------------------------------------------;
[Statedef 2253]
type     = A
movetype = H
physics  = N
ctrl     = 0
velset   = 0,0

[State 1028, Anim 5050] ;◊‘º∫µƒ¬‰œ¬∂Øª≠
type = ChangeAnim
trigger1 = Time = 0
trigger1 = !SelfAnimExist(5052)
value = 5050

[State 1028, Anim 5052] ;◊‘º∫µƒ¬‰œ¬∂Øª≠£®diagup¿‡–Õ£©
type = ChangeAnim
trigger1 = Time = 0
trigger1 = SelfAnimExist(5052)
value = 5052

[State 1028, Anim 5060] ;¬‰œ¬-’˝≥£
type = ChangeAnim
trigger1 = Vel Y > -2
trigger1 = Anim = 5050
trigger1 = SelfAnimExist(5060)
persistent = 0
value = 5060

[State 1028, Anim 5062] ;¬‰œ¬-diagup¿‡–Õ
type = ChangeAnim
trigger1 = Vel Y > -2
trigger1 = Anim = 5052
trigger1 = SelfAnimExist(5062)
persistent = 0
value = 5062

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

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

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
y = 13.5

[State 0, Gravity]
type = Gravity
trigger1 = 1

[State 0, SelfState]
type = SelfState
trigger1 = time > 300
value = 5050

;------------------------------------------------------------------------------;
[Statedef 2254]
type     = A
movetype = H
physics  = N
ctrl     = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, Gravity]
type = Gravity
trigger1 = 1

[State 0, SelfState]
type = SelfState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 5100

;------------------------------------------------------------------------------;
[Statedef 2255]
type     = A
movetype = H
physics  = N
ctrl     = 0
velset   = ifelse((FrontEdgeDist>BackEdgeDist),1,-1),0.9

[State 0, SprPriority]
type = SprPriority
trigger1 = 1
value = 98
ignorehitpause = 1

[State 0, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
value = 2255

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = time >= 120
flag = invisible
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 1,0
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

;---------ªÿ‹û
[State -2, AngleAdd]
type = AngleAdd
trigger1 = 1
value = 10

[State -2, AngleDraw]
type = AngleDraw
trigger1 = 1

[State -2, AngleDraw]
type = AngleDraw
trigger1 = 1/(0.1*time) < 1
scale = const(size.xscale)*(1/(0.1*time)),const(size.yscale)*(1/(0.1*time))

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
y = -250

[State 0, VelSet]
type = VelSet
trigger1 = time >= 120
x = 0
y = 0

[State 0, PosSet]
type = PosSet
trigger1 = time >= 140
y = 5000

[State 0, ChangeState]
type = ChangeState
trigger1 = time >= 150
value = 5150

;------------------------------------------------------------------------------;
; Defence
;------------------------------------------------------------------------------;
[Statedef 2550]
type        = S
movetype    = H
physics     = S
anim        = 120
ctrl        = 0
velset      = 0,0
facep2      = 1
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
y = 0
ignorehitpause = 1

[State -2, RemoveExplod]
type = RemoveExplod
trigger1 = ishelper 
ignorehitpause = 1

[State -2, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

[State 0, SelfState]
type = SelfState
trigger1 = time >= 180
value = 0
ctrl = 1

;------------------------------------------------------------------------------;
[Statedef 2551]
type        = S
movetype    = H
physics     = S
ctrl        = 0
velset      = 0,0
facep2      = 1
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
triggerall = time = 0
trigger1 = SelfAnimExist(195)
value = 195

[State 0, ChangeAnim]
type = ChangeAnim
triggerall = time = 0
trigger1 = SelfAnimExist(180)
trigger1 = !SelfAnimExist(195)
value = 180

[State 0, ChangeAnim]
type = ChangeAnim
triggerall = time = 0
trigger1 = !SelfAnimExist(180)
trigger1 = !SelfAnimExist(195)
value = 0

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, VelSet]
type = VelSet
trigger1 = 1
x = 0
y = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = 1
y = 0
ignorehitpause = 1

[State 0, SelfState]
type = SelfState
trigger1 = time >= 300
value = 0
ctrl = 1

;------------------------------------------------------------------------------;
[Statedef 2552]
type        = S
movetype    = H
physics     = S
ctrl        = 0
anim        = 0
velset      = 0,0
facep2      = 1
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, VelSet]
type = VelSet
trigger1 = 1
x = 0
y = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = 1
y = 0
ignorehitpause = 1

[State 0, SelfState]
type = SelfState
trigger1 = time >= 300
value = 0
ctrl = 1

;------------------------------------------------------------------------------;
[Statedef 2553]
type        = S
movetype    = H
physics     = S
ctrl        = 0
velset      = 0,0
facep2      = 1
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, ChangeAnim2]
type = ChangeAnim
trigger1 = time = 0
trigger1 = SelfAnimExist(5300)
value = 5300

[State 0, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
trigger1 = !SelfAnimExist(5300)
value = 2560

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, VelSet]
type = VelSet
trigger1 = 1
x = 0
y = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = 1
y = 0
ignorehitpause = 1

[State 0, SelfState]
type = SelfState
trigger1 = time >= 300
value = 0
ctrl = 1

;------------------------------------------------------------------------------;
[Statedef 2554]
type     = A
movetype = H
physics  = N
ctrl     = 0
velset   = 0,-15

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = !alive
flag = noshadow
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = !alive
value = 0
movecamera = 1,0
ignorehitpause = 1

;-------[ Anim ]-------;

[State -2, AngleAdd]
type = AngleAdd
trigger1 = 1
value = 10

[State -2, AngleDraw]
type = AngleDraw
trigger1 = 1

[State 0, LifeSet]
type = LifeSet
trigger1 = 1
value = 0
absolute = 1
ignorehitpause = 1

[State 0, HitFallDamage]
type = HitFallDamage
trigger1 = 1
ignorehitpause = 1

[State 0, SelfState]
type = ChangeState
trigger1 = !alive
trigger1 = time >= 60
value = 2255

[State 0, SelfState]
type = SelfState
trigger1 = alive
trigger1 = time > 300
value = 5050

;------------------------------------------------------------------------------;
; HIT
;------------------------------------------------------------------------------;
[Statedef 3050]
type     = S
movetype = H
physics  = S
ctrl     = 0
velset   = 0, 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = 1
y = 0
ignorehitpause = 1

[State 0, SelfState]
type = SelfState
trigger1 = time > 60
value = 0
ctrl = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
ignorehitpause = 1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

;------------------------------------------------------------------------------;
[Statedef 3060]
type     = S
movetype = H
physics  = S
ctrl     = 0
velset   = 0, 0
facep2   = 1
SprPriority = 7

[State 0, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
value = 3050 + random%4
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = 1
x = 0
y = 0
ignorehitpause = 1

[State 0, BGPalFX]
type = PalFX
trigger1 = 1
time = 1
add = 255,255,255
invertall = 1
ignorehitpause = 1

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = 256 - 18.5*time,256

[State 0, SelfState]
type = SelfState
trigger1 = time > 60
value = 0
ctrl = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
ignorehitpause = 1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

;------------------------------------------------------------------------------;
[Statedef 3070]
type     = S
movetype = H
physics  = S
ctrl     = 0
velset   = 0, 0
facep2   = 1
SprPriority = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = 0
trigger1 = SelfAnimExist(5300)
value = 5300
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = 0
trigger1 = !SelfAnimExist(5300)
value = 5000 + 10*random%2 + random%3
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = 1
x = 0
y = 0
ignorehitpause = 1

[State 0, SelfState]
type = SelfState
trigger1 = time > 120
value = 0
ctrl = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
ignorehitpause = 1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

;------------------------------------------------------------------------------;
[Statedef 3080]
type     = A
movetype = H
physics  = N
ctrl     = 0
velset   = 0, 0
facep2   = 1
SprPriority = 1

[State 0, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
value = 3054
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = -18
y = -12

[State 0, SelfState]
type = SelfState
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 5100

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
ignorehitpause = 1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

;------------------------------------------------------------------------------;
[Statedef 3090]
type     = A
movetype = H
physics  = N
ctrl     = 0
velset   = 0, 0
SprPriority = 3

[State 0, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
value = 3055
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,0
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
x = 360 * facing
y = -210

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = -18
y = 4

[State 0, VelAdd]
type = VelAdd
trigger1 = 1
y = 0.55

[State 0, ChangeState]
type = ChangeState
trigger1 = vel y > 0
trigger1 = pos y >= 0
value = 3095

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
ignorehitpause = 1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

;------------------------------------------------------------------------------;
[Statedef 3095]
type     = C
movetype = H
physics  = C
ctrl     = 0
velset   = 0,0
SprPriority = 1

[State 0, ChangeAnim2]
type = ChangeAnim2
trigger1 = time = 0
value = 3056
ignorehitpause = 1

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 0
time = 45
ampl = -30
freq = 45
phase = 45
persistent = 1
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = 1
y = 0

[State 0, HitFallDamage]
type = HitFallDamage
trigger1 = 1
ignorehitpause = 1

[State 0, LifeSet]
type = LifeSet
trigger1 = 1
value = 0
absolute = 1
ignorehitpause = 1

[State 0, ChangeState]
type = ChangeState
trigger1 = !alive
trigger1 = time > 60
value = 5150

[State 0, SelfState]
type = SelfState
trigger1 = alive
trigger1 = time > 120
value = 5110

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
ignorehitpause = 1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

;------------------------------------------------------------------------------;
; HIT
;------------------------------------------------------------------------------;
[Statedef 4000]
type     = S
movetype = H
physics  = S
ctrl     = 0
velset   = 0, 0

;-------[ Anim ]-------;

[State 4000:            Anim, 1]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 4000

;------------------------------------------------------------------------------;
; Âêπ„ÅçÈ£õ„Å≥
;------------------------------------------------------------------------------;
[Statedef 4001]
type     = A
movetype = H
physics  = N
ctrl     = 0

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = SCA,AA,AP,AT
ignorehitpause = 1

;-------[ Anim ]-------;

[State 4001:            Anim, 1]
type     = ChangeAnim
trigger1 = Time = 0
value    = 5030

[State 4001:            Anim, 2]
type     = ChangeAnim
trigger1 = SelfAnimExist(5035)
trigger1 = Anim = 5030
trigger1 = AnimTime = 0
value    = 5035

[State 4001:            Anim, 3]
type     = ChangeAnim
trigger1 = Anim = 5035
trigger1 = AnimTime = 0
trigger2 = Anim = 5035
trigger2 = Vel Y > 0
trigger2 = Pos Y >= 10
trigger3 = Anim = 5030
trigger3 = !SelfAnimExist(5035)
value    = 5050

[State 4001:            Anim, 4]
type     = ChangeAnim
trigger1 = Anim = 5050
trigger1 = Vel Y > 1
trigger1 = SelfAnimExist(5060)
value    = 5060

;-------[ Movement ]-------;

[State 4001:            Fall, 1]
type     = HitFallSet
trigger1 = Time = 0
value    = 1

;[State 4001:            Vel, 1]
;type     = VelSet
;trigger1 = Time = 0
;x        = -1
;y        = -10

[State 4001:            Gravity]
type     = Veladd
trigger1 = 1
y = 0.45

;-------[ States ]-------;

[State -2, RemoveExplod]
type = RemoveExplod
trigger1 = ishelper 
ignorehitpause = 1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

[State 4001:            Liedown]
type     = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 25
value    = 5100

;------------------------------------------------------------------------------;
; „ÉØ„Ç§„É§„Éº Âêπ„ÅçÈ£õ„Å≥
;------------------------------------------------------------------------------;
[Statedef 4500]
type     = S
movetype = H
physics  = S
ctrl     = 0

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = A,NT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = A,NT
ignorehitpause = 1

[State -2, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 1,1
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

;-------[ Anim ]-------;

[State 4000:            Anim, 1]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 4000

[State 4000:            Anim, 1]
type     = ChangeAnim2
trigger1 = Anim = 4000
trigger1 = time > 12
value    = 4900

[State 0, PosSet]
type = PosSet
trigger1 = time > 0
y = 0
ignorehitpause = 1

[State 0, VelSet]
type = VelSet
trigger1 = time = 1
x = -8.5
y = 0

[State 0, VelSet]
type = VelSet
trigger1 = Anim = 4900
x = 0
y = 0

[State 0, SelfState]
type = SelfState
trigger1 = time > 180
value = 0
ctrl = 1

[Statedef 4501]
type     = S
movetype = H
physics  = S
ctrl     = 0

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = A,NT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = A,NT
ignorehitpause = 1

[State -2, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 1,1
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

;-------[ Anim ]-------;

[State 4000:            Anim, 1]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 4900

[State 0, VelSet]
type = VelSet
trigger1 = time = 1
x = -2.5
y = 0

[State 0, SelfState]
type = SelfState
trigger1 = time > 300
value = 0
ctrl = 1

;------------------------------------------------------------------------------;
; Âêπ„ÅçÈ£õ„Å≥
;------------------------------------------------------------------------------;
[Statedef 4502]
type     = A
movetype = H
physics  = N
ctrl     = 0

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = A,NT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = A,NT
ignorehitpause = 1

[State -2, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 1,1
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

;-------[ Anim ]-------;

[State 4001:            Anim, 1]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 4901

;-------[ Movement ]-------;

[State 1331:            Vel, 1]
type     = VelSet
trigger1 = time = 1
x        = -2.5
y        = -10.0

[State 4001:            Gravity]
type     = VelAdd
trigger1 = 1
y        = 0.7

;-------[ States ]-------;

[State 4001:            Liedown]
type     = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 25
value    = 5100

[Statedef 4503]
type     = S
movetype = H
physics  = N
ctrl     = 0

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = A,SP
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = A,SP
ignorehitpause = 1

[State -2, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 1,1
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

;-------[ Anim ]-------;

[State 4000:            Anim, 1]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 4900

[State 0, VelSet]
type = VelSet
trigger1 = 1
x = 0

[State -2, grv]
Type = VelAdd
trigger1 = Pos Y < 0
y = 0.7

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

[State 0, SelfState]
type = SelfState
trigger1 = time > 300
value = 0
ctrl = 1

;==============================================================================;
; „ÉØ„Ç§„É§„ÉºÂêπ„ÅçÈ£õ„Å≥
;==============================================================================;
;------------------------------------------------------------------------------;
; „ÉØ„Ç§„É§„Éº Âêπ„ÅçÈ£õ„Å≥
;------------------------------------------------------------------------------;
[Statedef 4900]
type     = A
movetype = H
physics  = N
ctrl     = 0

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = SCA,AA,AP,AT
ignorehitpause = 1

;-------[ Anim ]-------;

[State 4900:            Anim, No Wire Anim]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 4900

[State 4900:            Anim, Freeze]
type     = ChangeAnim2
trigger1 = !HitShakeOver
value    = 4900
elem     = 1

;-------[ Movement ]-------;

[State 4900:            No Push]
type     = PlayerPush
trigger1 = 1
value    = 0

[State 4900:            Freeze]
type     = PosFreeze
trigger1 = !HitShakeOver

[State 4900:            Turn, 1]
type     = Turn
trigger1 = Time = 0
trigger1 = P2Dist X < 0

[State 4900:            Vel, 2]
type     = VelSet
trigger1 = Time = 0
y        = 0

[State 4900:            Vel, 2]
type     = VelSet
trigger1 = Time = 0
x        = GetHitVar(xvel) * Facing

;-------[ States ]-------;

[State 4900:            Fall]
type     = ChangeState
triggerall = HitShakeOver
trigger1 = FrontEdgeBodyDist < const(size.air.front)
trigger2 = BackEdgeBodyDist < const(size.air.back)
value    = 4901

;------------------------------------------------------------------------------;
; „ÉØ„Ç§„É§„Éº ËêΩ‰∏ã
;------------------------------------------------------------------------------;
[Statedef 4901]
type     = A
movetype = H
physics  = N
ctrl     = 0

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = SCA,AA,AP,AT
ignorehitpause = 1

;-------[ Anim ]-------;

[State 4900:            Anim]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 4901

;-------[ Movement ]-------;

[State 4900:            Fall]
type     = HitFallSet
trigger1 = Time = 0
value    = 1

[State 4900:            Bound]
type     = VelSet
trigger1 = Time = 0
x        = (0 - (Vel X / 6.0)) * (ifelse(FrontEdgeBodyDist < BackEdgeBodyDist, -1, 1))
y        = -1 * (const(movement.yaccel) * 20)

[State 4900:            Gravity]
type     = Gravity
trigger1 = Time > 0

;-------[ Effects ]-------;

[State 4900:            Bound Effect]
type     = PlaySnd
trigger1 = Time = 0
value    = F5, 4

[State 4900:            Bound Effect]
type     = Explod
trigger1 = Time = 1
anim     = F72
postype  = p1
pos      = 0, Const(size.mid.pos.y)
ontop    = 1
ownpal   = 1
facing   = -1

;-------[ Controls ]-------;

[State 4900:            Recover near ground]
type       = SelfState
triggerall = Time > 30
triggerall = Vel Y > 0
triggerall = Pos Y >= -20
triggerall = Alive
triggerall = CanRecover
trigger1   = command = "recovery"
value      = 5200

[State 4900:            Recover in mid air]
type       = SelfState
triggerall = Time > 30
triggerall = Vel Y > -1
triggerall = Alive
triggerall = CanRecover
trigger1   = command = "recovery"
value      = 5210

;-------[ States ]-------;

[State 4900:            Liedown]
type     = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 20
value    = 5100


;==============================================================================;
; P2 „ÉÅ„É£„Éº„É†„Éê„É¨„ÉÉ„Éà (ÈõªÊíÉ)
;==============================================================================;
;------------------------------------------------------------------------------;
; „Ç®„É≥„Éà„É™„Éù„Ç§„É≥„Éà
;------------------------------------------------------------------------------;
[Statedef 4910]
type     = A
movetype = H
physics  = N

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = SCA,AA,AP,AT
ignorehitpause = 1

;-------[ Anims ]-------;

[State 4910:            Anim, 1, Generic]
type     = ChangeAnim
trigger1 = Time = 0
trigger1 = SelfAnimExist(7696)
value    = 7696

[State 4910:            Anim, 2, Creators JAPAN 2]
type     = ChangeAnim
trigger1 = Time = 0
trigger1 = SelfAnimExist(9010)
value    = 9010

[State 4910:            Anim, 3, Default]
type     = ChangeAnim2
trigger1 = Time = 0
trigger1 = !SelfAnimExist(7969)
trigger1 = !SelfAnimExist(9010)
value    = 4910

;-------[ Effects ]-------;

[State 4910:            Palette, 1]
type       = PalFX
trigger1   = Anim = 4910
time       = 8
add        = 196, 196, 16
mul        = 224, 223, 16
sinadd     = 160, 160, 16, 8
persistent = 8

;-------[ Movement ]-------;

[State 4910:            Vel, 1]
type     = VelSet
trigger1 = Time = 0
x        = GetHitVar(xvel) * Facing
y        = GetHitVar(yvel)

[State 4910:            Vel, 2, Gravity]
type     = VelAdd
trigger1 = Time > 0
y        = GetHitVar(yaccel)

;-------[ States ]-------;

[State -2, RemoveExplod]
type = RemoveExplod
trigger1 = ishelper 
ignorehitpause = 1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

[State 4910:            Fall]
type     = ChangeState
triggerall = !ishelper
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value    = 4911

;------------------------------------------------------------------------------;
; ËêΩ‰∏ã
;------------------------------------------------------------------------------;
[Statedef 4911]
type     = S
movetype = H
physics  = S
velset   = 0,0

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = SCA,AA,AP,AT
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = SelfAnimExist(5300)
trigger1 = Anim = 4910
value = 5300

[State 0, ChangeAnim2]
type = ChangeAnim2
trigger1 = !SelfAnimExist(5300)
trigger1 = Anim = 4910
value = 930

[State 4910:            Palette, 1]
type       = PalFX
trigger1   = Anim = 5300 || Anim = 930
trigger1   = time%8 = 0
time       = 8
add        = 196, 196, 16
mul        = 224, 223, 16
sinadd     = 160, 160, 16, 8

;-------[ Movement ]-------;

[State 0, PosSet]
type = PosSet
trigger1 = 1
y = 0
ignorehitpause = 1

;-------[ States ]-------;

[State 4911:            Liedown]
type     = SelfState
trigger1 = time > 180
trigger2 = !alive
value    = 5100

;------------------------------------------------------------------------------;
[Statedef 4912]
type     = A
movetype = H
physics  = N

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = SCA,AA,AP,AT
ignorehitpause = 1

;-------[ Anims ]-------;

[State 4910:            Anim, 1]
type     = ChangeAnim2
trigger1 = Time = 0
value    = 4910

;-------[ Effects ]-------;

[State 4910:            Palette, 1]
type       = PalFX
trigger1   = Anim = 4910
time       = 8
add        = 196, 196, 16
mul        = 224, 223, 16
sinadd     = 160, 160, 16, 8
persistent = 8

;-------[ Movement ]-------;

[State 4910:            Vel, 1]
type     = VelSet
trigger1 = Time = 0
x        = GetHitVar(xvel) * Facing
y        = GetHitVar(yvel)

[State 4910:            Vel, 2, Gravity]
type     = VelAdd
trigger1 = Time > 0
y        = GetHitVar(yaccel)

;-------[ States ]-------;

[State -2, RemoveExplod]
type = RemoveExplod
trigger1 = ishelper 
ignorehitpause = 1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

[State 4910:            Fall]
type     = ChangeState
triggerall = !ishelper
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value    = 4911

;------------------------------------------------------------------------------;
[Statedef 5410]
type     = A
movetype = H
physics  = N
juggle   = 1
ctrl     = 0
poweradd = 0
velset   = 0,0
sprpriority = 5

[State 856, ÉAÉjÉÅïœçX]
Type = ChangeAnim2
trigger1 = time = 0
value = 5410

[State 856, ë¨ìx]
type = VelSet
trigger1 = HitShakeOver
x = -1.5
y = 12

[State 815, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA

[State -2, RemoveExplod]
type = RemoveExplod
trigger1 = ishelper 
ignorehitpause = 1

[State -2, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

[State 856, ÉXÉeÅ[ÉgïœçX]
type = ChangeState
trigger1 = !ishelper
trigger1 = Vel Y > 0 && Pos Y > 0
value = 5412

[Statedef 5411]
type    = A
movetype= H
physics = N
ctrl = 0

[State 5410]
type = ChangeAnim2
trigger1 = Time >= 0
value = 5410
persistent = 1
ignorehitpause = 1
elem = 1

[State 5410]
type = Hitfallset
trigger1 = 1
value = 1

[State 5410]
type = velset
trigger1 = time = 0
x = 0
y = 0

[State 815, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA

[State -2, RemoveExplod]
type = RemoveExplod
trigger1 = ishelper 
ignorehitpause = 1

[State -2, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

[State 5410]
type = ChangeState
trigger1 = time > 8
value = 5412

[State 5410]
type = SelfState
trigger1 = alive = 0
value = 5000;5030

[Statedef 5412]
type    = A
movetype= H
physics = N

[State -2, HitBy]
type = HitBy
trigger1 = 1
value = SCA,AA,AP,AT
ignorehitpause = 1

[State -2, HitBy]
type = HitBy
trigger1 = 1
value2 = SCA,AA,AP,AT
ignorehitpause = 1

[State 5411]
type = PosAdd
trigger1 = Time = 0
y = Const(size.mid.pos.y)/2
persistent = 0

[State 5411]
type = Hitfallset
trigger1 = 1
value = 1

[State 5411]
type = ChangeAnim2
TriggerAll = Time = 0
;Trigger1 = !SelfAnimExist(5412)
Trigger1=!(Name="Eri_Hasumi"&&AuthorName="ZSM")
Trigger1=!(Name="Kaede_Hioh"&&AuthorName="ZSM")
Trigger1=!(Name="Lilith"&&AuthorName="ZSM")
Trigger1=!(Name="Yui_Kutuna"&&AuthorName="ZSM")
Trigger1=!(Name="Natalia Glinka"&&AuthorName="ZSM")
Trigger1=!(Name="Ayane_Ikuse"&&AuthorName="ZSM")
value = 5411

[State 5411]
type = ChangeAnim
TriggerAll = Time = 0
;Trigger1 = SelfAnimExist(5412)
Trigger1=Name="Eri_Hasumi"&&AuthorName="ZSM"
Trigger2=Name="Kaede_Hioh"&&AuthorName="ZSM"
Trigger3=Name="Lilith"&&AuthorName="ZSM"
Trigger4=Name="Yui_Kutuna"&&AuthorName="ZSM"
Trigger5=Name="Natalia Glinka"&&AuthorName="ZSM"
Trigger6=Name="Ayane_Ikuse"&&AuthorName="ZSM"
value = 5412

[State 5410]
type = velset
trigger1 = prevstateno = 5410
trigger1 = time = 1
x = -1.5
y = GetHitVar(yvel)

[State 5410]
type = velset
trigger1 = prevstateno != 5410
trigger1 = time = 1
x = -1.0
y = -16.0 * Enemy,const(size.yscale)

[State 5410]
type = VelAdd;Gravity
trigger1 = 1
y = 0.33

[State -2, RemoveExplod]
type = RemoveExplod
trigger1 = ishelper 
ignorehitpause = 1

[State -2, DestroySelf]
type = DestroySelf
trigger1 = ishelper
ignorehitpause = 1

[State 5411]
type = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 10
value = 5100

;==============================================================================;
; $Id$
;==============================================================================;
