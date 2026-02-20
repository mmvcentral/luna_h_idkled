; vim: set ts=4 sw=4 sts=4 expandtab: =========================================;
;                  [ ルナ・姫木 from ヴァンガードプリンセス ]                  ;
;==============================================================================;

;==============================================================================;
; 立ち通常攻撃
;==============================================================================;
;------------------------------------------------------------------------------;
; 立弱
;------------------------------------------------------------------------------;
[Statedef 200]
type        = S
movetype    = A
physics     = S
anim        = 200
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 200:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 6, 3

;-------[ Hit Defs ]-------;

[State 200:             Hit Def, 1]
type             = HitDef
trigger1         = AnimElem = 2
attr             = S, NA
hitflag          = MAF
guardflag        = L
animtype         = Light
priority         = 3, Hit
damage           = 25, 0
pausetime        = 9, 9
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -15, Floor(-25 * const(size.yscale))
hitsound         = S7, 3
guardsound       = S8, 1
ground.type      = Low
ground.slidetime = 13
ground.hittime   = 12
ground.velocity  = -15.0 * const(size.xscale), 0
guard.ctrltime   = 11
air.type         = Low
air.hittime      = 12
air.velocity     = -8.75 * const(size.xscale), -3.75 * const(size.yscale)
air.fall         = 1
fall.recover     = 1
fall.recovertime = 9
id               = 200
getpower         = 75, 35

;-------[ States ]-------;

