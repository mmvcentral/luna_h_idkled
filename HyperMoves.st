; vim: set ts=4 sw=4 sts=4 expandtab: =========================================;
;                  [ ルナ・姫木 from ヴァンガードプリンセス ]                  ;
;==============================================================================;

;==============================================================================;
; ターミナル・エミッション
;==============================================================================;
;------------------------------------------------------------------------------;
; ターミナルエミッション 発動
;------------------------------------------------------------------------------;
[Statedef 2000]
type        = S
movetype    = I
physics     = N
anim        = 2000
ctrl        = 0
velset      = 0, 0
facep2      = 1
sprpriority = 1

[State 0, VarAdd]
type = VarAdd
trigger1 = var(36) >= 10
trigger1 = fvar(38) < 1
trigger1 = time = 0
v = 36
value = -5

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno < 7
value = ,AP
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 7
value = SCA
ignorehitpause = 1

;-------[ Hyper Effects ]-------;

[State 2000:            Hyper Effect]
type          = Helper
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Hyper Effect"
stateno       = 6550
id            = 6502
postype       = p1
pos           = Floor(34 * const(size.xscale)), Floor(-186 * const(size.yscale))
ownpal        = 0
keyctrl       = 0
size.xscale   = 2.0 * const(size.xscale)
size.yscale   = 2.0 * const(size.yscale)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Hyper Cut-In]
type          = Helper
triggerall    = var(9) > 1
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Hyper Cut-In"
stateno       = 6900
id            = 6900
postype       = p1
pos           = 0, 0
ownpal        = 1
size.xscale   = sysfvar(3)
size.yscale   = sysfvar(3)
keyctrl       = 0
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Super Pause]
type     = SuperPause
trigger1 = AnimElem = 1
time     = 48
movetime = 48
anim     = -1
sound    = -1
darken   = 0
p2defmul = fvar(39)
poweradd = -1000

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
length      = 25
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 2000:            After Image Time]
type     = AfterImageTime
trigger1 = 1
time     = 2

;-------[ Sounds ]-------;

