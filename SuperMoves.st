; vim: set ts=4 sw=4 sts=4 expandtab: =========================================;
;                  [ ルナ・姫木 from ヴァンガードプリンセス ]                  ;
;==============================================================================;

;==============================================================================;
; リロード
;==============================================================================;
;------------------------------------------------------------------------------;
; リロード
;------------------------------------------------------------------------------;
[Statedef 1000]
type     = S
movetype = I
physics  = S
anim     = 1000
ctrl     = 0

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 7
value = SCA
ignorehitpause = 1

;-------[ Misc ]-------;

[State 1000:            Power Recover, 1]
type       = PowerAdd
triggerall = AnimElem = 4
trigger1   = PrevStateNo = 1505
trigger2   = PrevStateNo = 1515
value      = 150

[State 1000:            Power Recover, 2]
type       = PowerAdd
triggerall = AnimElem = 4
trigger1   = PrevStateNo = 1525
trigger2   = PrevStateNo = 1535
trigger3   = PrevStateNo = 1565
trigger4   = PrevStateNo = 1575
value      = 225

[State 1000:            Power Recover, 3]
type       = PowerAdd
triggerall = AnimElem = 4
trigger1   = PrevStateNo = 1545
trigger2   = PrevStateNo = 1555
value      = 315

;-------[ Sounds ]-------;