[State 200:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1

;------------------------------------------------------------------------------;
; 立中
;------------------------------------------------------------------------------;
[Statedef 210]
type        = S
movetype    = A
physics     = S
anim        = 210
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 200:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 0, 201
channel  = 0

[State 200:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 6, 1

;-------[ Movement ]-------;

[State 200:         Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(2) >= 0
trigger1 = AnimElemTime(3) < 0
x        = 15 * const(size.xscale)

;-------[ Hit Defs ]-------;

[State 200:             Hit Def, 1]
type             = HitDef
trigger1         = AnimElem = 3
attr             = S, NA
hitflag          = MAF
guardflag        = HA
animtype         = Medium
priority         = 4, Hit
damage           = 50, 0
pausetime        = 10, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-200 * const(size.yscale))
hitsound         = S7, 1
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 19
ground.hittime   = 18
ground.velocity  = -20.0 * const(size.xscale), 0
guard.ctrltime   = 17
air.type         = High
air.hittime      = 18
air.velocity     = -11.25 * const(size.xscale), -5.0 * const(size.yscale)
air.fall         = 1
fall.recover     = 1
fall.recovertime = 15
id               = 210
getpower         = 110, 55

;-------[ States ]-------;

[State 200:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1

;------------------------------------------------------------------------------;
; 特殊立中
;------------------------------------------------------------------------------;
[Statedef 215]
type        = S
movetype    = A
physics     = S
anim        = 215
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 200:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = 9, 23

[State 200:         SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 7
value    = 6, 4

;-------[ Movement ]-------;

[State 200:         State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 4
statetype = A
movetype  = A
physics   = N

[State 200:         Pos, 1]
type     = PosAdd
trigger1 = AnimElem = 3
x        = Floor(-5 * const(size.xscale))

[State 200:         Vel, 1]
type     = VelSet
trigger1 = AnimElem = 4
x        = 10 * const(size.xscale)
y        = -12.5 * const(size.yscale)

[State 200:         Vel, 2, Gravity]
type     = Gravity
trigger1 = AnimElemTime(4) > 0

;-------[ Hit Defs ]-------;

[State 200:             Hit Def, 1]
type             = HitDef
trigger1         = AnimElem = 9
attr             = A, NA
hitflag          = MAF
guardflag        = HA
animtype         = Medium
priority         = 5, Hit
damage           = 80, 0
pausetime        = 10, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-160 * const(size.yscale))
hitsound         = S7, 4
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 19
ground.hittime   = 18
ground.velocity  = -22.5 * const(size.xscale), -16.0 * const(size.yscale)
guard.ctrltime   = 17
air.type         = High
air.hittime      = 18
air.velocity     = -6.25 * const(size.xscale), -16.0 * const(size.yscale)
air.fall         = 1
fall.recover     = 1
fall.recovertime = 25
id               = 215
getpower         = 110, 55

[State 1201]
Type = targetstate
Trigger1 = movehit
Trigger1 = p2moveType = H
Trigger1 = numtarget
Trigger1 = !Target,Ishelper
value = 5410
ignorehitpause = 1
persistent = 0

;-------[ States ]-------;

[State 200:         Standing]
type     = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value    = 216
ctrl     = 0

;------------------------------------------------------------------------------;
; 特殊立中 着地
;------------------------------------------------------------------------------;
[Statedef 216]
type        = S
movetype    = I
physics     = S
anim        = 216
ctrl        = 0
sprpriority = 1

;-------[ Movement ]-------;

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
value    = 9, 12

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

[State 200:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1

;------------------------------------------------------------------------------;
; 立強
;------------------------------------------------------------------------------;
[Statedef 220]
type        = S
movetype    = A
physics     = S
anim        = 220
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 200:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 0, 203
channel  = 0

[State 200:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 6, 5

[State 200:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 10
value    = 9, 12

;-------[ Movement ]-------;

;-------[ Hit Defs ]-------;

[State 200:             Hit Def, 1]
type             = HitDef
trigger1         = AnimElem = 4
attr             = S, NA
hitflag          = MAF
guardflag        = MA
animtype         = Hard
priority         = 7, Hit
damage           = 85, 0
pausetime        = 12, 12
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-180 * const(size.yscale))
hitsound         = S7, 5
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 23
ground.hittime   = 23
ground.velocity  = -27.5 * const(size.xscale), 0
guard.ctrltime   = 21
air.type         = High
air.hittime      = 23
air.velocity     = -11.25 * const(size.xscale), -8.75 * const(size.yscale)
air.fall         = 1
fall.recover     = 1
fall.recovertime = 35
id               = 220
getpower         = 150, 75

;-------[ States ]-------;

[State 200:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1


;==============================================================================;
; しゃがみ通常攻撃
;==============================================================================;
;------------------------------------------------------------------------------;
; 屈弱
;------------------------------------------------------------------------------;
[Statedef 400]
type        = C
movetype    = A
physics     = C
anim        = 400
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 400:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 6, 3

;-------[ Hit Defs ]-------;

[State 400:             Hit Def, 1]
type             = HitDef
trigger1         = AnimElem = 3
attr             = C, NA
hitflag          = MAF
guardflag        = L
animtype         = Light
priority         = 3, Hit
damage           = 25, 0
pausetime        = 8, 8
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-65 * const(size.yscale))
hitsound         = S7, 3
guardsound       = S8, 1
ground.type      = Low
ground.slidetime = 13
ground.hittime   = 12
ground.velocity  = -10.0 * const(size.xscale), 0
guard.ctrltime   = 11
air.type         = Low
air.hittime      = 12
air.velocity     = -5.0 * const(size.yscale), -3.75 * const(size.yscale)
air.fall         = 1
fall.recover     = 1
fall.recovertime = 10
id               = 400
getpower         = 75, 35

;-------[ States ]-------;

[State 400:         Crouching]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 11
ctrl     = 1

;------------------------------------------------------------------------------;
; 屈中
;------------------------------------------------------------------------------;
[Statedef 410]
type        = C
movetype    = A
physics     = C
anim        = 410
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 400:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 0, 200
channel  = 0

[State 400:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 6, 4

[State 400:         SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 9, 7

;-------[ Movement ]-------;

[State 400:         Vel, 1]
type     = VelSet
trigger1 = AnimElem = 3
x        = 10.0 * const(size.xscale)

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = AnimElem = 3
anim        = 6202
id          = 6202
postype     = p1
pos         = Floor(70 * const(size.xscale)), 0
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 2

;-------[ Hit Defs ]-------;

[State 400:             Hit Def, 1]
type             = HitDef
trigger1         = AnimElem = 3
attr             = C, NA
hitflag          = MAF
guardflag        = L
animtype         = Medium
priority         = 4, Hit
damage           = 40, 0
pausetime        = 10, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-10 * const(size.yscale))
hitsound         = S7, 4
guardsound       = S8, 1
ground.type      = Low
ground.slidetime = 18
ground.hittime   = 17
ground.velocity  = -17.5 * const(size.xscale), 0
guard.ctrltime   = 16
air.type         = Low
air.hittime      = 17
air.velocity     = -10.0 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 1
fall.recovertime = 20
id               = 410
getpower         = 110, 55

;-------[ States ]-------;

[State 400:         Crouching]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 11
ctrl     = 1

;------------------------------------------------------------------------------;
; 屈強
;------------------------------------------------------------------------------;
[Statedef 420]
type        = C
movetype    = A
physics     = C
anim        = 420
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 400:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 0, 201
channel  = 0

[State 400:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 6, 5

;-------[ Movement ]-------;

;-------[ Hit Defs ]-------;

[State 400:             Hit Def, 1]
type                     = HitDef
trigger1                 = AnimElem = 5
attr                     = C, NA
hitflag                  = MAF
guardflag                = L
animtype                 = Hard
priority                 = 7, Hit
damage                   = 60, 0
pausetime                = 12, 12
sparkno                  = S6000 + Random % 8
guard.sparkno            = S6060
sparkxy                  = -20, Floor(-15 * const(size.yscale))
hitsound                 = S7, 5
guardsound               = S8, 1
ground.type              = Trip
ground.slidetime         = 22
ground.hittime           = 21
ground.velocity          = -5.0 * const(size.xscale), -11.25 * const(size.yscale)
ground.cornerpush.veloff = -12
guard.ctrltime           = 20
air.type                 = Trip
air.hittime              = 21
air.velocity             = -2.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall                 = 1
fall                     = 1
fall.recover             = 0
id                       = 420
getpower                 = 150, 75

;-------[ States ]-------;

[State 400:         Crouching]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 11
ctrl     = 1


;==============================================================================;
; 空中通常攻撃
;==============================================================================;
;------------------------------------------------------------------------------;
; 空弱
;------------------------------------------------------------------------------;
[Statedef 600]
type        = A
movetype    = A
physics     = A
anim        = 600
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 600:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 6, 3

;-------[ Hit Defs ]-------;

[State 600:             Hit Def, 1]
type             = HitDef
triggerall       = MoveContact = 0
trigger1         = AnimElemTime(2) >= 0
trigger1         = AnimElemTime(7) < 0
attr             = A, NA
hitflag          = MAF
guardflag        = HA
animtype         = Light
priority         = 3, Hit
damage           = 25, 0
pausetime        = 8, 8
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -15, Floor(-220 * const(size.yscale))
hitsound         = S7, 3
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 15
ground.hittime   = 14
ground.velocity  = -16.25 * const(size.xscale), 0
guard.ctrltime   = 13
air.type         = High
air.hittime      = 14
air.velocity     = -8.75 * const(size.xscale), -3.75 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 600
getpower         = 75, 35

;-------[ States ]-------;

[State 600:         Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 51
ctrl     = 1

;------------------------------------------------------------------------------;
; 空中
;------------------------------------------------------------------------------;
[Statedef 610]
type        = A
movetype    = A
physics     = A
anim        = 610
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 600:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 0, 204
channel  = 0

[State 600:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
trigger2 = AnimElem = 6
value    = 6, 4

;-------[ Hit Defs ]-------;

[State 600:             Hit Def, 1]
type             = HitDef
trigger1         = AnimElem = 2
attr             = A, NA
hitflag          = HAF
guardflag        = HA
animtype         = Medium
priority         = 4, Hit
damage           = 40, 0
pausetime        = 9, 9
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -15, Floor(-300 * const(size.yscale))
hitsound         = S7, 4
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 18
ground.hittime   = 17
ground.velocity  = -13.75 * const(size.xscale), 0
guard.ctrltime   = 16
air.type         = High
air.hittime      = 17
air.velocity     = -5.0 * const(size.xscale), -11.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 610
getpower         = 110, 55

[State 600:             Hit Def, 2]
type             = HitDef
trigger1         = AnimElem = 7
attr             = A, NA
hitflag          = HAF
guardflag        = HA
animtype         = Medium
priority         = 4, Hit
damage           = 50, 0
pausetime        = 10, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -15, Floor(-280 * const(size.yscale))
hitsound         = S7, 4
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 18
ground.hittime   = 17
ground.velocity  = -18.75 * const(size.xscale), 0
guard.ctrltime   = 16
air.type         = High
air.hittime      = 17
air.velocity     = -10.0 * const(size.xscale), -11.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 611
getpower         = 110, 55

;-------[ States ]-------;

[State 600:         Fall]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 51
ctrl     = 1

;------------------------------------------------------------------------------;
; 空強
;------------------------------------------------------------------------------;
[Statedef 620]
type        = A
movetype    = A
physics     = A
anim        = 620
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 600:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = 0, 206
channel  = 0

[State 600:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 6
value    = 6, 2

;-------[ Movement ]-------;

[State 600:         State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 3
statetype = A
movetype  = A
physics   = N

[State 600:         Vel, 1, Gravity]
type     = Gravity
trigger1 = AnimElemTime(3) >= 0

;-------[ Hit Defs ]-------;

[State 600:             Hit Def, 1]
type             = HitDef
trigger1         = AnimElem = 7
attr             = A, NA
hitflag          = MAF
guardflag        = HA
animtype         = Hard
priority         = 7, Hit
damage           = 80, 0
pausetime        = 11, 11
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -15, Floor(-135 * const(size.yscale))
hitsound         = S7, 2
guardsound       = S8, 1
ground.type      = Low
ground.slidetime = 21
ground.hittime   = 20
ground.velocity  = -21.25 * const(size.xscale), 0
guard.ctrltime   = 19
air.type         = Low
air.hittime      = 20
air.velocity     = -7.5 * const(size.xscale), -3.75 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 620
getpower         = 150, 75

;-------[ States ]-------;

[State 600:         Landing, 1]
type       = ChangeState
triggerall = AnimElemTime(3) >= 0
triggerall = AnimElemTime(10) < 0
trigger1   = Vel Y > 0
trigger1   = Pos Y >= Floor(140 * const(size.yscale))
value      = 52
ctrl       = 0

[State 600:         Landing, 2]
type       = ChangeState
triggerall = AnimElemTime(10) >= 0
triggerall = AnimElemTime(12) < 0
trigger1   = Vel Y > 0
trigger1   = Pos Y >= Floor(72 * const(size.yscale))
value      = 52
ctrl       = 0

[State 600:         Landing, 3]
type       = ChangeState
triggerall = AnimElemTime(12) >= 0
trigger1   = Vel Y > 0
trigger1   = Pos Y >= Floor(10 * const(size.yscale))
value      = 52
ctrl       = 0

[State 600:         Falling]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 51
ctrl     = 1


;==============================================================================;
; $Id$
;==============================================================================;