[State 2000:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 0, 2000
channel  = 0

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElemTime(3) = 0
value    = 9, 23

[State 901:         Light]
type          = Helper
triggerall    = palno >= 7
triggerall    = !NumHelper(7710)
trigger1      = AnimElemTime(3) > 0
trigger1      = MoveContact = 1
stateno       = 7710
id            = 7710
postype       = p1
pos           = Floor(60 * const(size.xscale)), Floor(-150 * const(size.yscale))
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
ownpal        = 1
supermovetime = 30
pausemovetime = 30
ignorehitpause = 1

[State -2, ��Ĺ���1]
type = ReversalDef
triggerall = palno >= 7
trigger1 = AnimElemTime(3) > 0
reversal.attr = SCA, AA,AT
pausetime = 8,8
hitsound = S10,5
sparkno = -1
sparkxy = -1
numhits = 0

[State -2, TargetState]
type = TargetState
trigger1 = palno >= 11
trigger1 = MoveContact = 1
value = 930
ignorehitpause = 1

[State 901:         Power Add]
type     = PowerAdd
triggerall = palno >= 7
trigger1 = MoveContact = 1
trigger1 = AnimElemTime(3) > 0
value    = Ceil(PowerMax * 0.01)
ignorehitpause = 1

;-------[ Movement ]-------;

[State 2000:            Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(3) = 0
x        = 80.0 * const(size.xscale)

[State 2000:            Spr Priority]
type     = SprPriority
trigger1 = AnimElemTime(3) = 0
value    = -1

[State 2000:            Screen]
type       = ScreenBound
trigger1   = AnimElemTime(3) > 0
value      = 1
movecamera = 0, 1

;-------[ States ]-------;

[State 2000:            State, 1, Attack]
type       = ChangeState
triggerall = AnimElemTime(3) > 0
trigger1   = FrontEdgeDist <= Floor(Abs(const(size.ground.front)))
trigger2   = P2Dist X < 0
value      = 2001

;------------------------------------------------------------------------------;
; ターミナルエミッション 攻撃
;------------------------------------------------------------------------------;
[Statedef 2001]
type     = S
movetype = A
physics  = N
anim     = 2001
ctrl     = 0

[State 0, VarAdd]
type = VarAdd
triggerall = fvar(35) < ifelse(palno=12,3,5)
triggerall = fvar(30) = 0
trigger1 = palno < 7
trigger1 = projhittime(7105) >= 1
trigger2 = palno = [7,10]
trigger2 = projcontacttime(7105) >= 1
trigger3 = palno >= 11
fv = 35
value = 1
ignorehitpause = 1
persistent = 0

[State 0, VarSet]
type = VarSet
triggerall = fvar(30) = 0
trigger1 = palno < 7
trigger1 = projhittime(7105) >= 1
trigger2 = palno = [7,10]
trigger2 = projcontacttime(7105) >= 1
trigger3 = palno >= 11
fv = 30
value = 1
ignorehitpause = 1
persistent = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,11]
value = ,AP
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 2001:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 0, 2001
channel  = 0

[State 1200:            SE, 1, Fire]
type     = PlaySnd
trigger1 = AnimElemTime(2) = 0
trigger2 = AnimElemTime(3) = 0
trigger3 = AnimElemTime(4) = 0
trigger4 = AnimElemTime(5) = 0
trigger5 = AnimElemTime(6) = 0
trigger6 = AnimElemTime(7) = 0
trigger7 = AnimElemTime(8) = 0
value    = 3, 14
channel  = 3
volume   = 255

[State 1200:            SE, 1, Fire]
type     = PlaySnd
trigger1 = AnimElemTime(2) = 0
trigger2 = AnimElemTime(3) = 0
trigger3 = AnimElemTime(4) = 0
trigger4 = AnimElemTime(5) = 0
trigger5 = AnimElemTime(6) = 0
trigger6 = AnimElemTime(7) = 0
trigger7 = AnimElemTime(8) = 0
value    = 3, 10
channel  = 4
volume   = 255

;-------[ Movement ]-------;

[State 2001:            Dist, 1]
type     = AttackDist
trigger1 = AnimElemTime(11) < 0
value    = Floor(sysfvar(0))

[State 2001:            Vel, 1]
type     = VelMul
trigger1 = AnimElemTime(11) < 0
x        = 0.75

[State 2001:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 11
statetype = S
movetype  = I
physics   = S

[State 2001:            Turn, 1]
type     = Turn
trigger1 = AnimElem = 11

;-------[ Effects ]-------;

[State 2000:            Fire, 1]
type        = Explod
trigger1    = AnimElemTime(2) = 2
trigger2    = AnimElemTime(4) = 2
trigger3    = AnimElemTime(6) = 2
trigger4    = AnimElemTime(8) = 2
anim        = 7033
id          = 7033
postype     = p1
pos         = Floor(-25 * const(size.xscale)), Floor(-205 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 2000:            Fire, 2]
type        = Explod
trigger1    = AnimElemTime(3) = 2
trigger2    = AnimElemTime(5) = 2
trigger3    = AnimElemTime(7) = 2
anim        = 7030
id          = 7030
postype     = p1
pos         = Floor(38 * const(size.xscale)), Floor(-152 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1100:            Drop Guns, 1]
type        = Explod
trigger1    = AnimElem = 13
anim        = 7002
id          = 7002
postype     = p1
pos         = Floor(86 * const(size.xscale)), Floor(-218 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 1
vel         = 3.75 * const(size.xscale), -5.0 * const(size.yscale)
accel       = 0, const(movement.yaccel)

[State 1100:            Drop Guns, 2]
type        = Explod
trigger1    = AnimElem = 13
anim        = 7004
id          = 7004
postype     = p1
pos         = Floor(-82 * const(size.xscale)), Floor(-228 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 1
vel         = -3.75 * const(size.xscale), -5.0 * const(size.yscale)
accel       = 0, const(movement.yaccel)

;-------[ Hit Defs ]-------;

[State 1300:            Projectile, 1]
type             = Projectile
trigger1         = AnimElemTime(2) = 0
trigger2         = AnimElemTime(4) = 0
trigger3         = AnimElemTime(6) = 0
projid           = 7105
projanim         = 7105
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 0
projremovetime   = 12
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(144 * const(size.xscale)), Floor(-180 * const(size.yscale))
velocity         = Floor(-144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, HP
hitflag          = MAFDP
guardflag        = M
animtype         = Hard
priority         = 6, Hit
damage           = 60, 7
pausetime        = 0, 8
sparkno          = S6020 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 2
guardsound       = S8, 1
ground.type      = Low
ground.hittime   = 21
ground.slidetime = 20
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 19
guard.dist       = Floor(sysfvar(0))
air.hittime      = 20
air.velocity     = -12.5 * const(size.xscale), -3.75 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 2000
getpower         = 0, 0

[State 1300:            Projectile, 2]
type             = Projectile
trigger1         = AnimElemTime(3) = 0
trigger2         = AnimElemTime(5) = 0
trigger3         = AnimElemTime(7) = 0
projid           = 7105
projanim         = 7105
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 0
projremovetime   = 12
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(144 * const(size.xscale)), Floor(-150 * const(size.yscale))
velocity         = Floor(-144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, HP
hitflag          = MAFDP
guardflag        = M
animtype         = Hard
priority         = 6, Hit
damage           = 60, 7
pausetime        = 0, 8
sparkno          = S6020 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 2
guardsound       = S8, 1
ground.type      = Low
ground.hittime   = 21
ground.slidetime = 20
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 19
guard.dist       = Floor(sysfvar(0))
air.hittime      = 20
air.velocity     = -12.5 * const(size.xscale), -3.75 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 2000
getpower         = 0, 0

[State 1300:            Projectile, 3]
type             = Projectile
trigger1         = AnimElemTime(8) = 0
projid           = 7105
projanim         = 7105
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 0
projremovetime   = 12
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(144 * const(size.xscale)), Floor(-180 * const(size.yscale))
velocity         = Floor(-144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, HP
hitflag          = MAFDP
guardflag        = M
animtype         = Up
priority         = 6, Hit
damage           = 60, 7
pausetime        = 0, 8
sparkno          = S6020 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 2
guardsound       = S8, 1
ground.type      = Low
ground.hittime   = 21
ground.slidetime = 20
ground.velocity  = -7.5 * const(size.xscale), -20.0 * const(size.yscale)
guard.ctrltime   = 19
guard.dist       = Floor(sysfvar(0))
air.hittime      = 20
air.velocity     = -12.5 * const(size.xscale), -8.75 * const(size.yscale)
air.fall         = 1
fall             = 1
fall.recover     = 0
id               = 2000
getpower         = 0, 0

[State 901:         Light]
type          = Helper
triggerall    = palno = 12
triggerall    = !NumHelper(7710)
trigger1      = AnimElemTime(11) < 0
trigger1      = MoveContact = 1
stateno       = 7710
id            = 7710
postype       = p1
pos           = Floor(60 * const(size.xscale)), Floor(-150 * const(size.yscale))
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
ownpal        = 1
supermovetime = 30
pausemovetime = 30
ignorehitpause = 1

[State -2, ��Ĺ���1]
type = ReversalDef
triggerall = palno >= 11
trigger1 = AnimElemTime(11) < 0
reversal.attr = SCA, AA,AT
pausetime = 8,8
hitsound = S10,5
sparkno = -1
sparkxy = -1
numhits = 0
;p2stateno = 930

[State 0, TargetState]
type = TargetState
trigger1 = palno = 12
trigger1 = MoveContact = 1
trigger1 = EnemyNear(Var(58)),MoveType != H
value = 930
ignorehitpause = 1

[State 901:         Power Add]
type     = PowerAdd
triggerall = palno = 12
trigger1 = MoveContact = 1
trigger1 = AnimElemTime(11) < 0
value    = Ceil(PowerMax * 0.01)
ignorehitpause = 1

;-------[ States ]-------;

[State 2001:            Reload]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1000
ctrl     = 0

;==============================================================================;
; ガンポートロア
;==============================================================================;
;------------------------------------------------------------------------------;
; ガンポートロア (通常)
;------------------------------------------------------------------------------;
[Statedef 2100]
type        = S
movetype    = A
physics     = S
anim        = ifelse(palno>=7,1101,1100)
ctrl        = 0
velset      = 0,0
facep2      = 1
sprpriority = 1

[State 0, VarAdd]
type = VarAdd
trigger1 = var(36) >= 10
trigger1 = fvar(38) < 1
trigger1 = time = 0
v = 36
value = -5

[State 0, VarAdd]
type = VarAdd
triggerall = fvar(35) < ifelse(palno=12,3,5)
triggerall = fvar(31) = 0
trigger1 = palno < 7
trigger1 = MoveHit
trigger2 = palno = [7,10]
trigger2 = MoveContact
trigger3 = palno >= 11
fv = 35
value = 1
ignorehitpause = 1
persistent = 0

[State 0, VarSet]
type = VarSet
triggerall = fvar(31) = 0
trigger1 = palno < 7
trigger1 = MoveHit
trigger2 = palno = [7,10]
trigger2 = MoveContact
trigger3 = palno >= 11
fv = 31
value = 1
ignorehitpause = 1
persistent = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno < 7
trigger1 = AnimElemTime(9) < 0
value = SCA
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 7
value = SCA
ignorehitpause = 1

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
length      = 25
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 2000:            After Image Time]
type     = AfterImageTime
trigger1 = 1
time     = 2

;-------[ Sounds ]-------;

[State 1100:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 0, 1000
channel  = 0

[State 1100:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 6
value    = 3, 66

[State 1100:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 6, 7

;-------[ Effects ]-------;

[State 1100:            Drop Guns, 1]
type        = Explod
trigger1    = AnimElem = 3
anim        = 7002
id          = 7002
postype     = p1
pos         = Floor(86 * const(size.xscale)), Floor(-218 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 1
vel         = 1.5, -2
accel       = 0, const(movement.yaccel)

[State 1100:            Drop Guns, 2]
type        = Explod
trigger1    = AnimElem = 3
anim        = 7004
id          = 7004
postype     = p1
pos         = Floor(-82 * const(size.xscale)), Floor(-228 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 1
vel         = -1.5, -2
accel       = 0, const(movement.yaccel)

[State 901:         Light]
type          = Helper
triggerall    = MoveContact = 1
triggerall    = !NumHelper(7710)
trigger1      = AnimElemTime(8) < 0
trigger2      = AnimElemTime(9) > 0
stateno       = 7710
id            = 7710
postype       = p1
pos           = Floor(30 * const(size.xscale)), Floor(-180 * const(size.yscale))
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
ownpal        = 1
supermovetime = 30
pausemovetime = 30
ignorehitpause = 1

;-------[ Hit Defs ]-------;

[State 1100:            Hit Def, 1]
type                     = HitDef
triggerall               = !NumTarget(2100)
trigger1                 = AnimElemTime(8) > 0
trigger1                 = AnimElemTime(9) < 0
attr                     = S, SA
hitflag                  = MAFDP
guardflag                = L
animtype                 = Up
priority                 = 7, Hit
damage                   = 65, 15
pausetime                = 7, 7
sparkno                  = S6010 + Random % 8
guard.sparkno            = S6060
sparkxy                  = -15, Floor(-215 * const(size.yscale))
hitsound                 = S7, 2
guardsound               = S8, 1
ground.type              = High
ground.slidetime         = 23
ground.hittime           = 22
ground.velocity          = -3.75 * const(size.xscale), -17.5 * const(size.yscale)
ground.cornerpush.veloff = -16
guard.ctrltime           = 21
guard.velocity           = -8
air.type                 = High
air.hittime              = 22
air.velocity             = -3.75 * const(size.xscale), -12.5 * const(size.yscale)
air.fall                 = 1
fall                     = 1
fall.recover             = 0
id                       = 2100
getpower                 = 0,0

[State -2, ��Ĺ���1]
type = ReversalDef
triggerall = palno < 7
trigger1 = AnimElemTime(8) < 0
reversal.attr = SCA, AA
pausetime = 0,8
hitsound = S10,5
sparkno = -1
sparkxy = -1
numhits = 0

[State -2, ��Ĺ���1]
type = ReversalDef
triggerall = palno >= 7
trigger1 = AnimElemTime(8) < 0
trigger2 = AnimElemTime(9) > 0
reversal.attr = SCA, AA,AT,AP
pausetime = 0,8
hitsound = S10,5
sparkno = -1
sparkxy = -1
numhits = 0

[State 0, TargetState]
type = TargetState
triggerall = palno = 12
triggerall = EnemyNear,StateNo != 4910 && EnemyNear,StateNo != 4912
trigger1 = AnimElemTime(8) > 0
trigger1 = AnimElemTime(9) < 0
trigger1 = MoveHit = 1
trigger2 = AnimElemTime(8) < 0 || AnimElemTime(9) > 0
trigger2 = MoveContact = 1
value = ifelse(var(20),4910,4912)
ignorehitpause = 1

;-------[ Powers ]-------;

[State 901:         Power Add]
type     = PowerAdd
triggerall = MoveContact = 1
trigger1 = AnimElemTime(8) < 0
trigger2 = AnimElemTime(9) > 0
value    = Ceil(PowerMax * 0.01)
ignorehitpause = 1

;-------[ States ]-------;

[State 1100:            Fire]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 2105
ctrl     = 0

;------------------------------------------------------------------------------;
; ガンポートロア (Fire)
;------------------------------------------------------------------------------;
[Statedef 2105]
type        = S
movetype    = A
physics     = S
anim        = 1106
ctrl        = 0
sprpriority = 1

[State 0, VarAdd]
type = VarAdd
triggerall = fvar(35) < ifelse(palno=12,3,5)
triggerall = fvar(31) = 0
trigger1 = palno < 7
trigger1 = projhittime(2105) >= 1
trigger2 = palno = [7,10]
trigger2 = projcontacttime(2105) >= 1
trigger3 = palno >= 11
fv = 35
value = 1
ignorehitpause = 1
persistent = 0

[State 0, VarSet]
type = VarSet
triggerall = fvar(31) = 0
trigger1 = palno < 7
trigger1 = projhittime(2105) >= 1
trigger2 = palno = [7,10]
trigger2 = projcontacttime(2105) >= 1
trigger3 = palno >= 11
fv = 31
value = 1
ignorehitpause = 1
persistent = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 7
value = SCA
ignorehitpause = 1

;-------[ Hyper Effects ]-------;

[State 2000:            Hyper Effect]
type          = Helper
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Hyper Effect"
stateno       = 6550
id            = 6502
postype       = p1
pos           = 0, Floor(-170 * const(size.yscale))
ownpal        = 0
keyctrl       = 0
size.xscale   = 2.0 * const(size.xscale)
size.yscale   = 2.0 * const(size.yscale)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Hyper Cut-In]
type          = Helper
triggerall    = var(9) > 1
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Hyper Cut-In"
stateno       = 6900
id            = 6900
postype       = p1
pos           = 0, 0
ownpal        = 1
size.xscale   = sysfvar(3)
size.yscale   = sysfvar(3)
keyctrl       = 0
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Super Pause]
type     = SuperPause
trigger1 = AnimElem = 1
time     = 48
movetime = 10
anim     = -1
sound    = -1
darken   = 0
p2defmul = fvar(39)
poweradd = -1000

;-------[ Sounds ]-------;

[State 1100:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 3, 13

[State 1100:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 3, 15

;------[ Movement ]-------;

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, EnvShake]
type = EnvShake
trigger1 = time%10 = 0
trigger1 = AnimElemTime(2) >= 0
trigger1 = AnimElemTime(2) < 60
trigger2 = AnimElemTime(2) = 0
time = 10
ampl = 12
ignorehitpause = 1

[State 1105:            Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(2) >= 0
trigger1 = AnimElemTime(2) <= 60
x        = -3.5 * const(size.xscale)

[State 1105:            AttackDist, 1]
type     = AttackDist
trigger1 = AnimElemTime(3) < 0
value    = Floor(4 * sysfvar(0))

[State 1105:            AttackDist, 2]
type     = AttackDist
trigger1 = AnimElemTime(3) >= 0
value    = 0

;------[ Effects ]-------;

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = time%14 = 0
trigger1    = AnimElemTime(2) > 0
trigger1    = AnimElemTime(2) < 60
trigger2    = AnimElemTime(2) = 0
anim        = 6202
id          = 6202
postype     = p1
pos         = Floor(-40 * const(size.xscale)), 0
ownpal      = 1
facing      = -1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 2

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = time%14 = 0
trigger1    = AnimElemTime(2) > 0
trigger1    = AnimElemTime(2) < 60
trigger2    = AnimElemTime(2) = 0
anim        = 6202
id          = 6202
postype     = p1
pos         = Floor(120 * const(size.xscale)), 0
ownpal      = 1
facing      = -1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 2

[State 1105:            Fire]
type        = Explod
triggerall  = !NumExplod(7010)
trigger1    = AnimElemTime(2) >= 0
trigger1    = AnimElemTime(2) < 60
anim        = 7013
id          = 7010
postype     = p1
pos         = Floor(204 * const(size.xscale)), Floor(-158 * const(size.yscale))
ownpal      = 1
sprpriority = 5
bindtime    = -1
removeongethit = 1
scale       = const(size.xscale), const(size.yscale)

[State 1105:            Fire Spark]
type        = Explod
trigger1    = AnimElem = 2
anim        = 7012
id          = 7012
postype     = p1
pos         = Floor(0 * const(size.xscale)), Floor(0 * const(size.yscale))
ownpal      = 1
sprpriority = 3
scale       = const(size.xscale), const(size.yscale)
bindtime    = -1
removeongethit = 1

[State 1105:            Cartridge]
type        = Explod
trigger1    = AnimElem = 3
anim        = 7005
id          = 7005
postype     = p1
pos         = Floor(0 * const(size.xscale)), Floor(-158 * const(size.yscale))
ownpal      = 1
sprpriority = 3
vel         = -4, -5
scale       = const(size.xscale), const(size.yscale)
accel       = 0, const(movement.yaccel)

[State 1105:            Drop Gun]
type        = Helper
trigger1    = AnimElem = 6
helpertype  = Normal
name        = "Gun"
stateno     = 7000
id          = 7000
postype     = p1
pos         = Floor(9 * const(size.xscale)), Floor(-114 * const(size.yscale))
ownpal      = 1
sprpriority = 2
size.xscale = const(size.xscale)
size.yscale = const(size.yscale)

[State 901:         Light]
type          = Helper
triggerall    = palno >= 11
triggerall    = MoveContact = 1
triggerall    = !NumHelper(7710)
trigger1      = AnimElemTime(2) < 60
stateno       = 7710
id            = 7710
postype       = p1
pos           = Floor(30 * const(size.xscale)), Floor(-170 * const(size.yscale))
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
ownpal        = 1
supermovetime = 30
pausemovetime = 30
ignorehitpause = 1

;------[ Hit Defs ]-------;

[State 1105:            Projectile, 1]
type              = Projectile
triggerall        = time%3 = 0
trigger1          = AnimElemTime(2) >= 0
trigger1          = AnimElemTime(2) < 60
projid            = 2105
projanim          = 7015
projremanim       = -1
projcancelanim    = -1
projhitanim       = -1
projremovetime    = 1
projremove        = 0
projhits          = 1
projpriority      = 999
offset            = Floor(204 * const(size.xscale)), Floor(-158 * const(size.yscale))
velocity          = 0, 0
animtype          = Hard
attr              = S, SP
damage            = 35, 6
hitflag           = MAFDP
guardflag         = M
pausetime         = 0, 8
sparkno           = S6010 + Random % 8
guard.sparkno     = S6061
sparkxy           = Ceil(P2Dist X - (204 * const(size.xscale))), 0
hitsound          = S7, 2
guardsound        = S6, 1
ground.type       = Low
ground.hittime    = 24
ground.slidetime  = 23
ground.velocity   = -30.0 * const(size.xscale), -5.0 * const(size.yscale)
guard.ctrltime    = 22
guard.dist        = Floor(4 * sysfvar(0))
guard.velocity    = -12.5 * const(size.xscale)
air.hittime       = 23
air.velocity      = -30.0 * const(size.xscale), -5.0 * const(size.yscale)
air.fall          = 1
airguard.velocity = -7.5 * const(size.xscale), -8.0 * const(size.yscale)
fall              = 1
fall.recover      = 0
p2stateno         = 4900
id                = 1105
getpower          = 0,0

[State -2, ��Ĺ���1]
type = ReversalDef
triggerall = palno >= 11
trigger1 = AnimElemTime(2) < 60
reversal.attr = SCA, AA,AT
pausetime = 8,8
hitsound = S10,5
sparkno = -1
sparkxy = -1
numhits = 0
;p2stateno = ifelse(var(20),4910,4912)

[State 0, TargetState]
type = TargetState
trigger1 = palno = 12
trigger1 = MoveContact = 1
trigger1 = EnemyNear(Var(58)),MoveType != H
value = ifelse(var(20),4910,4912)
ignorehitpause = 1

[State 901:         Power Add]
type     = PowerAdd
triggerall = palno >= 11
trigger1 = MoveContact = 1
trigger1 = AnimElemTime(2) < 60
value    = Ceil(PowerMax * 0.01)
ignorehitpause = 1

;------[ States ]-------;

[State 1105:            Reload]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1000
ctrl     = 0

;==============================================================================;
; ガンポートロア
;==============================================================================;
;------------------------------------------------------------------------------;
; ガンポートロア (通常)
;------------------------------------------------------------------------------;
[Statedef 2200]
type        = S
movetype    = A
physics     = S
anim        = ifelse(palno<7,2200,2202)
ctrl        = 0
velset      = 0,0
facep2      = 1
sprpriority = 1

[State 0, VarAdd]
type = VarAdd
trigger1 = var(36) >= 10
trigger1 = fvar(38) < 1
trigger1 = time = 0
v = 36
value = -5

[State 0, VarAdd]
type = VarAdd
triggerall = fvar(35) < ifelse(palno=12,3,5)
triggerall = fvar(32) = 0
trigger1 = palno < 7
trigger1 = MoveHit
trigger2 = palno = [7,10]
trigger2 = MoveContact
trigger3 = palno >= 11
fv = 35
value = 1
ignorehitpause = 1
persistent = 0

[State 0, VarSet]
type = VarSet
triggerall = fvar(32) = 0
trigger1 = palno < 7
trigger1 = MoveHit
trigger2 = palno = [7,10]
trigger2 = MoveContact
trigger3 = palno >= 11
fv = 32
value = 1
ignorehitpause = 1
persistent = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno < 7
trigger1 = AnimElemTime(6) < 0
value = SCA
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,11]
trigger1 = AnimElemTime(7) < 0
value = SCA
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = NumTarget(2200)
trigger1 = EnemyNear,StateNo != [120,159]
value = SCA
ignorehitpause = 1

;-------[ Hyper Effects ]-------;

[State 2000:            Hyper Effect]
type          = Helper
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Hyper Effect"
stateno       = 6550
id            = 6502
postype       = p1
pos           = Floor(34 * const(size.xscale)), Floor(-186 * const(size.yscale))
ownpal        = 0
keyctrl       = 0
size.xscale   = 2.0 * const(size.xscale)
size.yscale   = 2.0 * const(size.yscale)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Hyper Cut-In]
type          = Helper
triggerall    = var(9) > 1
trigger1      = AnimElem = 1
helpertype    = Normal
name          = "Hyper Cut-In"
stateno       = 6900
id            = 6900
postype       = p1
pos           = 0, 0
ownpal        = 1
size.xscale   = sysfvar(3)
size.yscale   = sysfvar(3)
keyctrl       = 0
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Super Pause]
type     = SuperPause
trigger1 = AnimElem = 1
time     = 48
movetime = 6
anim     = -1
sound    = -1
darken   = 0
p2defmul = fvar(39)
poweradd = -1000

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

;-------[ Sounds ]-------;

[State 600:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = 0, 204
channel  = 0

[State 600:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = 6, 5

[State 200:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 11
value    = 9, 12

;-------[ Movement ]-------;
[State 0, VelSet]
type = VelSet
trigger1 = AnimElem = 4
x = 40.0 * const(size.xscale)

[State 0, VelSet]
type = VelSet
trigger1 = MoveContact
x = 0

[State 200:             Hit Def, 1]
type             = HitDef
trigger1         = palno < 7
trigger1         = AnimElemTime(5) >= 0
trigger1         = AnimElemTime(6) < 0
attr             = S, HA
hitflag          = MAF
guardflag        = MA
animtype         = up
priority         = 7, Hit
damage           = 50, 6 * fvar(1)
fall.damage      = ceil(45 * fvar(1) * (EnemyNear,LifeMax * 0.001))
pausetime        = 8, 8+1*(palno=12)
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-260 * const(size.yscale))
hitsound         = S7, 5
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 19
ground.hittime   = 18
ground.velocity  = -20.0 * const(size.xscale), -25.0 * const(size.yscale)
guard.ctrltime   = 17
air.type         = High
air.hittime      = 18
air.velocity     = -11.25 * const(size.xscale), -20.0 * const(size.yscale)
fall             = 1
air.fall         = 1
fall.recover     = 0
id               = 2200
getpower         = 0,0
p2stateno        = 2250
p2facing         = 1

[State 200:             Hit Def, 1]
type             = HitDef
trigger1         = palno = [7,11]
trigger2         = palno = 12
trigger2         = time%2 = 0
attr             = S, HA
hitflag          = MAF
guardflag        = M
animtype         = up
priority         = 7, Hit
damage           = 50, (6 + 4*(palno=12)) * fvar(1)
fall.damage      = ceil(45 * fvar(1) * (EnemyNear,LifeMax * 0.001))
pausetime        = 8, 8+1*(palno=12)
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-260 * const(size.yscale))
hitsound         = S7, 5
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 19
ground.hittime   = 18
ground.velocity  = -20.0 * const(size.xscale), -25.0 * const(size.yscale)
guard.ctrltime   = 17
air.type         = High
air.hittime      = 18
air.velocity     = -11.25 * const(size.xscale), -20.0 * const(size.yscale)
fall             = 1
air.fall         = 1
fall.recover     = 0
id               = 2200
getpower         = 0,0
;p2stateno        = 2250
p2facing         = 1

[State 0, TargetState]
type = TargetState
trigger1 = palno >= 7
trigger1 = MoveHit = 1
value = 2250
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = NumTarget(2200)
trigger1 = EnemyNear,MoveType = H
trigger1 = EnemyNear,StateNo = 2250
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno = 12
trigger1 = time%2 = 1
reversal.attr = SCA,AA,AT
fall.damage = ceil(45 * fvar(1) * (EnemyNear,LifeMax * 0.001))
pausetime = 8, 8
hitsound = S7, 5
sparkno = S6000 + Random % 8
sparkxy = EnemyNear,Pos X, Floor(-60 * const(size.yscale))
p2stateno = 2250
p2facing = 1
ID = 2200

[State 0, ChangeState]
type = ChangeState
triggerall = AnimTime = 0
trigger1 = !NumTarget(2200)
trigger2 = NumTarget(2200)
trigger2 = EnemyNear,StateNo != 2250
trigger3 = NumTarget(2200)
trigger3 = !EnemyNear,alive
value = 0
ctrl = 1

[State 0, ChangeState]
type = ChangeState
triggerall = EnemyNear,alive
trigger1 = NumTarget(2200)
trigger1 = EnemyNear,MoveType = H
trigger1 = EnemyNear,StateNo = 2250
trigger1 = AnimTime = 0
value = 2201

;------------------------------------------------------------------------------;
[Statedef 2201]
type        = S
movetype    = A
physics     = S
anim        = 2201
ctrl        = 0
velset      = 0,0
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noBG
flag2 = noFG
flag3 = timerfreeze
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible
flag3 = noautoturn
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

[State 3210, 7]
type = Explod
trigger1 = gametime%5 = 1
anim = 2968+random%2
ID = 2200
postype = left
pos = 0,500
sprpriority = 3
random = 640,480
scale = 0.5,0.5
vel = 0,-25
ignorehitpause = 1
bindtime = 1
ownpal = 1
removetime = 30
ignorehitpause = 1

[State 3210, 7]
type = Explod
triggerall = time >= 1
trigger1 = gametime%5 = 1
anim = 2968+random%2
ID = 2200
postype = left
pos = 0,0
sprpriority = 3
random = 640,480
scale = 0.5,0.5
vel = 0,-25
ignorehitpause = 1
bindtime = 1
ownpal = 1
removetime = 30
ignorehitpause = 1

[State -2:          lose Character 2]
type        = Helper
trigger1    = time = 1
helpertype  = Normal
stateno     = 2210
id          = 2200
postype     = p2
pos         = Floor(-260 * sysfvar(3)), 0
ownpal      = 1
size.xscale = const(size.xscale)
size.yscale = const(size.yscale)

[State -2:          lose Character 2]
type        = Helper
trigger1    = time = 1
helpertype  = Normal
stateno     = 2210
id          = 2210
postype     = p2
pos         = Floor(260 * sysfvar(3)), 0
ownpal      = 1
facing      = -1
size.xscale = const(size.xscale)
size.yscale = const(size.yscale)

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno = 12
reversal.attr = SCA
sparkno = -1
hitsound = -1
numhits = 0
ID = 2200

[State 0, TargetState]
type = TargetState
triggerall = palno = 12
triggerall = NumHelper(2200)
triggerall = Helper(2200),AnimElemTime(51) < 0
trigger1 = EnemyNear,MoveType != H
trigger2 = EnemyNear,StateNo != [2251,2253]
value = 2251

[State 0, TargetState]
type = TargetState
triggerall = palno = 12
triggerall = NumHelper(2200)
triggerall = Helper(2200),AnimElemTime(51) >= 0
trigger1 = EnemyNear,MoveType != H
trigger2 = EnemyNear,StateNo != [2251,2253]
value = 2253

[State 0, TargetState]
type = TargetState
trigger1 = time = 0
trigger2 = NumHelper(2200)
trigger2 = Helper(2200),AnimElem = 24
value = 2251

[State 0, TargetState]
type = TargetState
trigger1 = NumHelper(2200)
trigger1 = Helper(2200),AnimElem = 14
value = 2252

[State 0, TargetState]
type = TargetState
trigger1 = NumHelper(2200)
trigger1 = Helper(2200),AnimElem = 51
value = 2253

[State 0, TargetLifeAdd]
type = TargetLifeAdd
triggerall = NumHelper(2200)
trigger1   = Helper(2200),AnimElem = 6
trigger2   = Helper(2200),AnimElem = 8
trigger3   = Helper(2200),AnimElem = 10
trigger4   = Helper(2200),AnimElem = 12
trigger5   = Helper(2200),AnimElem = 25
trigger6   = Helper(2200),AnimElem = 27
trigger7   = Helper(2200),AnimElem = 29
trigger8   = Helper(2200),AnimElem = 31
trigger9   = Helper(2200),AnimElem = 37
trigger10  = Helper(2200),AnimElem = 39
trigger11  = Helper(2200),AnimElem = 41
trigger12  = Helper(2200),AnimElem = 43
trigger13  = Helper(2200),AnimElem = 14
value = ifelse((ceil(-21 * fvar(1) * (EnemyNear,LifeMax * 0.001))<=-1),ceil(-21 * fvar(1) * (EnemyNear,LifeMax * 0.001)),-1)
kill = 0
absolute = 1

[State 0, TargetLifeAdd]
type = TargetLifeAdd
triggerall = NumHelper(2200)
trigger1   = Helper(2200),AnimElem = 50
value = ifelse((ceil(-25 * fvar(1) * (EnemyNear,LifeMax * 0.001))<=-1),ceil(-25 * fvar(1) * (EnemyNear,LifeMax * 0.001)),-1)
kill = 1
absolute = 1

[State 0, ChangeState]
type = ChangeState
trigger1 = time > 155
trigger1 = !NumHelper(2200)
value = 2202

;------------------------------------------------------------------------------;
[Statedef 2202]
type        = A
movetype    = I
physics     = N
anim        = 51
ctrl        = 0
velset      = 0,EnemyNear,Vel Y * const(size.yscale)
sprpriority = 1

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = 1
id = 2200
ignorehitpause = 1

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
length      = 25
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 2000:            After Image Time]
type     = AfterImageTime
trigger1 = 1
time     = 2

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,0
ignorehitpause = 1

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
x = 0
y = -560 * const(size.yscale)

[State 0, Gravity]
type = Gravity
trigger1 = 1

[State 0, TargetState]
type = TargetState
trigger1 = time = 0
value = 2254

[State 0, TargetBind]
type = TargetBind
trigger1 = time = 0
pos = 30,0

[State 0, ChangeState]
type = ChangeState
trigger1 = time > 0
trigger1 = Pos Y >= 0 && Vel Y > 0
value = 52

;------------------------------------------------------------------------------;
; ガンポートロア (通常)
;------------------------------------------------------------------------------;
[Statedef 2210]
type        = A
movetype    = A
physics     = N
anim        = 2210
ctrl        = 0
velset      = 0,0
sprpriority = 1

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

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
length      = 25
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 2000:            After Image Time]
type     = AfterImageTime
trigger1 = 1
time     = 2

;-------[ Sounds ]-------;

[State 200:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 45
value    = 9, 23

[State 200:         SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 48
value    = 6, 4

[State 1350:            SE, 2, Jump 2]
type     = PlaySnd
trigger1 = AnimElem = 1
trigger2 = AnimElem = 14
trigger3 = AnimElem = 32
value    = 9, 24

[State 1350:            SE, 3, Fire]
type       = PlaySnd
trigger1   = AnimElem = 5
trigger2   = AnimElem = 7
trigger3   = AnimElem = 9
trigger4   = AnimElem = 11
trigger5   = AnimElem = 24
trigger6   = AnimElem = 26
trigger7   = AnimElem = 28
trigger8   = AnimElem = 30
trigger9   = AnimElem = 36
trigger10  = AnimElem = 38
trigger11  = AnimElem = 40
trigger12  = AnimElem = 42
value      = 3, 14
channel    = 3
volume     = 255

[State 1350:            SE, 3, Fire]
type       = PlaySnd
trigger1   = AnimElem = 5
trigger2   = AnimElem = 7
trigger3   = AnimElem = 9
trigger4   = AnimElem = 11
trigger5   = AnimElem = 24
trigger6   = AnimElem = 26
trigger7   = AnimElem = 28
trigger8   = AnimElem = 30
trigger9   = AnimElem = 36
trigger10  = AnimElem = 38
trigger11  = AnimElem = 40
trigger12  = AnimElem = 42
value      = 3, 10
volume     = 255

[State 1350:            SE, 3, Fire]
type       = PlaySnd
trigger1   = AnimElem = 6
trigger2   = AnimElem = 8
trigger3   = AnimElem = 10
trigger4   = AnimElem = 12
trigger5   = AnimElem = 25
trigger6   = AnimElem = 27
trigger7   = AnimElem = 29
trigger8   = AnimElem = 31
trigger9   = AnimElem = 37
trigger10  = AnimElem = 39
trigger11  = AnimElem = 41
trigger12  = AnimElem = 43
value      = 7, 1
volume     = 255

[State 1350:            SE, 3, Fire]
type       = PlaySnd
trigger1   = AnimElem = 14
value      = 7, 2
volume     = 255

[State 1350:            SE, 3, Fire]
type       = PlaySnd
trigger1   = AnimElem = 50
value      = 7, 4
volume     = 255

[State 1350:            Vel, 2, Jump 2]
type     = VelSet
trigger1 = AnimElem = 1
x        = 6.75 * const(size.xscale)
y        = 1.10 * const(velocity.airjump.y)

[State 1350:            Vel, 2, Jump 2]
type     = VelSet
trigger1 = AnimElemTime(13) >= 0
trigger1 = AnimElemTime(14) < 0
x        = 0
y        = 0

[State 1350:            Vel, 2, Jump 2]
type     = VelSet
trigger1 = AnimElem = 14
x        = -4.75 * const(size.xscale)
y        = 1.05 * const(velocity.airjump.y)

[State 1350:            Vel, 2, Jump 2]
type     = VelSet
trigger1 = AnimElem = 32
x        = 0
y        = 1.25 * const(velocity.airjump.y)

[State 200:         Vel, 1]
type     = VelSet
trigger1 = AnimElem = 45
x        = 10 * const(size.xscale)
y        = -12.5 * const(size.yscale)

[State 200:         Vel, 1]
type     = VelSet
trigger1 = AnimElem = 50
x        = 0
y        = 0

[State 200:         Vel, 1]
type     = VelSet
trigger1 = AnimElem = 51
x        = 2.5 * const(size.xscale)
y        = 0.5 * const(size.yscale)

[State 0, PosSet]
type = PosSet
trigger1 = AnimElem = 14
x        = ifelse(ishelper(2200),93,-93) * const(size.xscale) * Root,facing
y        = -215 * const(size.yscale)

[State 0, VelAdd]
type = Gravity
trigger1 = Vel Y != 0

;-------[ Effects ]-------;

[State 7022:            Palette]
type     = PalFX
trigger1 = ishelper(2200)
time     = 1
add      = 0, -128, 0

[State 1350:            Fire, 1]
type        = Explod
trigger1    = time = 0
trigger2    = AnimElem = 14
anim        = 7580
id          = 7580
postype     = p1
pos         = -30 * const(size.xscale), 0 * const(size.yscale)
ownpal      = 1
scale       = 1.5 * const(size.xscale), 1.5 * const(size.yscale)
facing      = ifelse(time=0,-1,1)
bindtime    = 1
sprpriority = 4

[State 1350:            Fire, 1]
type        = Explod
trigger1    = AnimElem = 32
anim        = 6200
id          = 6200
postype     = p1
pos         = 0,0
ownpal      = 1
scale       = 1.5 * const(size.xscale), 1.5 * const(size.yscale)
facing      = 1
bindtime    = 1
sprpriority = 4

[State 1350:            Fire, 1]
type        = Explod
trigger1    = AnimElem = 6
trigger2    = AnimElem = 10
trigger3    = AnimElem = 25
trigger4    = AnimElem = 29
trigger5    = AnimElem = 37
trigger6    = AnimElem = 41
anim        = 7032
id          = 7032
postype     = p1
pos         = Floor(130 * const(size.xscale)), Floor(-95 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = -1
bindtime    = 1
sprpriority = 4

[State 1350:            Fire, 2]
type        = Explod
trigger1    = AnimElem = 8
trigger2    = AnimElem = 12
trigger3    = AnimElem = 27
trigger4    = AnimElem = 31
trigger5    = AnimElem = 39
trigger6    = AnimElem = 43
anim        = 7032
id          = 7032
postype     = p1
pos         = Floor(80 * const(size.xscale)), Floor(-85 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = -1
bindtime    = 1
sprpriority = 4

[State 1350:            Fire, 2]
type        = Explod
trigger1    = AnimElem = 6
trigger2    = AnimElem = 8
trigger3    = AnimElem = 10
trigger4    = AnimElem = 12
trigger5    = AnimElem = 25
trigger6    = AnimElem = 27
trigger7    = AnimElem = 29
trigger8    = AnimElem = 31
trigger9    = AnimElem = 37
trigger10   = AnimElem = 39
trigger11   = AnimElem = 41
trigger12   = AnimElem = 43
anim        = 6010 + Random % 8
id          = 6010
postype     = p2
pos         = 0, Floor(-155 * const(size.yscale))
ownpal      = 1
bindtime    = 1
sprpriority = 5

[State 1350:            Fire, 2]
type        = Explod
trigger1    = AnimElem = 14
trigger2    = AnimElem = 50
anim        = 6000 + Random % 8
id          = 6000
postype     = p2
pos         = 0, Floor(-235 * const(size.yscale))
ownpal      = 1
bindtime    = 1
sprpriority = 5

[State 0, Trans]
type = Trans
trigger1 = ishelper(2210)
trigger1 = Root,var(8) > 51
trans = addalpha
alpha = 0,256
ignorehitpause = 1

[State 0, Trans]
type = Trans
trigger1 = ishelper(2210)
trigger1 = Root,var(8) = (0,51]
trans = addalpha
alpha = 256-var(8)*5,256
ignorehitpause = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = ishelper(2210)
trigger1 = Root,var(8) = 51
value = S0,7002
volume = 255

[State 20210:           Fire Dust]
type        = Explod
trigger1    = ishelper(2210)
trigger1    = Root,var(8) = (0,51]
trigger1    = time%10 = 0
anim        = 7022
id          = 7022
postype     = p1
pos         = 0, -170 * const(size.yscale)
bindtime    = -1
removetime  = -2
ownpal      = 0
sprpriority = 99
removeongethit = 1
scale       = 2.5*const(size.xscale), 2.5*const(size.yscale)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = AnimElemTime(55) >= 0
trigger1 = RootDist Y <= -620 * const(size.yscale)
ignorehitpause = 1

;==============================================================================;
; ガンポートロア
;==============================================================================;
;------------------------------------------------------------------------------;
; ガンポートロア (通常)
;------------------------------------------------------------------------------;
[Statedef 2300]
type        = S
movetype    = A
physics     = S
anim        = 2300
ctrl        = 0
velset      = 0,0
facep2      = 1
sprpriority = 1

[State 0, VarSet]
type = VarSet
trigger1 = time = 90
v = 8
value = 600

[State 0, VarAdd]
type = VarAdd
triggerall = fvar(35) < ifelse(palno=12,3,5)
triggerall = fvar(33) = 0
trigger1 = palno < 11
trigger1 = Var(8) > 0
trigger2 = palno >= 11
fv = 35
value = 1
ignorehitpause = 1
persistent = 0

[State 0, VarSet]
type = VarSet
triggerall = fvar(33) = 0
trigger1 = palno < 11
trigger1 = Var(8) > 0
trigger2 = palno >= 11
fv = 33
value = 1
ignorehitpause = 1
persistent = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno < 11
trigger1 = time >= 66
value = SCA
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 11
value = SCA
ignorehitpause = 1

;-------[ Hyper Effects ]-------;

[State 2000:            Hyper Effect]
type          = Helper
trigger1      = time = 19
helpertype    = Normal
name          = "Hyper Effect"
stateno       = 6550
id            = 6502
postype       = p1
pos           = 0, Floor(-186 * const(size.yscale))
ownpal        = 0
keyctrl       = 0
size.xscale   = 2.0 * const(size.xscale)
size.yscale   = 2.0 * const(size.yscale)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Hyper Cut-In]
type          = Helper
triggerall    = var(9) > 1
trigger1      = time = 19
helpertype    = Normal
name          = "Hyper Cut-In"
stateno       = 6900
id            = 6900
postype       = p1
pos           = 0, 0
ownpal        = 1
size.xscale   = sysfvar(3)
size.yscale   = sysfvar(3)
keyctrl       = 0
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Super Pause]
type     = SuperPause
trigger1 = time = 19
time     = 48
movetime = 48
anim     = -1
sound    = -1
darken   = 0
unhittable = 1
p2defmul = fvar(39)
poweradd = ifelse(palno=12,-1500,-3000)

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time >= 66
trigger1    = time%10 = 0
anim        = 7022
id          = 7022
postype     = p1
pos         = 0, -170 * const(size.yscale)
bindtime    = -1
removetime  = -2
ownpal      = 1
sprpriority = 99
removeongethit = 1
scale       = 2.5*const(size.xscale), 2.5*const(size.yscale)

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = time = 1
value    = 9, 23

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = time = 66
value    = 0, 1001
channel  = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 66
value = S3,75
volume = 255

[State 180:         Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(5) < 0
x        = -7.5 * const(size.xscale)

[State 180:         Vel, 2]
type     = VelSet
trigger1 = AnimElem = 7
x        = 0

[State 7001:            Trans]
type     = Trans
trigger1 = time >= 66
trans    = AddAlpha
alpha    = 256 - 10*(time-66), 256

[State 0, ChangeState]
type = ChangeState
trigger1 = time > 92
value = 0
ctrl = 1

;------------------------------------------------------------------------------;
[Statedef 2310]
type        = S
movetype    = A
physics     = S
anim        = 1500 + 10*(random%7)
ctrl        = 0
velset      = 0, 0
facep2      = 1
sprpriority = -99

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible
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

[State 20000:           Pos, 1]
type     = PosSet
trigger1 = 1
y        = 0
ignorehitpause = 1

[State 0, HitDef]
type = HitDef
trigger1 = 1
attr = ,NA
hitflag = P
hitsound = -1
sparkno = -1
priority = 1,Dodge
ground.type = none
air.type = none

;-------[ States ]-------;

[State 0, DestroySelf]
type = DestroySelf
trigger1 = AnimTime = 0
ignorehitpause = 1

;==============================================================================;
; ガンポートロア
;==============================================================================;
;------------------------------------------------------------------------------;
; ガンポートロア (通常)
;------------------------------------------------------------------------------;
[Statedef 2400]
type        = S
movetype    = A
physics     = S
anim        = 2300
ctrl        = 0
velset      = 0,0
facep2      = 1
sprpriority = 1

[State 0, VarSet]
type = VarSet
trigger1 = fvar(38) < 1
trigger1 = time = 0
v = 36
value = 0

[State 0, VarAdd]
type = VarAdd
trigger1 = time = 128
v = 27
value = ifelse(palno=12,-1,-3)

[State 0, VarAdd]
type = VarAdd
triggerall = fvar(35) < ifelse(palno=12,3,5)
triggerall = fvar(34) = 0
trigger1 = palno < 7
trigger1 = projhittime(2400) >= 1
trigger2 = palno = [7,10]
trigger2 = projcontacttime(2400) >= 1
trigger3 = palno >= 11
fv = 35
value = 1
ignorehitpause = 1
persistent = 0

[State 0, VarSet]
type = VarSet
triggerall = fvar(34) = 0
trigger1 = palno < 7
trigger1 = projhittime(2400) >= 1
trigger2 = palno = [7,10]
trigger2 = projcontacttime(2400) >= 1
trigger3 = palno >= 11
fv = 34
value = 1
ignorehitpause = 1
persistent = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 7
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = time >= 66
value = 0
ignorehitpause = 1

;-------[ Hyper Effects ]-------;

[State 2000:            Hyper Effect]
type          = Helper
trigger1      = time = 19
helpertype    = Normal
name          = "Hyper Effect"
stateno       = 6550
id            = 6502
postype       = p1
pos           = 0, Floor(-186 * const(size.yscale))
ownpal        = 0
keyctrl       = 0
size.xscale   = 2.0 * const(size.xscale)
size.yscale   = 2.0 * const(size.yscale)
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Hyper Cut-In]
type          = Helper
triggerall    = var(9) > 1
trigger1      = time = 19
helpertype    = Normal
name          = "Hyper Cut-In"
stateno       = 6900
id            = 6900
postype       = p1
pos           = 0, 0
ownpal        = 1
size.xscale   = sysfvar(3)
size.yscale   = sysfvar(3)
keyctrl       = 0
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Super Pause]
type     = SuperPause
trigger1 = time = 19
time     = 108
movetime = 108
anim     = -1
sound    = -1
darken   = 0
unhittable = 1
p2defmul = fvar(39)
poweradd = ifelse(palno=12,-1500,-3000)

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time = 66
anim        = 2410
id          = 2410
postype     = p1
pos         = 0, 0
bindtime    = -1
removetime  = -2
ownpal      = 0
sprpriority = 99
removeongethit = 1
pausemovetime = 2147483647
supermovetime = 2147483647
scale       = const(size.xscale), const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time = 66
anim        = 2410
id          = 2410
postype     = p1
pos         = 0, 0
bindtime    = -1
removetime  = -2
facing      = -1
ownpal      = 0
sprpriority = 99
removeongethit = 1
pausemovetime = 2147483647
supermovetime = 2147483647
scale       = const(size.xscale), const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time = 66
anim        = 2411
id          = 2411
postype     = p1
pos         = 0, 0
bindtime    = 1
removetime  = -2
facing      = -1
ownpal      = 0
sprpriority = 98
removeongethit = 1
pausemovetime = 2147483647
supermovetime = 2147483647
scale       = const(size.xscale), const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time > 127
trigger1    = time%60 = 0
anim        = 2412
id          = 2412
postype     = p1
pos         = 0, 0
bindtime    = -1
removetime  = -2
facing      = -1
ownpal      = 0
sprpriority = 98
removeongethit = 1
pausemovetime = 2147483647
supermovetime = 2147483647
scale       = const(size.xscale), 1.5 * const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time > 127
trigger1    = time%70 = 0
anim        = 2412
id          = 2412
postype     = p1
pos         = Floor(120 * const(size.xscale)), 0
bindtime    = -1
removetime  = -2
facing      = -1
ownpal      = 0
sprpriority = 98
removeongethit = 1
pausemovetime = 2147483647
supermovetime = 2147483647
scale       = const(size.xscale), 1.5 * const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time > 127
trigger1    = time%80 = 0
anim        = 2412
id          = 2412
postype     = p1
pos         = Floor(-120 * const(size.xscale)), 0
bindtime    = -1
removetime  = -2
facing      = -1
ownpal      = 0
sprpriority = 98
removeongethit = 1
pausemovetime = 2147483647
supermovetime = 2147483647
scale       = const(size.xscale), 1.5 * const(size.yscale)

[State 2000:            Shadow]
type          = Helper
trigger1      = time = 92
helpertype    = Normal
stateno       = 2410
id            = 2410
postype       = p1
pos           = 0, 0
ownpal        = 1
size.xscale   = sysfvar(3)
size.yscale   = sysfvar(3)
keyctrl       = 0
pausemovetime = 2147483647
supermovetime = 2147483647

[State 2000:            Phantom]
type          = Helper
trigger1      = time > 127
trigger1      = time%16 = 0
trigger2      = time = 128
helpertype    = Normal
stateno       = 2420
id            = 2420
postype       = p1
pos           = 0, 0
ownpal        = 1
facing        = ifelse(random<500,-1,1)
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
keyctrl       = 0

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = time = 1
value    = 9, 23

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = time = 66
value    = 0, 1001
channel  = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 66
value = S2400,0
volume = 255

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 92
value = S2400,1
channel = 13 
volume = 255
lowpriority = 1

[State 180:         Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(5) < 0
x        = -7.5 * const(size.xscale)

[State 180:         Vel, 2]
type     = VelSet
trigger1 = AnimElem = 7
x        = 0

[State 0, PosSet]
type = PosSet
trigger1 = time >= 92
x = 0
y = 0

[State 7001:            Trans]
type     = Trans
trigger1 = !var(8)
trigger1 = time >= 66
trans    = AddAlpha
alpha    = 256 - 10*(time-66), 256

[State 0, BGPalFX]
type = BGPalFX
trigger1 = time >= 66
time = 1
add = 0-((time-66)*8),0-((time-66)*8),0-((time-66)*8)
invertall = 1
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time >= 92
trigger1 = Anim != 2400
value = 2400
ignorehitpause = 1

[State 20210:           Fire Dust]
type        = Explod
trigger1    = ProjHitTime(2400) = 1
anim        = 6010 + Random % 8
id          = 2400
postype     = p2
pos         = Floor((-60 + random%121) * const(size.xscale)), Floor((-random%241) * const(size.xscale))
bindtime    = 1
removetime  = -2
ownpal      = 1
sprpriority = 99
scale       = 2.0 * const(size.xscale), 2.0 * const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = ProjHitTime(2400) = 4
anim        = 6010 + Random % 8
id          = 2400
postype     = p2
pos         = Floor((-60 + random%121) * const(size.xscale)), Floor((-random%241) * const(size.xscale))
bindtime    = 1
removetime  = -2
ownpal      = 1
sprpriority = 99
scale       = 2.0 * const(size.xscale), 2.0 * const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = ProjGuardedTime(2400) = 1
anim        = 6061
id          = 2400
postype     = p2
pos         = Floor((-60 + random%121) * const(size.xscale)), Floor((-random%241) * const(size.xscale))
bindtime    = 1
removetime  = -2
ownpal      = 1
sprpriority = 99
scale       = 2.0 * const(size.xscale), 2.0 * const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = ProjGuardedTime(2400) = 4
anim        = 6061
id          = 2400
postype     = p2
pos         = Floor((-60 + random%121) * const(size.xscale)), Floor((-random%241) * const(size.xscale))
bindtime    = 1
removetime  = -2
ownpal      = 1
sprpriority = 99
scale       = 2.0 * const(size.xscale), 2.0 * const(size.yscale)

[State 1500:            Projectile, 2]
type             = Projectile
trigger1         = time > 127
trigger1         = time%6 = 0
projid           = 2400
projanim         = 2400
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 0
projremovetime   = 5
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = 0,0
velocity         = 0, 0
attr             = A, HP
hitflag          = MAFDP
guardflag        = MA
animtype         = Hard
priority         = 7, Hit
damage           = 45, 5 * fvar(1)
pausetime        = 0, 16
sparkno          = -1
guard.sparkno    = -1
hitsound         = -1;S7, 1
guardsound       = -1;S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -12.5 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 2400
getpower         = 0,0

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno >= 11
reversal.attr = SCA,AA,AP,AT
pausetime = 0,10
sparkno = -1
hitsound = -1
numhits = 0
;p2stateno = 930

[State 0, TargetState]
type = TargetState
trigger1 = palno = 12
trigger1 = MoveContact = 1
trigger1 = EnemyNear(Var(58)),MoveType != H
value = 930
ignorehitpause = 1

[State 0, ChangeState]
type = ChangeState
trigger1 = time >= 367
value = 2401

;------------------------------------------------------------------------------;
[Statedef 2401]
type        = S
movetype    = A
physics     = S
anim        = 1520
ctrl        = 0
velset      = 0,0
facep2      = 1
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = Anim = 1520
trigger1 = AnimTime = 0
value = 1525

[State 0, VarAdd]
type = VarAdd
triggerall = fvar(35) < ifelse(palno=12,3,5)
triggerall = fvar(34) = 0
trigger1 = palno < 7
trigger1 = projhittime(2401) >= 1
trigger2 = palno = [7,10]
trigger2 = projcontacttime(2401) >= 1
trigger3 = palno >= 11
fv = 35
value = 1
ignorehitpause = 1
persistent = 0

[State 0, VarSet]
type = VarSet
triggerall = fvar(34) = 0
trigger1 = palno < 7
trigger1 = projhittime(2401) >= 1
trigger2 = palno = [7,10]
trigger2 = projcontacttime(2401) >= 1
trigger3 = palno >= 11
fv = 34
value = 1
ignorehitpause = 1
persistent = 0

;-------[ Sounds ]-------;

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = Anim = 1520
trigger1 = AnimElem = 3
value    = 0, 203
channel  = 0

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = Anim = 1520
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = Anim = 1520
trigger1 = AnimElem = 4
value    = 3, 11

[State 1200:            SE, 3, Fire]
type       = PlaySnd
trigger1   = Anim = 1520
trigger1   = AnimElemTime(4) = 0
value      = 3, 14
channel    = 3
volume     = 255

[State 1200:            SE, 3, Fire]
type       = PlaySnd
trigger1   = Anim = 1520
trigger1   = AnimElemTime(4) = 0
value      = 3, 10
volume     = 255

;-------[ Effects ]--------;

[State 1300:            Fire, 1]
type        = Explod
trigger1    = Anim = 1520
trigger1    = AnimElemTime(4) = 2
anim        = 7030
id          = 7030
postype     = p1
pos         = Floor(170 * const(size.xscale)), Floor(-255 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 2]
type        = Explod
trigger1    = Anim = 1520
trigger1    = AnimElemTime(4) = 2
anim        = 7030
id          = 7030
postype     = p1
pos         = Floor(-152 * const(size.xscale)), Floor(-242 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
facing      = -1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 1]
type        = Explod
trigger1    = Anim = 1520
trigger1    = AnimElemTime(4) = 2
anim        = 7036
id          = 7036
postype     = p1
pos         = Floor(170 * const(size.xscale)), Floor(-255 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 3

[State 1300:            Fire, 2]
type        = Explod
trigger1    = Anim = 1520
trigger1    = AnimElemTime(4) = 2
anim        = 7036
id          = 7036
postype     = p1
pos         = Floor(-152 * const(size.xscale)), Floor(-242 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
facing      = -1
bindtime    = 1
sprpriority = 3

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
length      = 25
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 0, Trans]
type = Trans
trigger1 = !var(8)
trigger1 = time <= 16
trans = addalpha
alpha = 256-(16-time)*16,256
ignorehitpause = 1

[State 0, BGPalFX]
type = BGPalFX
trigger1 = time <= 32
time = 1
add = -256+(time*8),-256+(time*8),-256+(time*8)
invertall = 1
ignorehitpause = 1

[State 901:         Light]
type          = Explod
trigger1      = projhittime(2401) = 1
anim          = 7055
id            = 7055
postype       = p2
pos           = 0, Floor(-250 * const(size.yscale))
scale         = 1.25 * const(size.xscale), 1.25 * const(size.yscale)
ownpal        = 1
bindtime      = 1
sprpriority   = 99

[State 901:         Light]
type          = Explod
trigger1      = projguardedtime(2401) = 1
anim          = 6061
id            = 7055
postype       = p2
pos           = 0, Floor(-250 * const(size.yscale))
scale         = 1.25 * const(size.xscale), 1.25 * const(size.yscale)
ownpal        = 1
bindtime      = 1
sprpriority   = 99
scale         = 2.0 * const(size.xscale), 2.0 * const(size.yscale)

[State 0, PlaySnd]
type = PlaySnd
trigger1   = projhittime(2401) = 1
value      = S7055,0

[State 1300:            Projectile, 1, Last]
type             = Projectile
triggerall       = palno < 7
trigger1         = Anim = 1520
trigger1         = AnimElem = 4
projid           = 2401
projanim         = 2400
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 0
projremovetime   = 6
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(118 * const(size.xscale)), Floor(-250 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = A, HP
hitflag          = MAFDP
guardflag        = MA
animtype         = Hard
priority         = 7, Hit
damage           = 58, 6
pausetime        = 0, 20
sparkno          = -1;S6010 + Random % 8
guard.sparkno    = -1;S6061
hitsound         = -1;S7, 1
guardsound       = -1;S8, 0
ground.type      = High
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -15.0 * const(size.xscale), -10.0 * const(size.yscale)
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall             = 1
fall.recover     = 0
id               = 2401
p2stateno        = 5411
p2facing         = 1
getpower         = 0,0

[State 1300:            Projectile, 1, Last]
type             = Projectile
triggerall       = palno >= 7
trigger1         = Anim = 1520
trigger1         = AnimElem = 4
projid           = 2401
projanim         = 2400
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 0
projremovetime   = 6
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(118 * const(size.xscale)), Floor(-250 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = A, HP
hitflag          = MAFDP
animtype         = Hard
priority         = 7, Hit
damage           = 58, 6 * fvar(1)
pausetime        = 0, 20
sparkno          = -1;S6010 + Random % 8
guard.sparkno    = -1;S6061
hitsound         = -1;S7, 1
guardsound       = -1;S8, 0
ground.type      = High
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -15.0 * const(size.xscale), -10.0 * const(size.yscale)
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall             = 1
fall.recover     = 0
id               = 2401
p2stateno        = 5411
p2facing         = 1
getpower         = 0,0

[State 0, ChangeState]
type = ChangeState
trigger1 = time > 50
value = 1000

;------------------------------------------------------------------------------;
; ガンポートロア (通常)
;------------------------------------------------------------------------------;
[Statedef 2410]
type        = S
movetype    = A
physics     = N
anim        = 2413
ctrl        = 0
velset      = 0,0
sprpriority = 97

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

[State 0, BindToRoot]
type = BindToRoot
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 0, ChangeState]
type = ChangeState
trigger1 = AnimTime = 0
value = 2411

;------------------------------------------------------------------------------;
[Statedef 2411]
type        = S
movetype    = A
physics     = N
anim        = 2414
ctrl        = 0
velset      = 0,0
sprpriority = -1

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

[State 0, BindToRoot]
type = BindToRoot
trigger1 = 1
pos = 0,0
ignorehitpause = 1

[State 0, ChangeState]
type = ChangeState
trigger1 = Root,StateNo != 2400
value = 2412

;------------------------------------------------------------------------------;
[Statedef 2412]
type        = S
movetype    = A
physics     = N
anim        = 2415
ctrl        = 0
velset      = 0,0
sprpriority = 97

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

[State 0, DestroySelf]
type = DestroySelf
trigger1 = AnimTime = 0
ignorehitpause = 1

;------------------------------------------------------------------------------;
[Statedef 2420]
type        = S
movetype    = A
physics     = S
anim        = 1500 + 10*(random%6)
ctrl        = 0
velset      = 0, 0
sprpriority = 3

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = Root,var(8)
flag = noshadow
flag2 = invisible
ignorehitpause = 1

[State 0, ScreenBound]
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

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
length      = 25
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

;-------[ Sounds ]-------;

[State 1500:            Voice, 1]
type     = PlaySnd
trigger1 = Anim = 1500
trigger1 = AnimElem = 1
value    = 0, 205

[State 1500:            SE, 1]
type     = PlaySnd
trigger1 = Anim = 1500
trigger1 = AnimElem = 2
value    = 9, 23

[State 1500:            SE, 2]
type     = PlaySnd
triggerall = Anim = 1500
trigger1 = AnimElem = 4
trigger2 = AnimElem = 9
value    = 3, 11

[State 1500:            SE, 3, Fire]
type       = PlaySnd
triggerall = Anim = 1500
trigger1   = AnimElemTime(4) = 0
trigger2   = AnimElemTime(9) = 0
value      = 3, 14
volume     = 255

[State 1500:            SE, 3, Fire]
type       = PlaySnd
triggerall = Anim = 1500
trigger1   = AnimElemTime(4) = 0
trigger2   = AnimElemTime(9) = 0
value      = 3, 10
volume     = 255

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = Anim = 1510
trigger1 = AnimElem = 6
value    = 0, 201

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = Anim = 1510
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = Anim = 1510
trigger1 = AnimElem = 8
value    = 3, 11

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = Anim = 1510
trigger1   = AnimElemTime(8) = 0
trigger2   = AnimElemTime(9) = 0
trigger3   = AnimElemTime(10) = 0
trigger4   = AnimElemTime(11) = 0
value      = 3, 14
volume     = 255

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = Anim = 1510
trigger1   = AnimElemTime(8) = 0
trigger2   = AnimElemTime(9) = 0
trigger3   = AnimElemTime(10) = 0
trigger4   = AnimElemTime(11) = 0
value      = 3, 10
volume     = 255

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = Anim = 1520
trigger1 = AnimElem = 3
value    = 0, 203

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = Anim = 1520
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = Anim = 1520
trigger1 = AnimElem = 4
value    = 3, 11

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = Anim = 1520
trigger1   = AnimElemTime(4) = 0
value      = 3, 14
volume     = 255

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = Anim = 1520
trigger1   = AnimElemTime(4) = 0
value      = 3, 10
volume     = 255

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = Anim = 1530
trigger1 = AnimElem = 7
value    = 0, 200

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = Anim = 1530
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = Anim = 1530
trigger1 = AnimElem = 8
value    = 3, 11

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = Anim = 1530
trigger1   = AnimElemTime(8) = 0
value      = 3, 14
volume     = 255

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = Anim = 1530
trigger1   = AnimElemTime(8) = 0
value      = 3, 10
volume     = 255

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = Anim = 1540
trigger1 = AnimElem = 11
value    = 0, 202

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = Anim = 1540
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = Anim = 1540
trigger1 = AnimElem = 12
value    = 3, 11

[State 1200:            SE, 3]
type     = PlaySnd
trigger1 = Anim = 1540
trigger1 = AnimElem = 12
value    = 9, 20

[State 1200:            SE, 4, Fire]
type       = PlaySnd
triggerall = Anim = 1540
trigger1   = AnimElemTime(12) = 0
trigger2   = AnimElemTime(13) = 0
value      = 3, 14
volume     = 255

[State 1200:            SE, 5, Fire]
type       = PlaySnd
triggerall = Anim = 1540
trigger1   = AnimElemTime(12) = 0
trigger2   = AnimElemTime(13) = 0
value      = 3, 10
volume     = 255

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = Anim = 1550
trigger1 = AnimElem = 8
value    = 0, 202

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = Anim = 1550
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = Anim = 1550
trigger1 = AnimElem = 9
value    = 3, 11

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = Anim = 1550
trigger1   = AnimElemTime(9) = 0
value      = 3, 14
volume     = 255

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = Anim = 1550
trigger1   = AnimElemTime(9) = 0
value      = 3, 10
volume     = 255

;-------[ Movement ]-------;

[State 1230:            State Type, 1]
type      = StateTypeSet
trigger1  = Anim = 1530
trigger1  = AnimElem = 8
statetype = C
movetype  = I
physics   = C

[State 1240:            State Type, 1]
type      = StateTypeSet
trigger1  = Anim = 1540
trigger1  = AnimElem = 2
statetype = A
movetype  = I
physics   = N

[State 1240:            State Type, 2]
type      = StateTypeSet
trigger1  = Anim = 1540
trigger1  = AnimElem = 12
statetype = C
movetype  = I
physics   = C

[State 1500:            Pos, 1]
type     = PosAdd
trigger1 = Anim = 1500
trigger1 = AnimElem = 2
x        = Floor(36 * const(size.xscale))

[State 1500:            Pos, 2]
type     = PosAdd
trigger1 = Anim = 1500
trigger1 = AnimElem = 3
x        = Floor(22 * const(size.xscale))

[State 1500:            Pos, 3]
type     = PosAdd
trigger1 = Anim = 1500
trigger1 = AnimElem = 4
x        = Floor(11 * const(size.xscale))

[State 1500:            Pos, 4]
type     = PosAdd
trigger1 = Anim = 1500
trigger1 = AnimElem = 8
x        = Floor(28 * const(size.xscale))

[State 1500:            Pos, 5]
type     = PosAdd
trigger1 = Anim = 1500
trigger1 = AnimElem = 9
x        = Floor(60 * const(size.xscale))

[State 1210:            Pos, 1]
type     = PosAdd
trigger1 = Anim = 1510
trigger1 = AnimElem = 2
x        = Floor(-42 * const(size.xscale))

[State 1210:            Pos, 2]
type     = PosAdd
trigger1 = Anim = 1510
trigger1 = AnimElem = 4
x        = Floor(-15 * const(size.xscale))

[State 1210:            Pos, 3]
type     = PosAdd
trigger1 = Anim = 1510
trigger1 = AnimElem = 7
x        = Floor(-65 * const(size.xscale))

[State 1210:            Pos, 4]
type     = PosAdd
trigger1 = Anim = 1510
trigger1 = AnimElem = 8
x        = Floor(-91 * const(size.xscale))

[State 1230:            Pos, 1]
type     = PosAdd
trigger1 = Anim = 1530
trigger1 = AnimElem = 2
x        = Floor(-18 * const(size.xscale))

[State 1230:            Pos, 2]
type     = PosAdd
trigger1 = Anim = 1530
trigger1 = AnimElem = 3
x        = Floor(-22 * const(size.xscale))

[State 1230:            Pos, 3]
type     = PosAdd
trigger1 = Anim = 1530
trigger1 = AnimElem = 4
x        = Floor(-12 * const(size.xscale))

[State 1240:            Vel, 1]
type     = VelSet
trigger1 = Anim = 1540
trigger1 = AnimElem = 2
x        = const(velocity.jump.fwd.x)

[State 1240:            Vel, 2]
type     = VelSet
trigger1 = Anim = 1540
trigger1 = AnimElem = 12
x        = 0

[State 1250:            Pos, 1]
type     = PosAdd
trigger1 = Anim = 1550
trigger1 = AnimElem = 2
x        = Floor(-40 * const(size.xscale))

[State 1250:            Pos, 2]
type     = PosAdd
trigger1 = Anim = 1550
trigger1 = AnimElem = 7
x        = Floor(-33 * const(size.xscale))

[State 20000:           Pos, 1]
type     = PosSet
trigger1 = 1
y        = 0
ignorehitpause = 1

;-------[ Effects ]--------;

[State 1500:            Fire, 1]
type        = Explod
triggerall  = Anim = 1500
trigger1    = AnimElemTime(4) = 2
anim        = 7030
id          = 7030
postype     = p1
pos         = Floor(152 * const(size.xscale)), Floor(-224 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1500:            Fire, 2]
type        = Explod
triggerall  = Anim = 1500
trigger1    = AnimElemTime(4) = 2
anim        = 7036
id          = 7036
postype     = p1
pos         = Floor(152 * const(size.xscale)), Floor(-224 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 3

[State 1500:            Fire, 1]
type        = Explod
triggerall  = Anim = 1500
trigger1    = AnimElemTime(9) = 2
anim        = 7030
id          = 7030
postype     = p1
pos         = Floor(132 * const(size.xscale)), Floor(-160 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1500:            Fire, 2]
type        = Explod
triggerall  = Anim = 1500
trigger1    = AnimElemTime(9) = 2
anim        = 7036
id          = 7036
postype     = p1
pos         = Floor(132 * const(size.xscale)), Floor(-160 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 3

[State 1300:            Fire, 1]
type        = Explod
triggerall  = Anim = 1510
trigger1    = AnimElemTime(8) = 2
trigger2    = AnimElemTime(10) = 2
anim        = 7032
id          = 7032
postype     = p1
pos         = Floor(127 * const(size.xscale)), Floor(-230 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 2]
type        = Explod
triggerall  = Anim = 1510
trigger1    = AnimElemTime(9) = 2
trigger2    = AnimElemTime(11) = 2
anim        = 7032
id          = 7032
postype     = p1
pos         = Floor(33 * const(size.xscale)), Floor(-217 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 1]
type        = Explod
triggerall  = Anim = 1520
trigger1    = AnimElemTime(4) = 2
anim        = 7030
id          = 7030
postype     = p1
pos         = Floor(170 * const(size.xscale)), Floor(-255 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 2]
type        = Explod
triggerall  = Anim = 1520
trigger1    = AnimElemTime(4) = 2
anim        = 7030
id          = 7030
postype     = p1
pos         = Floor(-152 * const(size.xscale)), Floor(-242 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
facing      = -1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 1]
type        = Explod
triggerall  = Anim = 1520
trigger1    = AnimElemTime(4) = 2
anim        = 7036
id          = 7036
postype     = p1
pos         = Floor(170 * const(size.xscale)), Floor(-255 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 3

[State 1300:            Fire, 2]
type        = Explod
triggerall  = Anim = 1520
trigger1    = AnimElemTime(4) = 2
anim        = 7036
id          = 7036
postype     = p1
pos         = Floor(-152 * const(size.xscale)), Floor(-242 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
facing      = -1
bindtime    = 1
sprpriority = 3

[State 1300:            Fire, 1]
type        = Explod
triggerall  = Anim = 1530
trigger1    = AnimElemTime(8) = 2
anim        = 7030
id          = 7030
postype     = p1
pos         = Floor(132 * const(size.xscale)), Floor(-150 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 1]
type        = Explod
triggerall  = Anim = 1530
trigger1    = AnimElemTime(8) = 2
anim        = 7036
id          = 7036
postype     = p1
pos         = Floor(132 * const(size.xscale)), Floor(-150 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 3

[State 1300:            Fire, 1]
type        = Explod
triggerall  = Anim = 1540
trigger1    = AnimElemTime(12) = 2
anim        = 7032
id          = 7032
postype     = p1
pos         = Floor(49 * const(size.xscale)), Floor(-133 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 2]
type        = Explod
triggerall  = Anim = 1540
trigger1    = AnimElemTime(13) = 2
anim        = 7032
id          = 7032
postype     = p1
pos         = Floor(36 * const(size.xscale)), Floor(-188 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
facing      = 1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 1]
type        = Explod
triggerall  = Anim = 1550
trigger1    = AnimElemTime(9) = 2
anim        = 7030
id          = 7030
postype     = p1
pos         = Floor(144 * const(size.xscale)), Floor(-62 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 1]
type        = Explod
triggerall  = Anim = 1550
trigger1    = AnimElemTime(9) = 2
anim        = 7036
id          = 7036
postype     = p1
pos         = Floor(144 * const(size.xscale)), Floor(-62 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 3

[State 0, Trans]
type = Trans
trigger1 = !Root,var(8)
trigger1 = time <= 16
trans = addalpha
alpha = 256-(16-time)*16,256
ignorehitpause = 1

;-------[ States ]-------;

[State 0, ChangeState]
type = ChangeState
trigger1 = AnimTime = 0
value    = 2421

;------------------------------------------------------------------------------;
[Statedef 2421]
type        = U
movetype    = I
physics     = U
anim        = anim + 5
ctrl        = 0
velset      = 0, 0
sprpriority = -99

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = Root,var(8)
flag = noshadow
flag2 = invisible
ignorehitpause = 1

[State 0, ScreenBound]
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

[State 20000:           Pos, 1]
type     = PosSet
trigger1 = 1
y        = 0
ignorehitpause = 1

[State 7001:            Trans]
type     = Trans
trigger1 = !Root,var(8)
trans    = AddAlpha
alpha    = 256 - 10*time, 256

;-------[ States ]-------;

[State 0, DestroySelf]
type = DestroySelf
trigger1 = time >= 26
ignorehitpause = 1

;==============================================================================;
; ガンポートロア
;==============================================================================;
;------------------------------------------------------------------------------;
; ガンポートロア (通常)
;------------------------------------------------------------------------------;
[Statedef 2500]
type        = S
movetype    = A
physics     = S
anim        = 2500
ctrl        = 0
velset      = 0,0
poweradd    = ifelse(palno=12,0,-2500)
facep2      = 1
sprpriority = 1

[State 0, VarAdd]
type = VarAdd
triggerall = fvar(35) < ifelse(palno=12,3,5)
trigger1 = palno = [7,10]
trigger1 = MoveContact
trigger2 = palno >= 11
fv = 35
value = 1
ignorehitpause = 1
persistent = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno < 7
trigger1 = AnimElemTime(5) < 0
value = SCA
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 7
value = SCA
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = NumTarget(2500)
value = SCA
ignorehitpause = 1

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
length      = 25
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 2000:            After Image Time]
type     = AfterImageTime
trigger1 = 1
time     = 2

;-------[ Sounds ]-------;

[State 200:         SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 9, 23

[State 901:         Light]
type          = Helper
triggerall    = MoveContact = 1
trigger1      = !NumHelper(7710)
stateno       = 7710
id            = 7710
postype       = p1
pos           = Floor(30 * const(size.xscale)), Floor(-180 * const(size.yscale))
size.xscale   = const(size.xscale)
size.yscale   = const(size.yscale)
ownpal        = 1
supermovetime = 30
pausemovetime = 30
ignorehitpause = 1

[State 0, ReversalDef]
type = ReversalDef
trigger1 = time > 5
trigger2 = palno = [7,10]
reversal.attr = SCA,AA,AT,AP
pausetime = 10, 10
hitsound = S10,5
sparkno = -1
sparkxy = -1
numhits = 0
p2stateno = 2550
p2facing = 1
ID = 2500

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno >= 11
reversal.attr = SCA,AA,AT,AP
fall.damage = ifelse(palno=12,2147483647,0)
pausetime = 10, 10
hitsound = S10,5
sparkno = -1
sparkxy = -1
numhits = 0
p2facing = 1
ID = 2500

[State 0, TargetState]
type = TargetState
trigger1 = palno >= 11
trigger1 = MoveContact = 1
value = 2550
ignorehitpause = 1

[State 0, TargetPowerAdd]
type = TargetPowerAdd
trigger1 = palno >= 12
trigger1 = MoveContact = 1
value = -EnemyNear(Var(58)),PowerMax
ignorehitpause = 1

[State 1500:            Projectile, 2]
type             = Projectile
trigger1         = palno = 12
trigger1         = MoveContact = 1
trigger1         = EnemyNear,StateNo != 2550
trigger1         = !NumProjID(2500)
projid           = 2500
projanim         = 2570
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = 7
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p2
offset           = 0,0
velocity         = 0, 0
attr             = SCA, AT
hitflag          = MAFDP
animtype         = Hard
priority         = 7, Hit
damage           = 1, 1
fall.damage      = ifelse(palno=12,2147483647,0)
pausetime        = 0, 8
sparkno          = -1
guard.sparkno    = -1
hitsound         = -1;S7, 1
guardsound       = -1;S8, 0
ground.type      = Low
ground.hittime   = 8
ground.slidetime = 8
ground.velocity  = 0,0
guard.ctrltime   = 8
guard.dist       = 0
air.hittime      = 8
air.velocity     = 0,0
kill             = 0
guard.kill       = 0
id               = 2500
getpower         = 0,0
p2stateno        = 2550
p2facing         = 1
ignorehitpause = 1

[State 0, ChangeState]
type = ChangeState
trigger1 = NumTarget(2500)
trigger1 = EnemyNear,StateNo = 2550
value = 2510

[State 0, ChangeState]
type = ChangeState
trigger1 = time > 77
value = 2501

;------------------------------------------------------------------------------;
[Statedef 2501]
type        = S
movetype    = A
physics     = S
anim        = 2501
ctrl        = 0
velset      = 0,0
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
ignorehitpause = 1

[State 0, HitBy]
type = HitBy
trigger1 = palno = 12
trigger1 = EnemyNear(Var(58)),HitDefAttr = SCA,AA,AT
value = SCA,AA,AT
ignorehitpause = 1

[State 0, ChangeState]
type = ChangeState
trigger1 = NumTarget(2500)
trigger1 = EnemyNear,StateNo = 2550
value = 2510

[State 0, ChangeState]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;------------------------------------------------------------------------------;
[Statedef 2510]
type        = S
movetype    = A
physics     = S
anim        = 2510
ctrl        = 0
velset      = 0,0
poweradd    = ifelse(prevstateno=2500,-2500,(-5000+2500*(palno=12)))
facep2      = 1
sprpriority = 1

[State 0, VarSet]
type = VarSet
trigger1 = fvar(38) < 1
trigger1 = time = 0
v = 36
value = 0

[State 0, VarAdd]
type = VarAdd
trigger1 = fvar(35) < 5
trigger1 = palno < 7
fv = 35
value = 1
ignorehitpause = 1
persistent = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = PrevStateNo = 220
trigger1 = time = 0
value = 2510
elem = 6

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
trigger1 = AnimElem = 6
value    = 8, 1

[State 200:         SE, 1]
type     = PlaySnd
trigger1 = time = 45
value    = 8, 104

[State 20210:           Fire Dust]
type        = Explod
trigger1    = AnimElem = 6
anim        = 6060
id          = 2510
postype     = p2
pos         = Floor(-20 * const(size.xscale)), Floor(-180 * const(size.yscale))
bindtime    = 1
removetime  = -2
ownpal      = 1
facing      = -1
sprpriority = 2
scale       = 2.0 * const(size.xscale), 2.0 * const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time = 45
anim        = 6501
id          = 6501
postype     = p2
pos         = 0, Floor(-180 * const(size.yscale))
bindtime    = -1
removetime  = -2
ownpal      = 1
sprpriority = 2
scale       = 1.5 * const(size.xscale),1.5 * const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time = 47
anim        = 6501
id          = 6501
postype     = p2
pos         = 0, Floor(-180 * const(size.yscale))
bindtime    = -1
removetime  = -2
ownpal      = 1
sprpriority = 2
scale       = const(size.xscale),const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time = 49
anim        = 6501
id          = 6501
postype     = p2
pos         = 0, Floor(-180 * const(size.yscale))
bindtime    = -1
removetime  = -2
ownpal      = 1
sprpriority = 2
scale       = 0.5 * const(size.xscale),0.5 * const(size.yscale)

[State 0, EnvShake]
type = EnvShake
trigger1 = time = 45
time = 10
ampl = 25

[State 0, TargetBind]
type = TargetBind
trigger1 = Anim = 2510
pos = (187 + 10*(AnimElemTime(6)=[1,3])) * const(size.xscale),0
ignorehitpause = 1

[State 0, TargetFacing]
type = TargetFacing
trigger1 = time = 0
value = -1
ignorehitpause = 1

[State 0, TargetState]
type = TargetState
trigger1 = EnemyNear,StateNo != 2550
trigger1 = time = [0,45)
value = 2550
ignorehitpause = 1

[State 0, TargetState]
type = TargetState
trigger1 = EnemyNear,StateNo != 2551
trigger1 = time >= 45
value = 2551
ignorehitpause = 1

[State 0, TargetPowerAdd]
type = TargetPowerAdd
trigger1 = palno >= 12
value = -EnemyNear(Var(58)),PowerMax
ignorehitpause = 1

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno >= 11
reversal.attr = SCA
sparkno = -1
hitsound = -1
numhits = 0
ID = 2500

[State 0, ChangeState]
type = ChangeState
trigger1 = time > 50
value = 2511

;------------------------------------------------------------------------------;
[Statedef 2511]
type        = A
movetype    = A
physics     = N
anim        = 2511
ctrl        = 0
facep2      = 1
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
flag2 = nobardisplay
ignorehitpause = 1

[State 200:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 0, 5002+random%3
channel  = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = -9.5 * const(size.xscale)
y = -12.5 * const(size.yscale)

[State 0, Gravity]
type = Gravity
trigger1 = 1

[State 0, TargetPowerAdd]
type = TargetPowerAdd
trigger1 = palno >= 12
value = -EnemyNear(Var(58)),PowerMax
ignorehitpause = 1

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno >= 11
reversal.attr = SCA
sparkno = -1
hitsound = -1
numhits = 0
ID = 2500

[State 0, ChangeState]
type = ChangeState
trigger1 = Vel Y > 0 && Pos Y >= 125 * const(size.yscale)
value = 2512

;------------------------------------------------------------------------------;
[Statedef 2512]
type        = C
movetype    = A
physics     = C
anim        = 2512
ctrl        = 0
facep2      = 1
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
flag2 = nobardisplay
ignorehitpause = 1

[State 1200:            SE, 3]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 9, 20

[State 200:         Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 9, 7

[State 200:         Voice, 1]
type     = PlaySnd
trigger1 = Enemy,StateNo = 2552
trigger1 = Enemy,time = 1
value    = 2500, 0

[State 200:         Voice, 1]
type     = PlaySnd
trigger1 = time = 90
value    = 3, 30
volume   = 255

[State 200:         Voice, 1]
type     = PlaySnd
trigger1 = Enemy,StateNo = 2553
trigger1 = Enemy,time = 5
value    = 7, 104
volume   = 255

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = time = 180
value    = 0, 1001
channel  = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
y = 0

[State 0, VelSet]
type = VelSet
trigger1 = AnimElemTime(3) > 0
x = 0

[State 0, PosSet]
type = PosSet
trigger1 = 1
y = 0

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = time = 0
anim        = 6202
id          = 6202
postype     = p1
pos         = 0, 0
ownpal      = 1
facing      = -1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 2

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = Enemy,StateNo = 2552
trigger1    = Enemy,time = 1
anim        = 2550
id          = 2550
postype     = p2
pos         = 85 * const(size.xscale), -260 * const(size.yscale)
ownpal      = 1
facing      = -1
bindtime    = -1
removetime  = 30
scale       = 2.0 * const(size.xscale), 2.0 * const(size.yscale)
sprpriority = 2

[State 6900:            Cut-in Light, 1]
type          = Explod
triggerall    = var(9) > 0
trigger1      = Time = 90
trigger1      = Facing >= 0
anim          = 2551
id            = 2551
postype       = Left
facing        = 1
pos           = 0, 0
ownpal        = 1
bindtime      = -1
sprpriority   = 199
removetime    = 30
scale         = sysfvar(3), sysfvar(3)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in Light (Reverse), 1]
type          = Explod
triggerall    = var(9) > 0
trigger1      = Time = 90
trigger1      = Facing < 0
anim          = 2551
id            = 2551
postype       = Right
facing        = -1
pos           = 0, 0
ownpal        = 1
bindtime      = -1
sprpriority   = 199
removetime    = 30
scale         = sysfvar(3), sysfvar(3)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 1000, Spark]
type          = Explod
trigger1      = Time = 90
anim          = 2552
id            = 2552
pos           = 0,0
postype       = Left
ontop         = 1
ownpal        = 1
bindtime      = -1
sprpriority   = 200
removetime    = 30
scale         = 2.1 * const(size.xscale),2.7 * const(size.yscale)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in Light, 1]
type          = Explod
triggerall    = var(9) > 0
triggerall    = var(9) < 3
trigger1      = Time = 90
trigger1      = Facing >= 0
anim          = 7601
id            = 7601
postype       = Left
facing        = 1
pos           = 490 * const(size.xscale), 430 * const(size.yscale)
ownpal        = 1
bindtime      = -1
sprpriority   = 200
removetime    = 30
trans         = Add
scale         = 2.5 * sysfvar(3), 2.5 * sysfvar(3)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 6900:            Cut-in Light (Reverse), 1]
type          = Explod
triggerall    = var(9) > 0
triggerall    = var(9) < 3
trigger1      = Time = 90
trigger1      = Facing < 0
anim          = 7601
id            = 7601
postype       = Right
facing        = -1
pos           = -490 * const(size.xscale), 430 * const(size.yscale)
ownpal        = 1
bindtime      = -1
sprpriority   = 200
removetime    = 30
trans         = Add
scale         = 2.5 * sysfvar(3), 2.5 * sysfvar(3)
supermovetime = 2147483647
pausemovetime = 2147483647

[State 0, TargetState]
type = TargetState
trigger1 = EnemyNear,StateNo != 2551
trigger1 = time < 45
value = 2551

[State 0, TargetState]
type = TargetState
trigger1 = EnemyNear,StateNo != 2552
trigger1 = time = [45,120)
value = 2552

[State 0, TargetState]
type = TargetState
trigger1 = EnemyNear,StateNo != 2553
trigger1 = time >= 120
value = 2553

[State 0, TargetPowerAdd]
type = TargetPowerAdd
trigger1 = palno >= 12
value = -EnemyNear(Var(58)),PowerMax
ignorehitpause = 1

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno >= 11
reversal.attr = SCA
sparkno = -1
hitsound = -1
numhits = 0
ID = 2500

[State 0, ChangeState]
type = ChangeState
trigger1 = time >= 240
value = 2513

;------------------------------------------------------------------------------;
[Statedef 2513]
type        = C
movetype    = A
physics     = C
anim        = 12
ctrl        = 0
facep2      = 1
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
flag2 = nobardisplay
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = Anim = 12
trigger1 = AnimTime = 0
value = 0

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = 35
value = 2513

[State 1200:            SE, 3]
type     = PlaySnd
trigger1 = time = 0
value    = 3, 55
volume   = 255

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = Anim = 2513
trigger1 = AnimElem = 1
value    = 0, 5200
channel  = 0

[State 1200:            SE, 1, Drop Guns]
type     = PlaySnd
trigger1 = Anim = 2513
trigger1 = AnimElem = 3
value    = 6, 7

[State 1200:            SE, 3]
type     = PlaySnd
trigger1 = Anim = 2513
trigger1 = AnimElem = 9
value    = 3, 84
volume   = 255

[State 1200:            SE, 3]
type     = PlaySnd
trigger1 = Anim = 2513
trigger1 = AnimElem = 9
value    = 3, 84
volume   = 255

[State 200:         Voice, 1]
type     = PlaySnd
trigger1 = Enemy,StateNo = 2554
trigger1 = Enemy,time = 1
value    = 7, 105
volume   = 255

[State 1200:            Drop Guns, 1]
type        = Explod
triggerall  = Anim = 2513
trigger1    = AnimElem = 3
anim        = 7002
id          = 7002
postype     = p1
pos         = Floor(86 * const(size.xscale)), Floor(-218 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 1
vel         = 3.75 * const(size.xscale), -5.0 * const(size.yscale)
accel       = 0, const(movement.yaccel)

[State 1200:            Drop Guns, 2]
type        = Explod
triggerall  = Anim = 2513
trigger1    = AnimElem = 3
anim        = 7004
id          = 7004
postype     = p1
pos         = Floor(-82 * const(size.xscale)), Floor(-228 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 1
vel         = -3.75 * const(size.xscale), -5.0 * const(size.yscale)
accel       = 0, const(movement.yaccel)

[State 1200:            Heart]
type        = Helper
triggerall  = Anim = 2513
trigger1    = AnimElem = 9
trigger2    = AnimElem = 10
trigger3    = AnimElem = 11
trigger4    = AnimElem = 12
helpertype  = Normal
name        = "Heart"
stateno     = 7021
id          = 7021
postype     = p1
pos         = Floor(105 * const(size.xscale)), Floor(-160 * const(size.yscale))
ownpal      = 1
size.xscale = 2.5 * const(size.xscale)
size.yscale = 2.5 * const(size.yscale)

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = Enemy,StateNo = 2554
trigger1    = Enemy,time = 1
anim        = 2553
id          = 2553
postype     = p2
pos         = 0,Floor(-180 * const(size.yscale))
ownpal      = 1
facing      = 1
bindtime    = 1
removetime  = -2
scale       = 3.0 * const(size.xscale), 3.0 * const(size.yscale)
sprpriority = 2

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = Enemy,StateNo = 2554
trigger1    = Enemy,time = 1
anim        = 2553
id          = 2553
postype     = p2
pos         = 0,Floor(-180 * const(size.yscale))
ownpal      = 1
facing      = -1
bindtime    = 1
removetime  = -2
scale       = 3.0 * const(size.xscale), 3.0 * const(size.yscale)
sprpriority = 2

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = Enemy,StateNo = 2554
trigger1    = Enemy,time = 1
anim        = 2553
id          = 2553
postype     = p2
pos         = 0,Floor(-180 * const(size.yscale))
ownpal      = 1
facing      = 1
vfacing     = -1
bindtime    = 1
removetime  = -2
scale       = 3.0 * const(size.xscale), 3.0 * const(size.yscale)
sprpriority = 2

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = Enemy,StateNo = 2554
trigger1    = Enemy,time = 1
anim        = 2553
id          = 2553
postype     = p2
pos         = 0,Floor(-180 * const(size.yscale))
ownpal      = 1
facing      = -1
vfacing     = -1
bindtime    = 1
removetime  = -2
scale       = 3.0 * const(size.xscale), 3.0 * const(size.yscale)
sprpriority = 2

[State 0, TargetState]
type = TargetState
triggerall = EnemyNear,StateNo != 2553
trigger1 = Anim != 2513
trigger2 = RoundState = 2
trigger2 = Anim = 2513
trigger2 = AnimElemTime(12) <= 0 || NumHelper(7021)
value = 2553

[State 0, TargetState]
type = TargetState
triggerall = Anim = 2513
triggerall = !NumHelper(7021)
triggerall = Enemy,StateNo != 2554
trigger1 = RoundState = 2
trigger1 = AnimElemTime(12) > 0
trigger2 = RoundState != 2
trigger2 = time = 60
value = 2554

[State 0, TargetPowerAdd]
type = TargetPowerAdd
trigger1 = palno >= 12
value = -EnemyNear(Var(58)),PowerMax
ignorehitpause = 1

[State 0, TargetLifeAdd]
type = TargetLifeAdd
triggerall = palno >= 11
trigger1 = Enemy,alive
trigger1 = Anim = 2513
trigger1 = !NumHelper(7021)
trigger1 = RoundState = 2
trigger1 = AnimElemTime(12) > 0
value = -2147483647
kill = 1
absolute = 1
ignorehitpause = 1

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno >= 11
reversal.attr = SCA
sparkno = -1
hitsound = -1
numhits = 0
ID = 2500

[State 0, ChangeState]
type = ChangeState
trigger1 = time > 120
value = 1000

;------------------------------------------------------------------------------;
[Statedef 3000]
type        = S
movetype    = A
physics     = S
anim        = 3000
ctrl        = 0
facep2      = 1
sprpriority = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
ignorehitpause = 1

[State 0, Pause]
type = Pause
trigger1 = time = 0
time = 9999
movetime = 9999
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 7 
value = SCA
ignorehitpause = 1

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
length      = 25
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 2000:            After Image Time]
type     = AfterImageTime
trigger1 = 1
time     = 2

;-------[ Sounds ]-------;

[State 1350:            SE, 1, Jump]
type     = PlaySnd
trigger1 = StateType != A
trigger1 = AnimElem = 3
value    = 9, 6

[State 0, StateTypeSet]
type = StateTypeSet
trigger1 = AnimElem = 3
statetype = A
physics = A
ignorehitpause = 1

[State 0, VelSet]
type  = VelSet
trigger1 = AnimElem = 3
x = -25.25 * const(size.xscale)
y = 1.0 * const(velocity.jump.y)

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,1
ignorehitpause = 1

[State 0, TargetState]
type = TargetState
triggerall = palno >= 11
trigger1 = EnemyNear(Var(58)),StateNo != 3050
trigger2 = EnemyNear(Var(58)),MoveType != H
value = 3050
ignorehitpause = 1

[State -2, ChangeState]
type = ChangeState
triggerall = AnimElemTime(11) > 0
trigger1 = BackEdgeBodyDist <= 0
trigger2 = time > 30
value = 3005

;------------------------------------------------------------------------------;
[Statedef 3005]
type        = A
movetype    = A
physics     = N
anim        = 3005
ctrl        = 0
facep2      = 1
sprpriority = 1
velset      = 0,0

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
flag2 = nobardisplay
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = Anim = 3005
value = SCA
ignorehitpause = 1

[State 106:         SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 9, (8+random%2)

[State 2000:            Voice, 1]
type     = PlaySnd
trigger1 = time = 1
value    = 0, 2000
channel  = 0

[State 0, Helper]
type = Helper
trigger1 = time = 1
helperType = Normal
stateNo = 8520
ID = 8500
name = "Superpause FX"
posType = P1
pos = ceil(66 * const(size.xScale)),ceil(-32 * const(size.yScale))
superMoveTime = 255
size.xScale = 1
size.yScale = 1
ownPal = 1

[State 2000:            Hyper Cut-In]
type = Helper
triggerall = var(9) > 1
trigger1 = time = 1
helpertype = Normal
name = "Hyper Cut-In"
stateno = 6900
id = 6900
postype = p1
pos = 0, 0
ownpal = 1
size.xscale = sysfvar(3)
size.yscale = sysfvar(3)
keyctrl = 0
pausemovetime = 2147483647
supermovetime = 2147483647

[State 0, SuperPause]
type = SuperPause
trigger1 = time = 1
time = 50
moveTime = 50
p2defmul = fvar(39)
unHittable = 1
anim = -1
sound = s10,127
darken = 0
poweradd = ifelse(palno=12,-3000,-5000)

[State 0, Pause]
type = Pause
trigger1 = time = 1
time = 0
movetime = 0

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
length      = 25
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 2000:            After Image Time]
type     = AfterImageTime
trigger1 = 1
time     = 2

[State -2, AngleSet]
type = AngleSet
trigger1 = Anim = 3005
value = -90

[State -2, AngleDraw]
type = AngleDraw
trigger1 = Anim = 3005

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 0
movecamera = 0,1
ignorehitpause = 1

[State 0, PosAdd]
type = PosAdd
trigger1 = time = 0
y = -100 * const(size.yscale)

[State 0, PosSet]
type = PosSet
trigger1 = Pos X != -160 * facing
x = -160 * facing

[State 0, ChangeState]
type = ChangeState
trigger1 = time > 50
value = 3010

;------------------------------------------------------------------------------;
[Statedef 3010]
type        = A
movetype    = A
physics     = N
ctrl        = 0
velset      = 0, 0
facep2      = 1
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno < 7
value = ,AP
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 7
value = SCA
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = 0
value = 2000
elem = 2

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
flag2 = nobardisplay
ignorehitpause = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S9,14

[State -2, AngleSet]
type = AngleSet
trigger1 = Anim = 2000
trigger1 = AnimElemTime(3) < 0
value = -90

[State -2, AngleDraw]
type = AngleDraw
trigger1 = Anim = 2000
trigger1 = AnimElemTime(3) < 0

;-------[ Movement ]-------;

[State 0:            Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(3) = 0
x        = 80.0 * const(size.xscale)
y        = -floor(Pos Y/(Abs(P2Dist X+10)/(80*const(size.xscale))))

[State 0:            Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(3) > 0
trigger1 = Pos Y >= 0 && Vel Y > 0
y        = 0

[State 0, PosSet]
type = PosSet
trigger1 = AnimElemTime(3) > 0
trigger1 = Pos Y > 0
y = 0

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 00:            Projectile]
type             = Projectile
triggerall       = Anim = 2000 
triggerall       = AnimElemTime(3) >= 0
trigger1         = (EnemyNear(Var(58)),StateNo != [120,159]) || palno >= 7
projid           = 3000
projanim         = 3015
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 0
projremovetime   = 1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = 0,0
velocity         = Vel X, Vel Y
attr             = A, HT
hitflag          = MAFDP
animtype         = Hard
priority         = 7, Hit
damage           = 1, 1
fall.damage      = ifelse(palno=12,2147483647,0)
pausetime        = 0, 16
sparkno          = -1
guard.sparkno    = -1
hitsound         = -1;S7, 1
guardsound       = -1;S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -12.5 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 3000
getpower         = 0,0

[State -2, ReversalDef]
type = ReversalDef
trigger1 = palno >= 7
reversal.attr = SCA, AA,AP,AT
fall.damage = ifelse(palno=12,2147483647,0)
pausetime = 0,8
hitsound = -1
sparkno = -1
sparkxy = -1
numhits = 0
ID = 3000

[State 0, TargetState]
type = TargetState
trigger1 = EnemyNear(Var(58)),StateNo != 3050
trigger2 = EnemyNear(Var(58)),MoveType != H
value = 3050
ignorehitpause = 1

[State 0, ChangeState]
type = ChangeState
triggerall = Pos Y >= 0
triggerall = NumTarget || palno = 12
trigger1 = P2Dist X < -60
trigger2 = FrontEdgeBodyDist <= 0
value = 3020

[State 0, ChangeState]
type = ChangeState
triggerall = palno != 12
triggerall = Pos Y >= 0
trigger1 = !NumTarget
trigger2 = EnemyNear(Var(58)),StateNo = [120,159]
value = 3015

[State 0, ChangeState]
type = ChangeState
triggerall = palno = 12
trigger1 = time >= 120
trigger1 = Pos Y >= 0
value = 3015

;------------------------------------------------------------------------------;
[Statedef 3015]
type        = C
movetype    = I
physics     = C
anim        = 3010
ctrl        = 0
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,10]
value = ,AP
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 11
value = SCA
ignorehitpause = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0 
value = S9,13
 
;------[ Effects ]-------;

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = time%5 = 0
trigger1    = AnimElemTime(1) > 0
trigger1    = AnimElemTime(2) < 0
anim        = 6202
id          = 6202
postype     = p1
pos         = Floor(50 * const(size.xscale)), 0
ownpal      = 1
facing      = -1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 2

[State 400:         Effect, 1, Dust]
type        = Explod
trigger1    = time%5 = 0
trigger1    = AnimElemTime(1) > 0
trigger1    = AnimElemTime(2) < 0
anim        = 6202
id          = 6202
postype     = p1
pos         = Floor(-80 * const(size.xscale)), 0
ownpal      = 1
facing      = -1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 2

[State 2000:            After Image]
type        = AfterImage
trigger1    = Time = 0
time        = 13
timegap     = 1
framegap    = 8
length      = 25
palbright   = 1, 1, 1
palcontrast = 150, 50, 50
paladd      = 0, 0, 0
palmul      = 0.5, 0.5, 0.5
trans       = Add1

[State 2000:            After Image Time]
type     = AfterImageTime
trigger1 = 1
time     = 2

[State 0, Turn]
type = Turn
trigger1 = time = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
y = 0

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
y = 0

[State 0, ChangeState]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;------------------------------------------------------------------------------;
[Statedef 3020]
type        = S
movetype    = A
physics     = S
anim        = 3020
ctrl        = 0
velset      = 0,0
sprpriority = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
flag2 = nobardisplay
flag3 = NoMusic
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, Pause]
type = Pause
trigger1 = time = 0
time = 9999
movetime = 9999
ignorehitpause = 1

[State explod];�n��
type = Explod
trigger1 = time = 0
anim = 3032
id = 3000
sprpriority = 5
postype = left
pos = 0,0
bindtime = -1
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 0
persistent = 0
under = 0
ownpal = 1
ontop = 0
scale = 2,2

[State explod];�n��
type = Explod
trigger1 = time = 380
anim = 3033
id = 3000
sprpriority = 8
postype = left
pos = 0,0
bindtime = -1
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 0
persistent = 0
under = 0
ownpal = 1
ontop = 1
scale = 2,2

[State 20210:           Fire Dust]
type        = Explod
trigger1    = time = 81
trigger2    = time = 141
trigger3    = time = 201
trigger4    = time = 241
trigger5    = time = 261
trigger6    = time = 271
trigger7    = time = 281
trigger8    = time >= 291
trigger8    = time%5 = 0
anim        = 6010 + Random % 8
id          = 3020
postype     = p2
pos         = Floor((-60 + random%121) * const(size.xscale)), Floor((-random%241) * const(size.xscale))
bindtime    = 1
removetime  = -2
ownpal      = 1
sprpriority = 7
scale       = 2.0 * const(size.xscale), 2.0 * const(size.yscale)
supermovetime = 9999
pausemovetime = 9999

[State 0, Pause]
type = Pause
trigger1 = time = 80
time = 0
movetime = 0

[State 0, Turn]
type = Turn
triggerall = time >= 80
trigger1 = Pos X < 0
trigger1 = facing = -1
trigger2 = Pos X > 0
trigger2 = facing = 1
ignorehitpause = 1

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,1
ignorehitpause = 1

[State 0, VarAdd]
type = VarAdd
trigger1 = fvar(22) > 0
fv = 22
value = -1
ignorehitpause = 1

[State 0, VarSet]
type = VarSet
trigger1 = time >= 260
trigger1 = (time-1)%10 = 0
fv = 22
value = 10
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = [80,140)
value = 1505
elem = 2

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = [140,200)
value = 1515
elem = 2

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = [200,240)
value = 1525
elem = 2

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = [240,260)
value = 1535
elem = 2

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = [260,270)
value = 1545
elem = 2

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = [270,280)
value = 1600
elem = 2

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time = [280,290)
value = 1640
elem = 4

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time >= 290
trigger1 = time%10 = 0
value = ifelse(random>143,1505+10*(random%6),1600)
elem = 2

;-------[ Sounds ]-------;

[State 1500:            Voice, 1]
type     = PlaySnd
trigger1 = time = 81
trigger2 = time = 201
trigger3 = time = 261
value    = 0, 205
channel  = 0

[State 1500:            Voice, 1]
type     = PlaySnd
trigger1 = time = 141
trigger2 = time = 241
trigger3 = time = 271
value    = 0, 203
channel  = 0

[State 1500:            Voice, 1]
type     = PlaySnd
trigger1 = time >= 281
value    = 0, 2001
channel  = 0
lowpriority = 1

[State 1500:            SE, 3, Fire]
type      = PlaySnd
trigger1 = time = 81
trigger2 = time = 141
trigger3 = time = 201
trigger4 = time = 241
trigger5 = time = 261
trigger6 = time = 271
trigger7 = time = 281
trigger8 = time >= 291
trigger8 = (time-1)%10 = 0
value    = 3, 14
channel  = 3
;volume   = 255

[State 1500:            SE, 3, Fire]
type     = PlaySnd
trigger1 = time = 81
trigger2 = time = 141
trigger3 = time = 201
trigger4 = time = 241
trigger5 = time = 261
trigger6 = time = 271
trigger7 = time = 281
trigger8 = time >= 291
trigger8 = (time-1)%10 = 0
value    = 3, 10
;volume   = 255

[State 0, BGPalFX]
type = PalFX
trigger1 = time >= 80
time = 1
add = 255,255,255
invertall = 1
ignorehitpause = 1

[State 0, Trans]
type = Trans
trigger1 = time = [81,140]
trans = addalpha
alpha = 256 - 17*(time-80),256

[State 0, Trans]
type = Trans
trigger1 = time = [141,200]
trans = addalpha
alpha = 256 - 17*(time-140),256

[State 0, Trans]
type = Trans
trigger1 = time = [201,240]
trans = addalpha
alpha = 256 - 17*(time-200),256

[State 0, Trans]
type = Trans
trigger1 = time = [241,260]
trans = addalpha
alpha = 256 - 25.6*(time-240),256

[State 0, Trans]
type = Trans
trigger1 = time >= 261
trigger1 = fvar(22) > 0
trans = addalpha
alpha = 45*(fvar(22)-5),256

[State 0, SprPriority]
type = SprPriority
trigger1 = time >= 81
value = 6

[State 0, PosSet]
type = PosSet
trigger1 = time = [140,170)
trigger2 = time = [240,260)
trigger3 = time = [270,280)
trigger4 = time >= 290
trigger4 = time%10 = 0
x = 200 * const(size.xscale)

[State 0, PosSet]
type = PosSet
trigger1 = time = [80,110)
trigger2 = time = [200,230)
trigger3 = time = [260,270)
trigger4 = time = [280,290)
trigger5 = time >= 290
trigger5 = time%20 = 0
x = -200 * const(size.xscale)

[State 0, TargetState]
type = TargetState
trigger1 = time = 80
trigger2 = time = 140
trigger3 = time = 200
trigger4 = time = 240
trigger5 = time = 260
trigger6 = time = 270
trigger7 = time = 280
trigger8 = time >= 290
trigger8 = (time-1)%10 = 0
value = 3060
ignorehitpause = 1

[State 0, TargetState]
type = TargetState
triggerall = EnemyNear(Var(58)),MoveType != H
trigger1 = time != 80
trigger1 = time != 140
trigger1 = time != 200
trigger1 = time != 240
trigger1 = time != 260
trigger1 = time != 270
trigger1 = time != 280
trigger1 = !((time >= 290) && ((time-1)%10 = 0))
value = 3050
ignorehitpause = 1

[State 1500:            Projectile, 2]
type             = Projectile
trigger1         = palno = 12
projid           = 3000
projanim         = 2400
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 0
projremovetime   = 1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = 0,0
velocity         = 0, 0
supermovetime    = 9999
pausemovetime    = 9999
attr             = A, HP
hitflag          = MAFDP
animtype         = Hard
priority         = 7, Hit
damage           = 25, 25
fall.damage      = ifelse(palno=12,2147483647,0)
pausetime        = 0, 8
sparkno          = -1
guard.sparkno    = -1
hitsound         = -1;S7, 1
guardsound       = -1;S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -12.5 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 2400
getpower         = 0,0
kill             = 0
guard.kill       = 0

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno >= 7
reversal.attr = SCA, AA,AP,AT
fall.damage = ifelse(palno=12,2147483647,0)
sparkno = -1
hitsound = -1
numhits = 0
ID = 3000

[State 0, TargetLifeAdd]
type = TargetLifeAdd
trigger1 = time = 80
trigger2 = time = 140
trigger3 = time = 200
trigger4 = time = 240
trigger5 = time = 260
trigger6 = time = 270
trigger7 = time = 280
trigger8 = time >= 290
trigger8 = (time-1)%10 = 0
value = -10
kill = 0
absolute = 1
ignorehitpause = 1

[State 0, TargetPowerAdd]
type = TargetPowerAdd
trigger1 = palno = 12
value = -Enemy,PowerMax
ignorehitpause = 1

[State 0, ChangeState]
type = ChangeState
trigger1 = time >= 480
value = 3025

;------------------------------------------------------------------------------;
[Statedef 3025]
type        = S
movetype    = A
physics     = S
ctrl        = 0
velset      = 0,0
sprpriority = 2

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = timerfreeze
flag2 = nobardisplay
flag3 = NoMusic
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = time < 32
value = 3025
elem = 1

[State 0, ChangeAnim]
type = ChangeAnim
triggerall = Anim = 3025
triggerall = AnimElemTime(5) > 0
trigger1 = !(EnemyNear(Var(58)),MoveType = H && EnemyNear(Var(58)),StateNo = 3095)
trigger1 = time <= 300
value = 3025
elem = 5

[State 0, ChangeAnim]
type = ChangeAnim
triggerall = Anim = 3025
triggerall = AnimElemTime(5) > 0 && AnimElemTime(6) < 0
trigger1 = EnemyNear(Var(58)),MoveType = H && EnemyNear(Var(58)),StateNo = 3095
value = 3025
elem = 6

[State explod];�n��
type = Explod
trigger1 = time = 0
anim = 3034
id = 3001
sprpriority = 7
postype = left
pos = 0,0
bindtime = -1
removetime = -2
supermovetime = 9999
pausemovetime = 9999
ignorehitpause = 0
persistent = 0
under = 0
ownpal = 1
ontop = 1
scale = 2,2

[State explod]
type = Explod
trigger1 = AnimElem = 3
anim = 3030
id = 3030
sprpriority = 12
postype = left
pos = 0,0
bindtime = -1
supermovetime = 999
pausemovetime = 999
ignorehitpause = 0
persistent = 0
under = 0
ownpal = 1
ontop = 0
scale = 0.833,1.075

[State explod]
type = Explod
trigger1 = AnimElem = 3
anim = 3031
id = 3031
sprpriority = 13
postype = left
pos = 0,0
bindtime = -1
supermovetime = 999
pausemovetime = 999
ignorehitpause = 0
persistent = 0
under = 0
ownpal = 1
ontop = 1
scale = 0.833,1.075

;------[ Effects ]-------;

[State 1105:            Fire]
type        = Explod
trigger1    = AnimElem = 2
anim        = 7010
id          = 7010
postype     = p1
pos         = Floor(204 * const(size.xscale)), Floor(-158 * const(size.yscale))
ownpal      = 1
sprpriority = 5
bindtime    = -1
scale       = const(size.xscale), const(size.yscale)

[State 1105:            Fire Spark]
type        = Explod
trigger1    = AnimElem = 2
anim        = 7011
id          = 7011
postype     = p1
pos         = Floor(0 * const(size.xscale)), Floor(0 * const(size.yscale))
ownpal      = 1
sprpriority = 3
scale       = const(size.xscale), const(size.yscale)
bindtime    = -1

[State 1105:            Cartridge]
type        = Explod
trigger1    = AnimElem = 3
anim        = 7005
id          = 7005
postype     = p1
pos         = Floor(0 * const(size.xscale)), Floor(-158 * const(size.yscale))
ownpal      = 1
sprpriority = 3
vel         = -4, -5
scale       = const(size.xscale), const(size.yscale)
accel       = 0, const(movement.yaccel)

[State 1105:            Drop Gun]
type        = Helper
trigger1    = AnimElem = 6
helpertype  = Normal
name        = "Gun"
stateno     = 7000
id          = 7000
postype     = p1
pos         = Floor(9 * const(size.xscale)), Floor(-114 * const(size.yscale))
ownpal      = 1
sprpriority = 2
size.xscale = const(size.xscale)
size.yscale = const(size.yscale)

[State 20210:           Fire Dust]
type        = Explod
trigger1    = AnimElemTime(2) = 1
anim        = 6010 + Random % 8
id          = 3025
postype     = p2
pos         = 0, ceil(-120 * const(size.yscale))
bindtime    = 1
removetime  = -2
ownpal      = 1
sprpriority = 7
scale       = 2.0 * const(size.xscale), 2.0 * const(size.yscale)
supermovetime    = 9999
pausemovetime    = 9999

[State 0, Turn]
type = Turn
trigger1 = Pos X < 0
trigger1 = facing = -1
trigger2 = Pos X > 0
trigger2 = facing = 1
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 1500:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 0, 203+random%2
channel  = 0

[State 1100:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 3, 13

[State 1100:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 3, 15

[State 1100:            SE, 1]
type     = PlaySnd
trigger1 = AnimElemTime(2) = 1
value    = 7, 11

[State 1100:            SE, 1]
type     = PlaySnd
trigger1 = time = 90
value    = 3000, 0

;------[ Movement ]-------;

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 1105:            Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(2) = 8
x        = -15 * const(size.xscale)

[State 0, PosSet]
type = PosSet
trigger1 = time = 0
x = 220 * const(size.xscale) * ifelse(random<=500,1,-1)
y = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 0,1
ignorehitpause = 1

[State 0, TargetState]
type = TargetState
trigger1 = AnimElemTime(2) <= 0
trigger1 = EnemyNear(Var(58)),StateNo != 3070 || EnemyNear(Var(58)),MoveType != H
value = 3070

[State 0, TargetState]
type = TargetState
trigger1 = AnimElemTime(2) > 0
trigger1 = time < 216
trigger1 = EnemyNear(Var(58)),StateNo != 3080 || EnemyNear(Var(58)),MoveType != H
value = 3080

[State 0, TargetState]
type = TargetState
trigger1 = time >= 216
trigger1 = (EnemyNear(Var(58)),StateNo != [3090,3095]) || EnemyNear(Var(58)),MoveType != H
value = 3090

[State 1500:            Projectile, 2]
type             = Projectile
trigger1         = palno = 12
projid           = 3000
projanim         = 2400
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 0
projremovetime   = 1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = 0,0
velocity         = 0, 0
supermovetime    = 9999
pausemovetime    = 9999
attr             = A, HP
hitflag          = MAFDP
animtype         = Hard
priority         = 7, Hit
damage           = 25, 25
fall.damage      = ifelse(palno=12,2147483647,0)
pausetime        = 0, 8
sparkno          = -1
guard.sparkno    = -1
hitsound         = -1;S7, 1
guardsound       = -1;S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -12.5 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 2400
getpower         = 0,0
kill             = 0
guard.kill       = 0

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno >= 7
reversal.attr = SCA, AA,AP,AT
fall.damage = ifelse(palno=12,2147483647,0)
sparkno = -1
hitsound = -1
numhits = 0
ID = 3000

[State 0, TargetLifeAdd]
type = TargetLifeAdd
trigger1 = AnimElemTime(2) = 1
value = -20
kill = 0
absolute = 1
ignorehitpause = 1

[State 0, TargetLifeAdd]
type = TargetLifeAdd
trigger1 = AnimElemTime(6) >= 0
value = -EnemyNear(Var(58)),LifeMax
kill = 1
absolute = 1
ignorehitpause = 1

[State 0, TargetPowerAdd]
type = TargetPowerAdd
trigger1 = palno = 12
value = -Enemy,PowerMax
ignorehitpause = 1

[State 0, ChangeState]
type = ChangeState
trigger1 = AnimTime = 0
value = 1000