[State 1000:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = 3, 11

;-------[ States ]-------;

[State 1000:            Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1

;------------------------------------------------------------------------------;
; 起き上がり
;------------------------------------------------------------------------------;
[Statedef 1010]
type     = C
movetype = I
physics  = C
anim     = 1010
ctrl     = 0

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

;-------[ Movement ]-------;

[State 1010:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 5
statetype = A
movetype  = I
physics   = N

;-------[ States ]-------;

[State 1010:            Landing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 52


;==============================================================================;
; ガンポートロア
;==============================================================================;
;------------------------------------------------------------------------------;
; ガンポートロア (通常)
;------------------------------------------------------------------------------;
[Statedef 1100]
type        = S
movetype    = A
physics     = S
anim        = ifelse(palno>=7,1101,1100)
ctrl        = 0
sprpriority = 1
poweradd    = ifelse((PrevStateNo=[150,155]),-1000,0)

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno < 7
trigger1 = AnimElemTime(8) < 0
value = ,AA
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 7
value = SCA
ignorehitpause = 1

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
triggerall               = !NumTarget(1101)
trigger1                 = AnimElemTime(8) > 0
trigger1                 = AnimElemTime(9) < 0
attr                     = S, SA
hitflag                  = MAFDP
guardflag                = L
animtype                 = Up
priority                 = 7, Hit
damage                   = 45, 10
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
id                       = 1101
getpower                 = 150, 75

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
trigger1 = AnimElemTime(8) > 0
trigger1 = AnimElemTime(9) < 0
trigger1 = MoveHit = 1
trigger1 = EnemyNear,StateNo != 4910 && EnemyNear,StateNo != 4912
value = ifelse(var(20),4910,4912)
ignorehitpause = 1

;-------[ Powers ]-------;

[State 901:         Power Add]
type     = PowerAdd
triggerall = MoveContact = 1
trigger1 = AnimElemTime(8) < 0
trigger2 = AnimElemTime(9) > 0
value    = 60
ignorehitpause = 1

;-------[ States ]-------;

[State 1100:            Fire]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1105
ctrl     = 0

;------------------------------------------------------------------------------;
; ガンポートロア (Fire)
;------------------------------------------------------------------------------;
[Statedef 1105]
type        = S
movetype    = A
physics     = S
anim        = 1105
ctrl        = 0
sprpriority = 1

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

[State 1105:            Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(2) = 8
x        = -15 * const(size.xscale)

[State 1105:            AttackDist, 1]
type     = AttackDist
trigger1 = AnimElemTime(3) < 0
value    = Floor(4 * sysfvar(0))

[State 1105:            AttackDist, 2]
type     = AttackDist
trigger1 = AnimElemTime(3) >= 0
value    = 0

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

;------[ Hit Defs ]-------;

[State 1105:            Projectile, 1]
type              = Projectile
trigger1          = AnimElem = 2
projid            = 1105
projanim          = 7015
projremanim       = -1
projcancelanim    = -1
projhitanim       = -1
projremovetime    = 8
projremove        = 0
projhits          = 1
projpriority      = 999
offset            = Floor(204 * const(size.xscale)), Floor(-158 * const(size.yscale))
velocity          = 0, 0
animtype          = Hard
attr              = S, SP
damage            = 160, 16
hitflag           = MAFDP
guardflag         = M
pausetime         = 0, 8
sparkno           = S6010 + Random % 8
guard.sparkno     = S6061
sparkxy           = Ceil(P2Dist X - (204 * const(size.xscale))), 0
hitsound          = S7, 11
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
getpower          = 240, 48

;------[ States ]-------;

[State 1105:            Reload]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1000
ctrl     = 0


;==============================================================================;
; チャームバレット
;==============================================================================;
[Statedef 1200]
type        = S
movetype    = I
physics     = S
anim        = 1200
ctrl        = 0
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 7
value = SCA
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 6
value    = 0, 1001
channel  = 0

[State 1200:            SE, 1, Drop Guns]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 6, 7

;-------[ Effects ]-------;

[State 1200:            Drop Guns, 1]
type        = Explod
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

;-------[ Projectile ]-------;

[State 1200:            Heart]
type        = Helper
trigger1    = palno != 12
trigger1    = AnimElem = 9
helpertype  = Normal
name        = "Heart"
stateno     = 7020
id          = 7020
postype     = p1
pos         = Floor(105 * const(size.xscale)), Floor(-160 * const(size.yscale))
ownpal      = 1
sprpriority = 3
size.xscale = const(size.xscale)
size.yscale = const(size.yscale)

[State 1200:            Heart]
type        = Helper
trigger1    = palno = 12
trigger1    = AnimElem = 9
helpertype  = player
name        = "Heart"
stateno     = 7020
id          = 7020
postype     = p1
pos         = Floor(105 * const(size.xscale)), Floor(-160 * const(size.yscale))
ownpal      = 1
sprpriority = 3
size.xscale = const(size.xscale)
size.yscale = const(size.yscale)

;-------[ States ]-------;

[State 1200:            Reload]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1000
ctrl     = 0


;==============================================================================;
; ブラストレイン
;
; var(40)   : 技レベル (0 - 2)
;==============================================================================;
;------------------------------------------------------------------------------;
; ブラストレイン (弱)
;------------------------------------------------------------------------------;
[Statedef 1300]
type        = U
movetype    = I
physics     = U
anim        = 1300
ctrl        = 0
poweradd    = 150
velset      = 0,0
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = time < 7
trigger2 = palno = [7,11]
trigger2 = NumExplod(7580)
trigger3 = palno = 12
value = SCA

;-------[ Sounds ]-------;

[State 1350:            SE, 1, Jump]
type     = PlaySnd
trigger1 = StateType != A
trigger1 = AnimElem = 3
value    = 9, 6

[State 1350:            SE, 2, Jump]
type     = PlaySnd
trigger1 = StateType = A
trigger1 = AnimElem = 3
value    = 6, 107

;-------[ Movement ]-------;

[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 1350:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 3
statetype = A
physics   = N

[State 1350:            Vel, 1, Jump]
type     = VelSet
trigger1 = AnimElem = 3
x        = (8.75 + var(40) * 3.75) * const(size.xscale)
y        = const(velocity.jump.y) * 0.8

[State 1350:            Gravity, 1]
type     = Gravity
trigger1 = AnimElemTime(3) > 0

;-------[ Effects ]-------;

[State 1350:            Fire, 1]
type        = Explod
triggerall  = Pos Y < 0
trigger1    = AnimElem = 3
anim        = 7580
id          = 7580
postype     = p1
pos         = -40 * const(size.xscale), -50 * const(size.yscale)
ownpal      = 1
scale       = 1.5 * const(size.xscale), 1.5 * const(size.yscale)
facing     = -1
bindtime    = 1
sprpriority = 4

;-------[ States ]-------;

[State 1350:            Fall]
type     = ChangeState
trigger1 = Pos Y >= 0 && Vel Y > 0
value    = 52

;------------------------------------------------------------------------------;
; ブラストレイン 攻撃
;------------------------------------------------------------------------------;
[Statedef 1350]
type        = U
movetype    = A
physics     = N
anim        = 1350
ctrl        = 0
poweradd    = ifelse((PrevStateNo=[150,155]),-1000,150)
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = time < 10
trigger2 = palno = [7,10]
trigger2 = NumExplod(7580) || NumExplod(6200)
trigger3 = palno >= 11
value = SCA

;-------[ Vars ]-------;

[State 1350:            Fire Flag]
type     = VarSet
trigger1 = Time = 0
v        = 49
value    = (var(27) != 0)

;-------[ Sounds ]-------;

[State 1350:            SE, 2, Jump 2]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 9, 24

[State 1350:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElem = 5
trigger2   = AnimElem = 7
trigger3   = AnimElem = 9
trigger4   = AnimElem = 11
value      = 3, 14
channel    = 3
volume     = 255

[State 1350:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElem = 5
trigger2   = AnimElem = 7
trigger3   = AnimElem = 9
trigger4   = AnimElem = 11
value      = 3, 10
volume     = 255

[State 1350:            SE, 4, Fire, Empty]
type       = PlaySnd
triggerall = !var(49)
trigger1   = AnimElem = 5
trigger2   = AnimElem = 7
trigger3   = AnimElem = 9
trigger4   = AnimElem = 11
value      = 3, 11
channel    = 3
volume     = 255

[State 1350:            Vel, 2, Jump 2]
type     = VelSet
triggerall = var(40) < 2
trigger1 = AnimElem = 1
x        = (-6.25+6.25*(var(40)=1)) * const(size.xscale)
y        = const(velocity.airjump.y)

[State 1350:            Vel, 2, Jump 2]
type     = VelSet
triggerall = var(40) = 2
trigger1 = AnimElem = 1
x        = ifelse(PrevStateNo = 1300 , Vel X , 6.25 * const(size.xscale)) 
y        = ifelse(PrevStateNo = 1300 , 0.75 * const(velocity.airjump.y) , const(velocity.airjump.y))

[State 1350:            Gravity, 1]
type     = Gravity
trigger1 = 1

;-------[ Effects ]-------;

[State 1350:            Fire, 1]
type        = Explod
trigger1    = var(40) = 0 || var(40) = 2
trigger1    = time = 0
anim        = 7580
id          = 7580
postype     = p1
pos         = -30 * const(size.xscale), 0 * const(size.yscale)
ownpal      = 1
scale       = 1.5 * const(size.xscale), 1.5 * const(size.yscale)
facing      = ifelse(!var(40),1,-1)
bindtime    = 1
sprpriority = 4

[State 1350:            Fire, 1]
type        = Explod
trigger1    = var(40) = 1
trigger1    = time = 0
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
triggerall  = var(49)
trigger1    = AnimElem = 6
trigger2    = AnimElem = 10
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
triggerall  = var(49)
trigger1    = AnimElem = 8
trigger2    = AnimElem = 12
anim        = 7032
id          = 7032
postype     = p1
pos         = Floor(80 * const(size.xscale)), Floor(-85 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = -1
bindtime    = 1
sprpriority = 4

[State 600:             Hit Def, 1]
type             = HitDef
triggerall       = palno < 11
trigger1         = AnimElem = 3
attr             = A, SA
hitflag          = MAF
guardflag        = H
animtype         = Hard
priority         = 4, Hit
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
getpower         = 60, 24

[State 600:             Hit Def, 1]
type             = HitDef
triggerall       = palno >= 11
trigger1         = AnimElem = 3
attr             = , SA
hitflag          = MAF
guardflag        = H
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
getpower         = 60, 24

;-------[ Projectiles ]-------;

[State 1350:            Projectile, 1]
type             = Projectile
triggerall       = var(49)
trigger1         = AnimElem = 5
trigger2         = AnimElem = 9
projid           = 7110
projanim         = 7110 + var(40)
projhitanim      = -1
projremanim      = 7035
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(70 * const(size.xscale)), Floor(-156 * const(size.yscale))
velocity         = Ceil((64 + (var(40) * 16)) * const(size.xscale)), Ceil(96 * const(size.yscale))
remvelocity      = 0, 0
attr             = A, SP
hitflag          = MAFD
guardflag        = HA
animtype         = Medium
priority         = 4, Hit
damage           = 32, 3
pausetime        = 8, 8
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 18
ground.slidetime = 19
ground.velocity  = -20.0 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), 12.5 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1300
getpower         = 60, 24

[State 1350:            Projectile, 2]
type             = Projectile
triggerall       = var(49)
trigger1         = AnimElem = 7
trigger2         = AnimElem = 11
projid           = 7110
projanim         = 7110 + var(40)
projhitanim      = -1
projremanim      = 7035
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(42 * const(size.xscale)), Floor(-156 * const(size.yscale))
velocity         = Ceil((64 + (var(40) * 16)) * const(size.xscale)), Ceil(96 * const(size.yscale))
remvelocity      = 0, 0
attr             = A, SP
hitflag          = MAFD
guardflag        = HA
animtype         = Medium
priority         = 4, Hit
damage           = 32, 3
pausetime        = 8, 8
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 18
ground.slidetime = 19
ground.velocity  = -20.0 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), 12.5 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1300
getpower         = 60, 24

;-------[ States ]-------;

[State 1350:            Fall]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 50
ctrl     = 1

;==============================================================================;
; リボルバーメゾット ==> 構え派生
;==============================================================================;
;------------------------------------------------------------------------------;
; 構え1 移行
;------------------------------------------------------------------------------;
[Statedef 1500]
type     = S
movetype = I
physics  = S
anim     = 1500
ctrl     = 0
poweradd = 225

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,11]
value = ,AP
time = 4
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
time = 4
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 1500:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1500:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 9
value    = 3, 11

;-------[ Movement ]------;

[State 1500:            Pos, 1]
type     = PosAdd
trigger1 = AnimElem = 2
x        = Floor(36 * const(size.xscale))

[State 1500:            Pos, 2]
type     = PosAdd
trigger1 = AnimElem = 3
x        = Floor(22 * const(size.xscale))

[State 1500:            Pos, 3]
type     = PosAdd
trigger1 = AnimElem = 4
x        = Floor(11 * const(size.xscale))

[State 1500:            Pos, 4]
type     = PosAdd
trigger1 = AnimElem = 8
x        = Floor(28 * const(size.xscale))

[State 1500:            Pos, 5]
type     = PosAdd
trigger1 = AnimElem = 9
x        = Floor(60 * const(size.xscale))

;-------[ States ]-------;

[State 1500:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1505
ctrl     = 0

;------------------------------------------------------------------------------;
; リボルバーメゾット (壱)
;------------------------------------------------------------------------------;
[Statedef 1501]
type     = S
movetype = A
physics  = S
anim     = 1502
ctrl     = 0
poweradd = ifelse((PrevStateNo=[150,155]),-1000,0)

;-------[ Vars ]-------;

[State 1500:            Fire Flag]
type     = VarSet
trigger1 = Time = 0
v        = 49
value    = (var(27) != 0)

[State 1500:            Last Flag]
type     = VarSet
trigger1 = Time = 0
v        = 48
value    = (var(27) = 1 && var(28))     ; 金カラー時は常時Last-Shooting

;-------[ Sounds ]-------;

[State 1500:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 1
value    = 0, 205
channel  = 0

[State 1500:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1500:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 4
trigger2 = AnimElem = 9
value    = 3, 11

[State 1500:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(4) = 0
trigger2   = AnimElemTime(9) = 0
value      = 3, 14
channel    = 3
volume     = 255

[State 1500:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(4) = 0
trigger2   = AnimElemTime(9) = 0
value      = 3, 10
volume     = 255

;-------[ Movement ]------;

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno = [1,6]
trigger1 = !var(8)
value    = ,AT
time     = 4
ignorehitpause = 1

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno = [1,6]
trigger1 = var(8)
value    = ,AT,AP
time     = 4
ignorehitpause = 1

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno >= 7
trigger2 = palno < 7
trigger2 = PrevStateNo = [150,155]
trigger2 = AnimElemTime(4) <= 0
value    = SCA
time     = 1+4*(palno>=11)
ignorehitpause = 1

[State 1500:            Dist]
type     = AttackDist
trigger1 = 1
value    = Floor(sysfvar(0))

[State 1500:            Pos, 1]
type     = PosAdd
trigger1 = AnimElem = 2
x        = Floor(36 * const(size.xscale))

[State 1500:            Pos, 2]
type     = PosAdd
trigger1 = AnimElem = 3
x        = Floor(22 * const(size.xscale))

[State 1500:            Pos, 3]
type     = PosAdd
trigger1 = AnimElem = 4
x        = Floor(11 * const(size.xscale))

[State 1500:            Pos, 4]
type     = PosAdd
trigger1 = AnimElem = 8
x        = Floor(28 * const(size.xscale))

[State 1500:            Pos, 5]
type     = PosAdd
trigger1 = AnimElem = 9
x        = Floor(60 * const(size.xscale))

;-------[ Effects ]--------;

[State 1500:            Fire, 1]
type        = Explod
triggerall  = var(49)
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
triggerall  = var(49)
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
triggerall  = var(49)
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
triggerall  = var(49)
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

[State 901:         Light]
type          = Explod
triggerall    = var(49)
triggerall    = var(48)
trigger1      = projhittime(7100) = 1
trigger1      = AnimElemTime(9) > 0
anim          = 7055
id            = 7055
postype       = p2
pos           = 0, Floor(-110 * const(size.yscale))
scale         = 1.25 * const(size.xscale), 1.25 * const(size.yscale)
ownpal        = 1
bindtime      = 1
sprpriority   = 99

[State 0, PlaySnd]
type = PlaySnd
triggerall = var(49)
triggerall = var(48)
trigger1   = projhittime(7100) = 1
trigger1   = AnimElemTime(9) > 0
value      = S7055,0

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno < 11
trigger1         = AnimElem = 4
trigger2         = AnimElem = 9
attr             = S, SA
hitflag          = MAF
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 50, 0
pausetime        = 0, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-180 * const(size.yscale))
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
fall.recover     = 0
id               = 210
getpower         = 60, 30

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno >= 11
trigger1         = AnimElem = 4
trigger2         = AnimElem = 9
attr             = , SA
hitflag          = MAF
guardflag        = MA
animtype         = Medium
priority         = 7, Hit
damage           = 50, 0
pausetime        = 0, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-180 * const(size.yscale))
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
fall.recover     = 0
id               = 210
getpower         = 60, 30

;-------[ Projectiles ]-------;

[State 1500:            Projectile, 1]
type             = Projectile
triggerall       = var(49)
triggerall       = !var(48)         ; Not Last
trigger1         = AnimElem = 4
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(72 * const(size.xscale)), Floor(-220 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 50, 5
pausetime        = 0, 8
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1502
getpower         = 60, 30

[State 1500:            Projectile, 1, Last]
type             = Projectile
triggerall       = var(49)
triggerall       = var(48)          ; Last
trigger1         = AnimElem = 4
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(72 * const(size.xscale)), Floor(-220 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
animtype         = Medium
priority         = 4, Hit
damage           = 50, 5
pausetime        = 0, 8
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -15.0 * const(size.xscale), -12.5 * const(size.yscale)
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall             = 1
fall.recover     = 0
id               = 1502
getpower         = 90, 45

[State 1500:            Projectile, 2]
type             = Projectile
triggerall       = var(49)
triggerall       = !var(48)
trigger1         = AnimElem = 9
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(72 * const(size.xscale)), Floor(-156 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 52, 5
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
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
id               = 1502
getpower         = 60, 30

[State 1500:            Projectile, 2]
type             = Projectile
triggerall       = var(49)
triggerall       = var(48)
trigger1         = AnimElem = 9
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(72 * const(size.xscale)), Floor(-156 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
animtype         = Medium
priority         = 4, Hit
damage           = 52, 5
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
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
id               = 1502
p2stateno        = 5411
p2facing         = 1
getpower         = 90, 45

;-------[ States ]-------;

[State 1500:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1505
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え1 待機
;------------------------------------------------------------------------------;
[Statedef 1505]
type     = S
movetype = I
physics  = S
anim     = 1505
ctrl     = 0

;-------[ Null ]-------;

[State 1505:            Null]
type     = Null
trigger1 = 0

;-------[ States ]-------;


;------------------------------------------------------------------------------;
; 構え2 移行
;------------------------------------------------------------------------------;
[Statedef 1510]
type     = S
movetype = I
physics  = S
anim     = 1511
ctrl     = 0
poweradd = 225

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,11]
value = ,AP
time = 4
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
time = 4
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 1510:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1510:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 8
value    = 3, 11

;-------[ Movement ]-------;

[State 1510:            Pos, 0]
type     = PosAdd
trigger1 = AnimElem = 1
trigger1 = PrevStateNo = 1205
x        = Floor(-30 * const(size.xscale))

[State 1510:            Pos, 1]
type     = PosAdd
trigger1 = AnimElem = 2
x        = Floor(-42 * const(size.xscale))

[State 1510:            Pos, 2]
type     = PosAdd
trigger1 = AnimElem = 4
x        = Floor(-15 * const(size.xscale))

[State 1510:            Pos, 3]
type     = PosAdd
trigger1 = AnimElem = 7
x        = Floor(-65 * const(size.xscale))

[State 1510:            Pos, 4]
type     = PosAdd
trigger1 = AnimElem = 8
x        = Floor(-91 * const(size.xscale))

;-------[ States ]-------;

[State 1510:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1515
ctrl     = 0

;------------------------------------------------------------------------------;
; リボルバーメゾット 弐
;------------------------------------------------------------------------------;
[Statedef 1511]
type        = S
movetype    = A
physics     = S
anim        = 1512
ctrl        = 0
sprpriority = 1
poweradd = ifelse((PrevStateNo=[150,155]),-1000,0)

;-------[ Vars ]-------;

[State 1200:            Fire Flag]
type     = VarSet
trigger1 = Time = 0
v        = 49
value    = (var(27) != 0)

;-------[ Sounds ]-------;

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 6
value    = 0, 201
channel  = 0

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 8
value    = 3, 11

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(8) = 0
trigger2   = AnimElemTime(9) = 0
trigger3   = AnimElemTime(10) = 0
trigger4   = AnimElemTime(11) = 0
value      = 3, 14
channel    = 3
volume     = 255

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(8) = 0
trigger2   = AnimElemTime(9) = 0
trigger3   = AnimElemTime(10) = 0
trigger4   = AnimElemTime(11) = 0
value      = 3, 10
volume     = 255

;-------[ Movement ]-------;

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno = [1,6]
trigger1 = !var(8)
value    = ,AT
time     = 4
ignorehitpause = 1

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno = [1,6]
trigger1 = var(8)
value    = ,AT,AP
time     = 4
ignorehitpause = 1

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno >= 7
trigger2 = palno < 7
trigger2 = PrevStateNo = [150,155]
trigger2 = AnimElemTime(8) <= 0
value    = SCA
time     = 1+4*(palno>=11)
ignorehitpause = 1

[State 1210:            Pos, 0]
type     = PosAdd
trigger1 = AnimElem = 1
trigger1 = PrevStateNo = 1205
x        = Floor(-30 * const(size.xscale))

[State 1210:            Pos, 1]
type     = PosAdd
trigger1 = AnimElem = 2
x        = Floor(-42 * const(size.xscale))

[State 1210:            Pos, 2]
type     = PosAdd
trigger1 = AnimElem = 4
x        = Floor(-15 * const(size.xscale))

[State 1210:            Pos, 3]
type     = PosAdd
trigger1 = AnimElem = 7
x        = Floor(-65 * const(size.xscale))

[State 1210:            Pos, 4]
type     = PosAdd
trigger1 = AnimElem = 8
x        = Floor(-91 * const(size.xscale))

;-------[ Effects ]--------;

[State 1300:            Fire, 1]
type        = Explod
triggerall  = var(49)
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
triggerall  = var(49)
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

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno < 11
trigger1         = AnimElem = 2
attr             = S, SA
hitflag          = MAF
guardflag        = L
animtype         = Light
priority         = 3, Hit
damage           = 25, 0
pausetime        = 0, 9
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
fall.recover     = 0
id               = 200
getpower         = 75, 35

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno < 11
trigger1         = AnimElem = 8
attr             = S, SA
hitflag          = MAF
guardflag        = L
animtype         = Medium
priority         = 4, Hit
damage           = 40, 0
pausetime        = 0, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -30, Floor(-80 * const(size.yscale))
hitsound         = S7, 4
guardsound       = S8, 1
ground.type      = Low
ground.slidetime = 18
ground.hittime   = 17
ground.velocity  = 17.5 * const(size.xscale), 0
guard.ctrltime   = 16
air.type         = Low
air.hittime      = 17
air.velocity     = 10.0 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 410
getpower         = 110, 55

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno >= 11
trigger1         = AnimElem = 2
attr             = , SA
hitflag          = MAF
guardflag        = L
animtype         = Light
priority         = 7, Hit
damage           = 25, 0
pausetime        = 0, 9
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
fall.recover     = 0
id               = 200
getpower         = 75, 35

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno >= 11
trigger1         = AnimElem = 8
attr             = , SA
hitflag          = MAF
guardflag        = L
animtype         = Medium
priority         = 7, Hit
damage           = 40, 0
pausetime        = 0, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-10 * const(size.yscale))
hitsound         = S7, 4
guardsound       = S8, 1
ground.type      = Low
ground.slidetime = 18
ground.hittime   = 17
ground.velocity  = 17.5 * const(size.xscale), 0
guard.ctrltime   = 16
air.type         = Low
air.hittime      = 17
air.velocity     = 10.0 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 410
getpower         = 110, 55

;-------[ Hit Defs ]-------;

[State 1300:            Projectile, 1]
type             = Projectile
triggerall       = var(49)
trigger1         = AnimElem = 8
trigger2         = AnimElem = 10
projid           = 7100
projanim         = 7101
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(64 * const(size.xscale)), Floor(-152 * const(size.yscale))
velocity         = Ceil(102 * const(size.xscale)), Floor(-102 * const(size.yscale))
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = M
animtype         = Medium
priority         = 4, Hit
damage           = 47, 4
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1512
getpower         = 30, 15

[State 1300:            Projectile, 2]
type             = Projectile
triggerall       = var(49)
trigger1         = AnimElem = 9
trigger2         = AnimElem = 11
projid           = 7100
projanim         = 7101
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(-36 * const(size.xscale)), Floor(-152 * const(size.yscale))
velocity         = Ceil(102 * const(size.xscale)), Floor(-102 * const(size.yscale))
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = M
animtype         = Medium
priority         = 4, Hit
damage           = 47, 4
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1512
getpower         = 30, 15

;-------[ States ]-------;

[State 1200:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1515
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え2 待機
;------------------------------------------------------------------------------;
[Statedef 1515]
type     = S
movetype = I
physics  = S
anim     = 1515
ctrl     = 0

;-------[ Null ]-------;

[State 1515:            Null]
type     = Null
trigger1 = 0

;-------[ States ]-------;


;------------------------------------------------------------------------------;
; 構え3 移行
;------------------------------------------------------------------------------;
[Statedef 1520]
type     = S
movetype = I
physics  = S
anim     = 1520
ctrl     = 0
poweradd = 245

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,11]
value = ,AP
time = 4
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
time = 4
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = 3, 11

;-------[ Movement ]-------;

;-------[ States ]-------;

[State 1200:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1525
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え3 射撃
;------------------------------------------------------------------------------;
[Statedef 1521]
type        = S
movetype    = A
physics     = S
anim        = 1520
ctrl        = 0
sprpriority = 1

;-------[ Vars ]-------;

[State 1200:            Fire Flag]
type     = VarSet
trigger1 = Time = 0
v        = 49
value    = (var(27) != 0)

[State 1200:            Last Flag]
type     = VarSet
trigger1 = Time = 0
v        = 48
value    = (var(27) = 1 && var(28))     ; 金カラー時は常時Last-Shooting

;-------[ Sounds ]-------;

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 0, 203
channel  = 0

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = 3, 11

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(4) = 0
value      = 3, 14
channel    = 3
volume     = 255

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(4) = 0
value      = 3, 10
volume     = 255

;-------[ Movement ]-------;

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,10]
value = ,AP
time = 5
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 11
value = SCA
time = 5
ignorehitpause = 1

;-------[ Effects ]--------;

[State 1300:            Fire, 1]
type        = Explod
triggerall  = var(49)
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
triggerall  = var(49)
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
triggerall  = var(49)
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
triggerall  = var(49)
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

[State 901:         Light]
type          = Explod
triggerall    = var(49)
triggerall    = var(48)
trigger1      = projhittime(7100) = 1
anim          = 7055
id            = 7055
postype       = p2
pos           = 0, Floor(-250 * const(size.yscale))
scale         = 1.25 * const(size.xscale), 1.25 * const(size.yscale)
ownpal        = 1
bindtime      = 1
sprpriority   = 99

[State 0, PlaySnd]
type = PlaySnd
triggerall = var(49)
triggerall = var(48)
trigger1   = projhittime(7100) = 1
value      = S7055,0

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno < 11
trigger1         = AnimElem = 4
attr             = S, SA
hitflag          = MAF
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 50, 0
pausetime        = 0, 16
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-260 * const(size.yscale))
hitsound         = S7, 1
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 19
ground.hittime   = 18
ground.velocity  = ifelse(P2Dist X<0,20.0,-20.0) * const(size.xscale), 0
guard.ctrltime   = 17
air.type         = High
air.hittime      = 18
air.velocity     = ifelse(P2Dist X<0,11.25,-11.25) * const(size.xscale), -5.0 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 210
getpower         = 110, 55

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno >= 11
trigger1         = AnimElem = 4
attr             = , SA
hitflag          = MAF
guardflag        = MA
animtype         = Medium
priority         = 7, Hit
damage           = 50, 0
pausetime        = 0, 16
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-260 * const(size.yscale))
hitsound         = S7, 1
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 19
ground.hittime   = 18
ground.velocity  = ifelse(P2Dist X<0,20.0,-20.0) * const(size.xscale), 0
guard.ctrltime   = 17
air.type         = High
air.hittime      = 18
air.velocity     = ifelse(P2Dist X<0,11.25,-11.25) * const(size.xscale), -5.0 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 210
getpower         = 110, 55

;-------[ Hit Defs ]-------;

[State 1300:            Projectile, 1]
type             = Projectile
triggerall       = var(49)
triggerall       = !var(48)         ; Not Last
trigger1         = AnimElem = 4
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(118 * const(size.xscale)), Floor(-250 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 58, 6
pausetime        = 0, 20
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = High
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1521
getpower         = 110, 55

[State 1300:            Projectile, 1, Last]
type             = Projectile
triggerall       = var(49)
triggerall       = var(48)          ; Last
trigger1         = AnimElem = 4
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(118 * const(size.xscale)), Floor(-250 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
animtype         = Medium
priority         = 4, Hit
damage           = 58, 6
pausetime        = 0, 20
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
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
id               = 1521
p2stateno        = 5411
p2facing         = 1
getpower         = 165, 85

[State 1300:            Projectile, 2]
type             = Projectile
triggerall       = var(49)
triggerall       = !var(48)         ; Not Last
trigger1         = AnimElem = 4
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(-92 * const(size.xscale)), Floor(-242 * const(size.yscale))
velocity         = Floor(-144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 58, 6
pausetime        = 0, 20
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = High
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1521
getpower         = 110, 55

[State 1300:            Projectile, 2, Last]
type             = Projectile
triggerall       = var(49)
triggerall       = var(48)          ; Last
trigger1         = AnimElem = 4
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(-92 * const(size.xscale)), Floor(-242 * const(size.yscale))
velocity         = Floor(-144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
animtype         = Medium
priority         = 4, Hit
damage           = 58, 6
pausetime        = 0, 20
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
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
id               = 1521
p2stateno        = 5411
p2facing         = 1
getpower         = 165, 85

;-------[ States ]-------;

[State 1200:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1525
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え3 待機
;------------------------------------------------------------------------------;
[Statedef 1525]
type     = S
movetype = I
physics  = S
anim     = 1525
ctrl     = 0

;-------[ Null ]-------;

[State 1205:            Null]
type     = Null
trigger1 = 0

;-------[ States ]-------;

;------------------------------------------------------------------------------;
; 構え4 移行
;------------------------------------------------------------------------------;
[Statedef 1530]
type     = S
movetype = I
physics  = S
anim     = 1530
ctrl     = 0
poweradd = 245

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,11]
value = ,AP
time = 4
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
time = 4
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 8
value    = 3, 11

;-------[ Movement ]-------;

[State 1230:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 8
statetype = C
movetype  = I
physics   = C

[State 1230:            Pos, 1]
type     = PosAdd
trigger1 = AnimElem = 2
x        = Floor(-18 * const(size.xscale))

[State 1230:            Pos, 2]
type     = PosAdd
trigger1 = AnimElem = 3
x        = Floor(-22 * const(size.xscale))

[State 1230:            Pos, 3]
type     = PosAdd
trigger1 = AnimElem = 4
x        = Floor(-12 * const(size.xscale))

;-------[ States ]-------;

[State 1200:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1535
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え4 射撃
;------------------------------------------------------------------------------;
[Statedef 1531]
type        = S
movetype    = A
physics     = S
anim        = 1530
ctrl        = 0
sprpriority = 1

;-------[ Vars ]-------;

[State 1200:            Fire Flag]
type     = VarSet
trigger1 = Time = 0
v        = 49
value    = (var(27) != 0)

[State 1200:            Last Flag]
type     = VarSet
trigger1 = Time = 0
v        = 48
value    = (var(27) = 1 && var(28))     ; 金カラー時は常時Last-Shooting

;-------[ Sounds ]-------;

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 7
value    = 0, 200
channel  = 0

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 8
value    = 3, 11

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(8) = 0
value      = 3, 14
channel    = 3
volume     = 255

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(8) = 0
value      = 3, 10
volume     = 255

;-------[ Movement ]-------;

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,10]
value = ,AP
time = 5
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 11
value = SCA
time = 5
ignorehitpause = 1

[State 1230:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 8
statetype = C
movetype  = A
physics   = C

[State 1230:            Pos, 1]
type     = PosAdd
trigger1 = AnimElem = 2
x        = Floor(-18 * const(size.xscale))

[State 1230:            Pos, 2]
type     = PosAdd
trigger1 = AnimElem = 3
x        = Floor(-22 * const(size.xscale))

[State 1230:            Pos, 3]
type     = PosAdd
trigger1 = AnimElem = 4
x        = Floor(-12 * const(size.xscale))

;-------[ Effects ]-------;

[State 1300:            Fire, 1]
type        = Explod
triggerall  = var(49)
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
triggerall  = var(49)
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

[State 901:         Light]
type          = Explod
triggerall    = var(49)
triggerall    = var(48)
trigger1      = projhittime(7100) = 1
anim          = 7055
id            = 7055
postype       = p2
pos           = 0, Floor(-150 * const(size.yscale))
scale         = 1.25 * const(size.xscale), 1.25 * const(size.yscale)
ownpal        = 1
bindtime      = 1
sprpriority   = 99

[State 0, PlaySnd]
type = PlaySnd
triggerall = var(49)
triggerall = var(48)
trigger1   = projhittime(7100) = 1
value      = S7055,0

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno < 11
trigger1         = AnimElem = 7
attr             = S, SA
hitflag          = MAF
guardflag        = HA
animtype         = Medium
priority         = 4, Hit
damage           = 50, 0
pausetime        = 0, 10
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
fall.recover     = 0
id               = 210
getpower         = 110, 55

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno >= 11
trigger1         = AnimElem = 7
attr             = , SA
hitflag          = MAF
guardflag        = HA
animtype         = Medium
priority         = 7, Hit
damage           = 50, 0
pausetime        = 0, 10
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
fall.recover     = 0
id               = 210
getpower         = 110, 55

;-------[ Hit Defs ]-------;

[State 1300:            Projectile, 1]
type             = Projectile
triggerall       = var(49)
triggerall       = !var(48)         ; Not Last
trigger1         = AnimElem = 8
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(72 * const(size.xscale)), Floor(-150 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 48, 5
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1531
getpower         = 110, 55

[State 1300:            Projectile, 1, Last]
type             = Projectile
triggerall       = var(49)
triggerall       = var(48)          ; Last
trigger1         = AnimElem = 8
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(72 * const(size.xscale)), Floor(-150 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
animtype         = Medium
priority         = 4, Hit
damage           = 48, 5
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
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
id               = 1531
p2stateno        = 5411
p2facing         = 1
getpower         = 165, 85

;-------[ States ]-------;

[State 1200:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1535
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え4 待機
;------------------------------------------------------------------------------;
[Statedef 1535]
type     = C
movetype = I
physics  = C
anim     = 1535
ctrl     = 0

;-------[ Null ]-------;

[State 1205:            Null]
type     = Null
trigger1 = 0

;-------[ States ]-------;

;------------------------------------------------------------------------------;
; 構え5 移行
;------------------------------------------------------------------------------;
[Statedef 1540]
type     = S
movetype = I
physics  = S
anim     = 1540
ctrl     = 0
poweradd = 270

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,11]
value = ,AP
time = 4
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
time = 4
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 12
value    = 3, 11

[State 1200:            SE, 3]
type     = PlaySnd
trigger1 = AnimElem = 12
value    = 9, 20

;-------[ Movement ]-------;

[State 1240:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 2
statetype = A
movetype  = I
physics   = N

[State 1240:            State Type, 2]
type      = StateTypeSet
trigger1  = AnimElem = 12
statetype = C
movetype  = I
physics   = C

[State 1240:            Vel, 1]
type     = VelSet
trigger1 = AnimElem = 2
x        = const(velocity.jump.fwd.x)

[State 1240:            Vel, 2]
type     = VelSet
trigger1 = AnimElem = 12
x        = 0

[State 1240:            Pos, Reset]
type     = PosSet
trigger1 = AnimElem = 12
y        = 0

;-------[ States ]-------;

[State 1200:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1545
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え5 射撃
;------------------------------------------------------------------------------;
[Statedef 1541]
type        = S
movetype    = A
physics     = S
anim        = 1540
ctrl        = 0
sprpriority = 1

;-------[ Vars ]-------;

[State 1200:            Fire Flag]
type     = VarSet
trigger1 = Time = 0
v        = 49
value    = (var(27) != 0)

;-------[ Sounds ]-------;

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 11
value    = 0, 202
channel  = 0

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 12
value    = 3, 11

[State 1200:            SE, 3]
type     = PlaySnd
trigger1 = AnimElem = 12
value    = 9, 20

[State 1200:            SE, 4, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(12) = 0
trigger2   = AnimElemTime(13) = 0
value      = 3, 14
channel    = 3
volume     = 255

[State 1200:            SE, 5, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(12) = 0
trigger2   = AnimElemTime(13) = 0
value      = 3, 10
volume     = 255

;-------[ Movement ]-------;

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,10]
value = ,AP
time = 5
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 11
value = SCA
time = 5
ignorehitpause = 1

[State 1240:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 2
statetype = A
movetype  = A
physics   = N

[State 1240:            State Type, 2]
type      = StateTypeSet
trigger1  = AnimElem = 12
statetype = C
movetype  = A
physics   = C

[State 1240:            Vel, 1]
type     = VelSet
trigger1 = AnimElem = 2
x        = const(velocity.jump.fwd.x)

[State 1240:            Vel, 2]
type     = VelSet
trigger1 = AnimElem = 12
x        = 0

[State 1240:            Pos, Reset]
type     = PosSet
trigger1 = AnimElem = 12
y        = 0

;-------[ Effects ]--------;

[State 1300:            Fire, 1]
type        = Explod
triggerall  = var(49)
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
triggerall  = var(49)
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

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno < 11
trigger1         = AnimElemTime(12) < 0
trigger1         = !NumTarget(1540)
attr             = S, SA
hitflag          = MAF
guardflag        = HA
animtype         = Medium
priority         = 4, Hit
damage           = 50, 0
pausetime        = 0, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-200 * const(size.yscale))
hitsound         = S7, 1
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 19
ground.hittime   = 18
ground.velocity  = ifelse(P2Dist X<0,20.0,-20.0) * const(size.xscale), 0
guard.ctrltime   = 17
air.type         = High
air.hittime      = 18
air.velocity     = ifelse(P2Dist X<0,11.25,-11.25) * const(size.xscale), -5.0 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1540
getpower         = 60, 30

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno < 11
trigger1         = AnimElem = 12
attr             = S, SA
hitflag          = MAFD
guardflag        = LA
animtype         = Medium
priority         = 4, Hit
damage           = 50, 0
pausetime        = 0, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-10 * const(size.yscale))
hitsound         = S7, 1
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 19
ground.hittime   = 18
ground.velocity  = ifelse(P2Dist X<0,20.0,-20.0) * const(size.xscale), 0
guard.ctrltime   = 17
air.type         = High
air.hittime      = 18
air.velocity     = ifelse(P2Dist X<0,11.25,-11.25) * const(size.xscale), -5.0 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1540
getpower         = 60, 30

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno >= 11
trigger1         = AnimElemTime(12) < 0
trigger1         = !NumTarget(1540)
attr             = , SA
hitflag          = MAF
guardflag        = HA
animtype         = Medium
priority         = 7, Hit
damage           = 50, 0
pausetime        = 0, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-200 * const(size.yscale))
hitsound         = S7, 1
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 19
ground.hittime   = 18
ground.velocity  = ifelse(P2Dist X<0,20.0,-20.0) * const(size.xscale), 0
guard.ctrltime   = 17
air.type         = High
air.hittime      = 18
air.velocity     = ifelse(P2Dist X<0,11.25,-11.25) * const(size.xscale), -5.0 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1540
getpower         = 60, 30

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno >= 11
trigger1         = AnimElem = 12
attr             = , SA
hitflag          = MAFD
guardflag        = LA
animtype         = Medium
priority         = 7, Hit
damage           = 50, 0
pausetime        = 0, 10
sparkno          = S6000 + Random % 8
guard.sparkno    = S6060
sparkxy          = -20, Floor(-10 * const(size.yscale))
hitsound         = S7, 1
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 19
ground.hittime   = 18
ground.velocity  = ifelse(P2Dist X<0,20.0,-20.0) * const(size.xscale), 0
guard.ctrltime   = 17
air.type         = High
air.hittime      = 18
air.velocity     = ifelse(P2Dist X<0,11.25,-11.25) * const(size.xscale), -5.0 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1540
getpower         = 60, 30

;-------[ Hit Defs ]-------;

[State 1300:            Projectile, 1]
type             = Projectile
triggerall       = var(49)
trigger1         = AnimElem = 12
projid           = 7100
projanim         = 7102
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(-32 * const(size.xscale)), Floor(-106 * const(size.yscale))
velocity         = Ceil(104 * const(size.xscale)), Floor(-88 * const(size.yscale))
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = LA
animtype         = Medium
priority         = 4, Hit
damage           = 44, 4
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = High
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1541
getpower         = 60, 30

[State 1300:            Projectile, 2]
type             = Projectile
triggerall       = var(49)
trigger1         = AnimElem = 13
projid           = 7100
projanim         = 7102
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(-32 * const(size.xscale)), Floor(-66 * const(size.yscale))
velocity         = Ceil(104 * const(size.xscale)), Floor(-88 * const(size.yscale))
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = LA
animtype         = Medium
priority         = 4, Hit
damage           = 58, 6
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = High
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.xscale)
air.fall         = 1
fall.recover     = 0
id               = 1541
getpower         = 60, 30

;-------[ States ]-------;

[State 1200:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1545
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え5 待機
;------------------------------------------------------------------------------;
[Statedef 1545]
type     = C
movetype = I
physics  = C
anim     = 1545
ctrl     = 0

;-------[ Null ]-------;

[State 1205:            Null]
type     = Null
trigger1 = 0

;-------[ States ]-------;

;------------------------------------------------------------------------------;
; 構え6 移行
;------------------------------------------------------------------------------;
[Statedef 1550]
type     = S
movetype = I
physics  = S
anim     = 1550
ctrl     = 0
poweradd = 270

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,11]
value = ,AP
time = 4
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
time = 4
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 9
value    = 3, 11

;-------[ Movement ]-------;

[State 1250:            Pos, 1]
type     = PosAdd
trigger1 = AnimElem = 2
x        = Floor(-40 * const(size.xscale))

[State 1250:            Pos, 2]
type     = PosAdd
trigger1 = AnimElem = 7
x        = Floor(-33 * const(size.xscale))

;-------[ States ]-------;

[State 1200:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1555
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え6 射撃
;------------------------------------------------------------------------------;
[Statedef 1551]
type        = S
movetype    = A
physics     = S
anim        = 1550
ctrl        = 0
sprpriority = 1

;-------[ Vars ]-------;

[State 1200:            Fire Flag]
type     = VarSet
trigger1 = Time = 0
v        = 49
value    = (var(27) != 0)

[State 1200:            Last Flag]
type     = VarSet
trigger1 = Time = 0
v        = 48
value    = (var(27) = 1 && var(28))    ; 金カラー時は常時Last-Shooting

;-------[ Sounds ]-------;

[State 1200:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 8
value    = 0, 202
channel  = 0

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1000:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 9
value    = 3, 11

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(9) = 0
value      = 3, 14
channel    = 3
volume     = 255

[State 1200:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElemTime(9) = 0
value      = 3, 10
volume     = 255

;-------[ Movement ]-------;

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,10]
value = ,AP
time = 5
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 11
value = SCA
time = 5
ignorehitpause = 1

[State 1250:            Pos, 1]
type     = PosAdd
trigger1 = AnimElem = 2
x        = Floor(-40 * const(size.xscale))

[State 1250:            Pos, 2]
type     = PosAdd
trigger1 = AnimElem = 7
x        = Floor(-33 * const(size.xscale))

;-------[ Effects ]--------;

[State 1300:            Fire, 1]
type        = Explod
triggerall  = var(49)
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
triggerall  = var(49)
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

[State 901:         Light]
type          = Explod
triggerall    = var(49)
triggerall    = var(48)
trigger1      = projhittime(7100) = 1
anim          = 7055
id            = 7055
postype       = p2
pos           = 0, Floor(-60 * const(size.yscale))
scale         = 1.25 * const(size.xscale), 1.25 * const(size.yscale)
ownpal        = 1
bindtime      = 1
sprpriority   = 99

[State 0, PlaySnd]
type = PlaySnd
triggerall = var(49)
triggerall = var(48)
trigger1   = projhittime(7100) = 1
value      = S7055,0

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno < 11
trigger1         = AnimElem = 2
attr             = S, SA
hitflag          = MAF
guardflag        = L
animtype         = Light
priority         = 3, Hit
damage           = 25, 0
pausetime        = 0, 9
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
fall.recover     = 0
id               = 200
getpower         = 75, 35

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno < 11
trigger1         = AnimElem = 8
attr             = S, SA
hitflag          = MAF
guardflag        = L
animtype         = Medium
priority         = 4, Hit
damage           = 40, 0
pausetime        = 0, 10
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
fall.recover     = 0
id               = 410
getpower         = 110, 55

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno >= 11
trigger1         = AnimElem = 2
attr             = , SA
hitflag          = MAF
guardflag        = L
animtype         = Light
priority         = 7, Hit
damage           = 25, 0
pausetime        = 0, 9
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
fall.recover     = 0
id               = 200
getpower         = 75, 35

[State 200:             Hit Def, 1]
type             = HitDef
triggerall       = palno >= 11
trigger1         = AnimElem = 8
attr             = , SA
hitflag          = MAF
guardflag        = L
animtype         = Medium
priority         = 7, Hit
damage           = 40, 0
pausetime        = 0, 10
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
fall.recover     = 0
id               = 410
getpower         = 110, 55

;-------[ Hit Defs ]-------;

[State 1300:            Projectile, 1]
type             = Projectile
triggerall       = var(49)
triggerall       = !var(48)         ; Not Last
trigger1         = AnimElem = 9
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(72 * const(size.xscale)), Floor(-62 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = LA
animtype         = Medium
priority         = 4, Hit
damage           = 52, 5
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -22.5 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1551
getpower         = 110, 55

[State 1300:            Projectile, 1, Last]
type             = Projectile
triggerall       = var(49)
triggerall       = var(48)          ; Last
trigger1         = AnimElem = 9
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(72 * const(size.xscale)), Floor(-62 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
animtype         = Medium
priority         = 4, Hit
damage           = 52, 5
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 19
ground.slidetime = 18
ground.velocity  = -15.0 * const(size.xscale), -10.0 * const(size.xscale)
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -6.25 * const(size.xscale)
air.fall         = 1
fall             = 1
fall.recover     = 0
id               = 1551
p2stateno        = 5411
p2facing         = 1
getpower         = 165, 85

;-------[ States ]-------;

[State 1200:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1555
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え6 待機
;------------------------------------------------------------------------------;
[Statedef 1555]
type     = C
movetype = I
physics  = C
anim     = 1555
ctrl     = 0

;-------[ Null ]-------;

[State 1205:            Null]
type     = Null
trigger1 = 0

;-------[ States ]-------;

;------------------------------------------------------------------------------;
; 構え7 移行
;------------------------------------------------------------------------------;
[Statedef 1560]
type        = S
movetype    = A
physics     = S
anim        = 1560
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1200:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 3, 51

[State 1260:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 0, 202
channel  = 0

;-------[ Movement ]-------;

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno = [7,10] 
value    = ,AA,AT 
time     = 5
ignorehitpause = 1

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno >= 11
value    = SCA
time     = 5
ignorehitpause = 1

[State 1260:            Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(3) >= 0
trigger1 = AnimElemTime(4) < 0
x        = 25.0 * const(size.xscale)

[State 1260:            Vel, 2, Stop]
type     = VelSet
trigger1 = AnimElemTime(4) = 0
x        = 0

;-------[ Hit Defs ]-------;

[State 1260:            Hit Def, 1]
type                     = HitDef
trigger1                 = AnimElem = 4
attr                     = S, SA
hitflag                  = MAF
guardflag                = M
animtype                 = Up
priority                 = 7, Hit
damage                   = 80, 8
pausetime                = 9, 9
sparkno                  = S6010 + Random % 8
guard.sparkno            = S6061
sparkxy                  = -15, Floor(-180 * const(size.yscale))
hitsound                 = S7, 2
guardsound               = S8, 1
ground.type              = High
ground.slidetime         = 20
ground.hittime           = 19
ground.velocity          = -7.5 * const(size.xscale), -20.0 * const(size.yscale)
ground.cornerpush.veloff = -30.0 * const(size.xscale)
guard.ctrltime           = 18
air.type                 = Low
air.hittime              = 19
air.velocity             = -8.75 * const(size.xscale), -16.25 * const(size.yscale)
air.fall                 = 1
fall                     = 1
fall.recover             = 0
id                       = 1560
getpower                 = 150, 75

;-------[ States ]-------;

[State 1200:            Get Set]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1565
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え7 待機
;------------------------------------------------------------------------------;
[Statedef 1565]
type     = S
movetype = I
physics  = S
anim     = 1565
ctrl     = 0

;-------[ Null ]-------;

[State 1205:            Null]
type     = Null
trigger1 = 0

;-------[ States ]-------;

;------------------------------------------------------------------------------;
; 構え8 移行
;------------------------------------------------------------------------------;
[Statedef 1570]
type        = A
movetype    = A
physics     = N
anim        = 1570
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 1200:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 9, 23

[State 1270:            SE, 2]
type     = PlaySnd
trigger1 = AnimElem = 7
value    = 6, 4

;-------[ Movement ]-------;

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno = [7,10] 
value    = ,AA,AT
time     = 5
ignorehitpause = 1

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno >= 11
value    = SCA
time     = 5
ignorehitpause = 1

[State 1270:            Vel, 1]
type     = VelSet
trigger1 = AnimElem = 1
x        = 10 * const(size.xscale)
y        = -12.5 * const(size.yscale)

[State 1270:            Vel, 2, Gravity]
type     = Gravity
trigger1 = AnimElemTime(1) > 0

;-------[ Hit Defs ]-------;

[State 1270:             Hit Def, 1]
type             = HitDef
trigger1         = AnimElem = 6
attr             = A, SA
hitflag          = MAF
guardflag        = HA
animtype         = Medium
priority         = 7, Hit
damage           = 90, 9
pausetime        = 10, 10
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
sparkxy          = -20, Floor(-160 * const(size.yscale))
hitsound         = S7, 4
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 21
ground.hittime   = 20
ground.velocity  = -22.5 * const(size.xscale), -16.0 * const(size.yscale)
guard.ctrltime   = 19
air.type         = High
air.hittime      = 20
air.velocity     = -6.25 * const(size.xscale), -16.0 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1570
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

[State 1200:            Get Set]
type     = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value    = 1575
ctrl     = 0

;------------------------------------------------------------------------------;
; 構え8 待機
;------------------------------------------------------------------------------;
[Statedef 1575]
type     = S
movetype = I
physics  = S
anim     = 1575
ctrl     = 0

;-------[ Movement ]-------;

[State 1270:            Vel, 1]
type     = VelSet
trigger1 = Time = 0
y        = 0

[State 1270:            Pos, 1]
type     = PosSet
trigger1 = Time = 0
y        = 0

[State 1270:            Vel, 2, Breaking]
type     = VelSet
trigger1 = Abs(Vel X) < fvar(20)    ;const(movement.stand.friction.threshold)
x        = 0

;-------[ Sounds ]-------;

[State 1270:            SE, 1]
type     = PlaySnd
trigger1 = Time = 0
value    = 9, (8+random%2)

;-------[ Effects ]-------;

[State 1270:            Dust]
type        = Explod
trigger1    = Time = 0
anim        = 6201
postype     = p1
pos         = 0, 0
sprpriority = -5
scale       = const(size.xscale), const(size.yscale)
ownpal      = 1

;-------[ States ]-------;

;------------------------------------------------------------------------------;
; 背面射撃
;------------------------------------------------------------------------------;
[Statedef 1600]
type        = S
movetype    = A
physics     = S
anim        = 1600
ctrl        = 0
sprpriority = 1

;-------[ Vars ]-------;

[State 1200:            Fire Flag]
type     = VarSet
trigger1 = Time = 0
v        = 49
value    = (var(27) != 0)

[State 1200:            Last Flag]
type     = VarSet
trigger1 = Time = 0
v        = 48
value    = (var(27) = 1 && var(28))     ; 金カラー時は常時Last-Shooting

;-------[ Sounds ]-------;

[State 1300:            SE, 1, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElem = 2
value      = 3, 14
channel    = 3
volume     = 255

[State 1300:            SE, 2, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElem = 2
value      = 3, 10
volume     = 255

[State 1300:            SE, 3]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 3, 11

;-------[ Movement ]-------;

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,10]
value = ,AP
time = 5
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno >= 11
value = SCA
time = 5
ignorehitpause = 1

[State 1300:            Dist]
type     = AttackDist
trigger1 = 1
value    = Floor(sysfvar(0))

;-------[ Effects ]--------;

[State 1300:            Fire, 1]
type        = Explod
triggerall  = var(49)
trigger1    = AnimElemTime(2) = 2
anim        = 7030
id          = 7030
postype     = p1
pos         = Floor(74 * const(size.xscale)), Floor(-188 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1300:            Fire, 2]
type        = Explod
triggerall  = var(49)
trigger1    = AnimElemTime(2) = 2
anim        = 7036
id          = 7036
postype     = p1
pos         = Floor(74 * const(size.xscale)), Floor(-188 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 3

[State 901:         Light]
type          = Explod
triggerall    = var(49)
triggerall    = var(48)
trigger1      = projhittime(7100) = 1
anim          = 7055
id            = 7055
postype       = p2
pos           = 0, Floor(-200 * const(size.yscale))
scale         = 1.25 * const(size.xscale), 1.25 * const(size.yscale)
ownpal        = 1
bindtime      = 1
sprpriority   = 99

[State 0, PlaySnd]
type = PlaySnd
triggerall = var(49)
triggerall = var(48)
trigger1   = projhittime(7100) = 1
value      = S7055,0

;-------[ Projectiles ]-------;

[State 1300:            Projectile, 1]
type             = Projectile
triggerall       = var(49)
triggerall       = !var(48)     ; Not Last
trigger1         = AnimElem = 2
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = 0, Floor(-188 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = A, SP
hitflag          = MAF
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 42, 4
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 16
ground.slidetime = 15
ground.velocity  = -20.0 * const(size.xscale), 0
guard.ctrltime   = 14
guard.dist       = Floor(sysfvar(0))
air.hittime      = 15
air.velocity     = -12.5 * const(size.xscale), -7.5 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1600
getpower         = 110, 55

[State 1300:            Projectile, 1, Last Shooting]
type             = Projectile
triggerall       = var(49)
triggerall       = var(48)      ; Last
trigger1         = AnimElem = 2
projid           = 7100
projanim         = 7100
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = 0, Floor(-188 * const(size.yscale))
velocity         = Ceil(144 * const(size.xscale)), 0
remvelocity      = 0, 0
attr             = A, SP
hitflag          = MAF
animtype         = Medium
priority         = 4, Hit
damage           = 42, 4
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 16
ground.slidetime = 15
ground.velocity  = -15.0 * const(size.xscale), -10.0 * const(size.yscale)
guard.ctrltime   = 14
guard.dist       = Floor(sysfvar(0))
air.hittime      = 15
air.velocity     = -12.5 * const(size.xscale), -7.5 * const(size.yscale)
air.fall         = 1
fall             = 1
fall.recover     = 0
id               = 1600
p2stateno        = 5411
p2facing         = 1
getpower         = 165, 85

;-------[ States ]-------;

[State 1300:            Ready, 7]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 1565
ctrl     = 0

;------------------------------------------------------------------------------;
; 連環腿
;------------------------------------------------------------------------------;
[Statedef 1610]
type     = S
movetype = A
physics  = S
anim     = 1610
ctrl     = 0

;-------[ Movement ]-------;

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno = [7,10] 
value    = ,AA,AT
time     = 5
ignorehitpause = 1

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno >= 11
value    = SCA
time     = 5
ignorehitpause = 1

[State 1310:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 3
statetype = A
movetype  = A
physics   = A

[State 1310:            Vel, 1]
type     = VelSet
trigger1 = AnimElem = 3
x        = const(velocity.jump.fwd.x)
y        = const(velocity.jump.y)

;-------[ Sounds ]-------;

[State 1310:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
value    = 0, 204
channel  = 0

[State 1310:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 2
trigger2 = AnimElem = 7
value    = 6, 4

;-------[ Hit Defs ]-------;

[State 1310:                Hit Def, 1]
type             = HitDef
trigger1         = AnimElem = 3
attr             = A, SA
hitflag          = HAF
guardflag        = HA
animtype         = Up
priority         = 7, Hit
damage           = 45, 4
pausetime        = 9, 9
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
sparkxy          = -15, Floor(-300 * const(size.yscale))
hitsound         = S7, 5
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 20
ground.hittime   = 19
ground.velocity  = -5.0 * const(size.xscale), -20.0 * const(size.yscale)
guard.ctrltime   = 18
air.type         = High
air.hittime      = 19
air.velocity     = -5.0 * const(size.xscale), -11.25 * const(size.yscale)
air.fall         = 1
fall             = 1
fall.recover     = 0
id               = 1610
getpower         = 60, 30

[State 1310:                Hit Def, 2]
type             = HitDef
trigger1         = AnimElem = 8
attr             = A, SA
hitflag          = HAF
guardflag        = HA
animtype         = Hard
priority         = 7, Hit
damage           = 55, 5
pausetime        = 10, 10
sparkno          = S6010 + Random % 8
guard.sparkno    = S6060
sparkxy          = -15, Floor(-280 * const(size.yscale))
hitsound         = S7, 5
guardsound       = S8, 1
ground.type      = High
ground.slidetime = 20
ground.hittime   = 19
ground.velocity  = -10.0 * const(size.xscale), -15.0 * const(size.yscale)
guard.ctrltime   = 18
air.type         = High
air.hittime      = 19
air.velocity     = -10.0 * const(size.xscale), -11.25 * const(size.yscale)
air.fall         = 1
fall             = 1
fall.recover     = 0
id               = 1611
getpower         = 60, 30

;-------[ States ]-------;

[State 1310:            Fall]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 51
ctrl     = 1

;------------------------------------------------------------------------------;
; 足払い派生
;------------------------------------------------------------------------------;
[Statedef 1620]
type        = C
movetype    = A
physics     = C
anim        = 420
ctrl        = 0
sprpriority = 1

;-------[ Sounds ]-------;

[State 1320:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 6, 5

;-------[ Movement ]-------;

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno = [7,10] 
value    = ,AA,AT
time     = 5
ignorehitpause = 1

[State 1212:            Not Hit]
type     = NotHitBy
trigger1 = palno >= 11
value    = SCA
time     = 5
ignorehitpause = 1

[State 1320:            Vel, 1]
type     = VelSet
trigger1 = AnimElem = 2
x        = 20.0 * const(size.xscale)

;-------[ Effects ]-------;

[State 1320:            Effect, 1, Dust]
type        = Explod
trigger1    = AnimElem = 2
anim        = 6202
id          = 6202
postype     = p1
pos         = Floor(70 * const(size.xscale)), 0
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 2

;-------[ Hit Defs ]-------;

[State 1320:                Hit Def, 1]
type                     = HitDef
trigger1                 = AnimElem = 5
attr                     = C, SA
hitflag                  = MAF
guardflag                = L
animtype                 = Hard
priority                 = 5, Hit
damage                   = 60, 6
pausetime                = 12, 12
sparkno                  = S6010 + Random % 8
guard.sparkno            = S6061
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
id                       = 1620
getpower                 = 150, 75

;-------[ States ]-------;

[State 1320:            Crouching]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 11
ctrl     = 1

;------------------------------------------------------------------------------;
; 投げ派生
;------------------------------------------------------------------------------;
[Statedef 1630]
type        = S
movetype    = A
physics     = S
anim        = ifelse(palno<7,1630,1632)
ctrl        = 0
sprpriority = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,10]
trigger1 = AnimElemTime(6) < 0
value = ,AA
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 11
trigger1 = AnimElemTime(6) < 0
trigger2 = palno = 12
value = SCA
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 11
trigger1 = AnimElemTime(6) > 0
value = ,AA,AT
ignorehitpause = 1

;-------[ Sounds ]-------;

[State 1320:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 3
value    = 9, 7

;-------[ Movement ]-------;

[State 1330:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 2
statetype = C
movetype  = A
physics   = C

[State 1330:            Dist]
type     = AttackDist
trigger1 = 1
value    = 0

[State 1330:            Vel, 1]
type     = VelSet
trigger1 = AnimElemTime(2) = 0
x        = 30.0 * const(size.xscale)

;-------[ Effects ]-------;

[State 1330:            Effect, 1, Dust]
type        = Explod
trigger1    = AnimElem = 3
anim        = 6202
id          = 6202
postype     = p1
pos         = Floor(70 * const(size.xscale)), 0
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
sprpriority = 2

[State 901:         Light]
type          = Helper
triggerall    = !NumHelper(7710)
trigger1      = AnimElemTime(6) < 0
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

;-------[ Powers ]-------;

[State 901:         Power Add]
type     = PowerAdd
trigger1 = AnimElemTime(6) < 0
trigger1 = MoveContact = 1
value    = 60
ignorehitpause = 1

;-------[ Hit Defs ]-------;

[State 1330:            Hit Def, 1]
type          = HitDef
trigger1      = palno < 7
trigger1      = AnimElemTime(6) > 0
trigger2      = palno >= 7
trigger2      = AnimElemTime(6) > 0
trigger2      = time%2 = 0
attr          = , ST
hitflag       = M
animtype      = Light
priority      = 1, Miss
damage        = 0, 0
sparkno       = -1
guard.sparkno = -1
sparkxy       = 0, 0
hitsound      = S7, 31
guardsound    = -1
ground.type   = High
guard.dist    = 0
p1stateno     = 1631
p2facing      = 1
numhits       = 0
id            = 1630

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno < 7
trigger1 = AnimElemTime(6) < 0
reversal.attr = SCA, AA
pausetime = 8,8
hitsound = S10,5
sparkno = -1
sparkxy = -1
numhits = 0

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno >= 7
trigger1 = AnimElemTime(6) < 0
reversal.attr = SCA, AA,AT,AP
pausetime = 8,8
hitsound = S10,5
sparkno = -1
sparkxy = -1
numhits = 0

[State -2, ��Ĺ���1]
type = ReversalDef
trigger1 = palno >= 7
trigger1 = AnimElemTime(6) > 0
trigger1 = time%2 = 1
reversal.attr = SCA, AA,AT
pausetime = 0,0
hitsound = S7,31
sparkno = -1
sparkxy = -1
p1stateno = 1631
p2stateno = 4000
p2facing = 1
id = 1630

;-------[ States ]-------;

[State 1330:            Crouching]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 11
ctrl     = 1

;------------------------------------------------------------------------------;
; 投げ 成立
;------------------------------------------------------------------------------;
[Statedef 1631]
type        = C
movetype    = I
physics     = C
anim        = 1631
ctrl        = 0
sprpriority = 1

[State 0, ReversalDef]
type = ReversalDef
trigger1 = palno >= 11
reversal.attr = SCA
sparkno = -1
hitsound = -1
numhits = 0

;-------[ Sounds ]-------;

[State 1331:            SE, 1]
type     = PlaySnd
trigger1 = AnimElem = 5
value    = 6, 2

[State 1331:            Voice, 1]
type     = PlaySnd
trigger1 = AnimElem = 4
value    = 0, 203
channel  = 0

;-------[ Movement ]-------;

[State 1331:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 4
statetype = S
movetype  = I
physics   = S

;-------[ Powers ]-------;

[State 1631:            Power]
type     = PowerAdd
trigger1 = AnimElem = 4
value    = 270

;-------[ Target ]-------;

[State 1331:            State, 1]
type     = TargetState
trigger1 = Time = 0
value    = 4000
id       = 1630

[State 1331:            State, 2]
type     = TargetState
trigger1 = AnimElem = 5
value    = 4001
id       = 1630

[State 1331:            Vel, 1]
type     = TargetVelSet
trigger1 = AnimElem = 5
x        = -2.5 * const(size.xscale)
y        = -25.0 * const(size.yscale)

[State 1331:            Bind, 1]
type     = TargetBind
trigger1 = AnimElem = 1
pos      = Floor(192 * const(size.xscale)), 0
id       = 1630

[State 1331:            Bind, 2]
type     = TargetBind
trigger1 = AnimElem = 2
pos      = Floor(187 * const(size.xscale)), 0
id       = 1630

[State 1331:            Bind, 3]
type     = TargetBind
trigger1 = AnimElem = 3
pos      = Floor(182 * const(size.xscale)), 0
id       = 1630

[State 1331:            Bind, 4]
type     = TargetBind
trigger1 = AnimElem = 4
pos      = Floor(168 * const(size.xscale)), 0
id       = 1630

[State 1331:            Life, 1]
type     = TargetLifeAdd
trigger1 = AnimElem = 4
value    = ceil(-90 * fvar(1))
id       = 1630

[State 1331:            Power, 1]
type     = TargetPowerAdd
trigger1 = AnimElem = 4
value    = Floor(-120 * fvar(1))
id       = 1630

;-------[ States ]-------;

[State 1331:            Standing]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 0
ctrl     = 1

;------------------------------------------------------------------------------;
; ブラストレイン派生
;------------------------------------------------------------------------------;
[Statedef 1640]
type        = S
movetype    = A
physics     = S
anim        = 1640
ctrl        = 0
sprpriority = 1

;-------[ Vars ]-------;

[State 1200:            Fire Flag]
type     = VarSet
trigger1 = Time = 0
v        = 49
value    = (var(27) != 0)

;-------[ Sounds ]-------;

[State 1340:            SE, 1, Jump]
type     = PlaySnd
trigger1 = AnimElem = 8
value    = 9, 5

[State 1340:            SE, 2, Jump 2]
type     = PlaySnd
trigger1 = AnimElem = 8
value    = 9, 23

[State 1340:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElem = 4
trigger2   = AnimElem = 12
trigger3   = AnimElem = 14
trigger4   = AnimElem = 16
trigger5   = AnimElem = 18
value      = 3, 14
channel    = 3
volume     = 255

[State 1340:            SE, 3, Fire]
type       = PlaySnd
triggerall = var(49)
trigger1   = AnimElem = 4
trigger2   = AnimElem = 12
trigger3   = AnimElem = 14
trigger4   = AnimElem = 16
trigger5   = AnimElem = 18
value      = 3, 10
volume     = 255

[State 1340:            SE, 4]
type     = PlaySnd
trigger1 = AnimElem = 4
trigger2 = AnimElem = 12
value    = 3, 11

;-------[ Movement ]-------;

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = [7,11]
value = ,AP
time = 4
ignorehitpause = 1

[State 0, NotHitBy]
type = NotHitBy
trigger1 = palno = 12
value = SCA
time = 4
ignorehitpause = 1

[State 1340:            State Type, 1]
type      = StateTypeSet
trigger1  = AnimElem = 8
statetype = A
movetype  = A
physics   = A

[State 1340:            Vel, 1]
type     = VelSet
trigger1 = AnimElem = 8
x        = -10.0 * const(size.xscale)
y        = const(velocity.jump.y)

;-------[ Effects ]-------;

[State 1340:            Fire, 1]
type        = Explod
triggerall  = var(49)
trigger1    = AnimElemTime(4) = 2
anim        = 7032
id          = 7032
postype     = p1
pos         = Floor(100 * const(size.xscale)), Floor(-236 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = 1
bindtime    = 1
sprpriority = 4

[State 1340:            Fire, 2]
type        = Explod
triggerall  = var(49)
trigger1    = AnimElem = 13
trigger2    = AnimElem = 17
anim        = 7032
id          = 7032
postype     = p1
pos         = Floor(130 * const(size.xscale)), Floor(-95 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = -1
bindtime    = 1
sprpriority = 4

[State 1340:            Fire, 3]
type        = Explod
triggerall  = var(49)
trigger1    = AnimElem = 15
trigger2    = AnimElem = 19
anim        = 7032
id          = 7032
postype     = p1
pos         = Floor(80 * const(size.xscale)), Floor(-85 * const(size.yscale))
ownpal      = 1
scale       = const(size.xscale), const(size.yscale)
vfacing     = -1
bindtime    = 1
sprpriority = 4

;-------[ Projectiles ]-------;

[State 1340:            Projectile, 1]
type             = Projectile
triggerall       = var(49)
trigger1         = AnimElem = 4
projid           = 7100
projanim         = 7101
projhitanim      = -1
projremanim      = -1
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(6 * const(size.xscale)), Floor(-142 * const(size.yscale))
velocity         = Ceil(104 * const(size.xscale)), Floor(-104 * const(size.yscale))
remvelocity      = 0, 0
attr             = S, SP
hitflag          = MAFD
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 26, 2
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 18
ground.slidetime = 19
ground.velocity  = -20.0 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), -7.5 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1640
getpower         = 110, 55

[State 1340:            Projectile, 2]
type             = Projectile
triggerall       = var(49)
trigger1         = AnimElem = 12
trigger2         = AnimElem = 16
projid           = 7110
projanim         = 7113
projhitanim      = -1
projremanim      = 7035
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(70 * const(size.xscale)), Floor(-156 * const(size.yscale))
velocity         = Ceil(88 * const(size.xscale)), Ceil(104 * const(size.yscale))
remvelocity      = 0, 0
attr             = A, SP
hitflag          = MAFD
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 26, 2
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 18
ground.slidetime = 19
ground.velocity  = -20.0 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), 12.5 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1640
getpower         = 30, 15

[State 1340:            Projectile, 3]
type             = Projectile
triggerall       = var(49)
trigger1         = AnimElem = 14
trigger2         = AnimElem = 18
projid           = 7110
projanim         = 7113
projhitanim      = -1
projremanim      = 7035
projcancelanim   = -1
projhits         = 1
projremove       = 1
projremovetime   = -1
projpriority     = 999
projedgebound    = Floor(200 * const(size.xscale))
projstagebound   = Floor(200 * const(size.xscale))
projheightbound  = Floor(0 - sysfvar(1)), 1
postype          = p1
offset           = Floor(42 * const(size.xscale)), Floor(-156 * const(size.yscale))
velocity         = Ceil(88 * const(size.xscale)), Ceil(104 * const(size.yscale))
remvelocity      = 0, 0
attr             = A, SP
hitflag          = MAFD
guardflag        = MA
animtype         = Medium
priority         = 4, Hit
damage           = 26, 2
pausetime        = 0, 16
sparkno          = S6010 + Random % 8
guard.sparkno    = S6061
hitsound         = S7, 1
guardsound       = S8, 0
ground.type      = Low
ground.hittime   = 18
ground.slidetime = 19
ground.velocity  = -20.0 * const(size.xscale), 0
guard.ctrltime   = 17
guard.dist       = Floor(sysfvar(0))
air.hittime      = 18
air.velocity     = -12.5 * const(size.xscale), 12.5 * const(size.yscale)
air.fall         = 1
fall.recover     = 0
id               = 1640
getpower         = 30, 15

;-------[ States ]-------;

[State 1340:            Fall]
type     = ChangeState
trigger1 = AnimTime = 0
value    = 51


;==============================================================================;
; $Id$
;==============================================================================;
