; vim: set ts=4 sw=4 sts=4 expandtab: =========================================;
;                  [ ルナ・姫木 from ヴァンガードプリンセス ]                  ;
;==============================================================================;
;------------------------------------------------------------------------------;
; ボタン配置
;------------------------------------------------------------------------------;
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

;------------------------------------------------------------------------------;
; デフォルト設定
;------------------------------------------------------------------------------;
[Defaults]
command.time        = 20            ; デフォルトコマンド入力時間 (F)
command.buffer.time = 1             ; 先行入力時間 (F)

;------------------------------------------------------------------------------;
; 超必殺攻撃
;------------------------------------------------------------------------------;
[command]
name        = "Final Attack"
command     = ~D, D, D, s
time        = 30
buffer.time = 3

[command]
name        = "Expose"
command     = b+c+s
time        = 30
buffer.time = 3

[command]
name        = "Expose"
command     = y+s
time        = 30
buffer.time = 3

[command]
name        = "Death Bloom"
command     = ~F, B, F, b+c
time        = 20
buffer.time = 3

[command]
name        = "Death Bloom"
command     = ~F, B, F, y
time        = 20
buffer.time = 3

[command]
name        = "Death Bloom"
command     = ~B, B, s
time        = 20
buffer.time = 3

[command]
name        = "Invisible"
command     = ~D, D, b+c
time        = 30
buffer.time = 3

[command]
name        = "Invisible"
command     = ~D, D, y
time        = 30
buffer.time = 3

[command]
name        = "EX Blast Rain"
command     = ~B, D, BD, b+c
time        = 20
buffer.time = 3

[command]
name        = "EX Blast Rain"
command     = ~B, D, BD, y
time        = 20
buffer.time = 3

[command]
name        = "EX Gun Port Roar"
command     = ~F, D, B, b+c
time        = 20
buffer.time = 3

[command]
name        = "EX Gun Port Roar"
command     = ~F, D, B, y
time        = 20
buffer.time = 3

[command]
name        = "Terminal Emmission"
command     = ~D, DF, F, b+c
time        = 20
buffer.time = 3

[command]
name        = "Terminal Emmission"
command     = ~D, DF, F, y
time        = 20
buffer.time = 3

;------------------------------------------------------------------------------;
; 必殺攻撃
;------------------------------------------------------------------------------;
[command]
name        = "Final Support"
command     = ~F, D, B, s
time        = 18
buffer.time = 3

[command]
name        = "Support Character 1-3"
command     = ~D, D, x
time        = 12
buffer.time = 3

[command]
name        = "Support Character 2-3"
command     = ~D, D, z
time        = 12
buffer.time = 3

[command]
name        = "Support Character 1-2"
command     = ~D, B, x
time        = 12
buffer.time = 3

[command]
name        = "Support Character 2-2"
command     = ~D, B, z
time        = 12
buffer.time = 3

[command]
name        = "Support Character 1-1"
command     = ~D, F, x
time        = 12
buffer.time = 3

[command]
name        = "Support Character 2-1"
command     = ~D, F, z
time        = 12
buffer.time = 3

[command]
name        = "Revolver Method 1"
command     = ~D, F, c
time        = 12
buffer.time = 3

[command]
name        = "Revolver Method 1"
command     = b+c
time        = 1
buffer.time = 1

[command]
name        = "Revolver Method 2"
command     = ~D, F, b
time        = 12
buffer.time = 3

[command]
name        = "Revolver Method 2"
command     = a+c
time        = 1
buffer.time = 1

[command]
name        = "Gun Port Roar"
command     = ~F, D, B, c
time        = 18
buffer.time = 3

[command]
name        = "Gun Port Roar"
command     = a+b+c
time        = 1
buffer.time = 1

[command]
name        = "Charm Bullet"
command     = ~F, D, B, a
time        = 18
buffer.time = 3

[command]
name        = "[L] Blast Rain"
command     = ~B, D, BD, a
time        = 15
buffer.time = 3

[command]
name        = "[M] Blast Rain"
command     = ~B, D, BD, b
time        = 15
buffer.time = 3

[command]
name        = "[H] Blast Rain"
command     = ~B, D, BD, c
time        = 15
buffer.time = 3

;------------------------------------------------------------------------------;
; システム
;------------------------------------------------------------------------------;
[command]
name    = "longjump"
command = $D, $U
time    = 12

[command]
name    = "Escape"
command = x+a
time    = 1

[command]
name    = "Escape"
command = z
time    = 1

[command]
name    = "Guard Cancel"
command = y+b
time    = 1

[command]
name    = "Guard Cancel"
command = c
time    = 1

[command]
name    = "Blocking Upper"
command = F
time    = 1

[command]
name    = "Blocking Lower"
command = DF
time    = 1

[command]
name    = "JustDefence Upper"
command = B
time    = 1

[command]
name    = "JustDefence Lower"
command = DB
time    = 1

[command]
name    = "PowerChargeP"
command = /z
time    = 1

[command]
name    = "PowerChargeK"
command = /c
time    = 1

[command]
name    = "MAX ON"
command = b+y
time    = 1

[command]
name    = "MAX ON"
command = c
time    = 1

[command]
name    = "ForwardDelay"
command = ~4F
time    = 1

[command]
name    = "BackwardDelay"
command = ~4B
time    = 1

;------------------------------------------------------------------------------;
; 基本行動
;------------------------------------------------------------------------------;
[command]               ; ダッシュ (必須)
name    = "FF"
command = F, F
time    = 12

[command]               ; バックステップ (必須)
name    = "BB"
command = B, B
time    = 12

[command]               ; 受身 (必須)
name    = "recovery"
command = x
time    = 1

[command]               ; 受身 (必須)
name    = "recovery"
command = y
time    = 1

[command]               ; 受身 (必須)
name    = "recovery"
command = z
time    = 1

[command]               ; 受身 (必須)
name    = "recovery"
command = a
time    = 1

[command]               ; 受身 (必須)
name    = "recovery"
command = b
time    = 1

[command]               ; 受身 (必須)
name    = "recovery"
command = c
time    = 1

;------------------------------------------------------------------------------;
; ボタン設定
;------------------------------------------------------------------------------;
[command]               ; 必須コマンド
name    = "holdfwd"
command = /$F
time    = 1

[command]               ; 必須コマンド
name    = "holdback"
command = /$B
time    = 1

[command]               ; 必須コマンド
name    = "holdup"
command = /$U
time    = 1

[command]               ; 必須コマンド
name    = "holddown"
command = /$D
time    = 1

[command]
name    = "hold_a"
command = /a
time    = 1

[command]
name    = "hold_b"
command = /b
time    = 1

[command]
name    = "hold_c"
command = /c
time    = 1

[command]
name    = "hold_x"
command = /x
time    = 1

[command]
name    = "hold_y"
command = /y
time    = 1

[command]
name    = "hold_z"
command = /z
time    = 1

[command]
name    = "hold_start"
command = /s
time    = 1

[command]
name    = "fwd"
command = F
time    = 1

[command]
name    = "back"
command = B
time    = 1

[command]
name    = "up"
command = U
time    = 1

[command]
name    = "down"
command = D
time    = 1

[command]
name    = "a"
command = a
time    = 1

[command]
name    = "b"
command = b
time    = 1

[command]
name    = "c"
command = c
time    = 1

[command]
name    = "x"
command = x
time    = 1

[command]
name    = "y"
command = y
time    = 1

[command]
name    = "z"
command = z
time    = 1

[command]
name    = "start"
command = s
time    = 1


;==============================================================================;
;           [ 常時監視ステート -1 (コマンド受付ステート) ]                     ;
;------------------------------------------------------------------------------;
; 1. 時間停止中は条件付きで実行
; 2. ヘルパーも条件付きで参照可能
; 3. 相手にステートを奪われていても有効っぽい
;==============================================================================;
[Statedef -1]

[State -1, SelfState]
type = SelfState
trigger1 = ishelper
trigger1 = MoveType = H
value = 930
ctrl = 0
ignorehitpause = 1

[State -2, Stiff calculation]
type=helper
trigger1=!ishelper
trigger1=!NumHelper(10000)
trigger1=roundstate<=2
trigger1=alive
trigger1=var(59)
helpertype=normal
name="NOKEZORI"
stateno=10000
ID=10000
pos=9999,9999
keyctrl=0
pausemovetime=2147483647
supermovetime=2147483647
persistent = 0

[State -2, selfstate]
type=selfstate
trigger1= ishelper(10000)
trigger1= stateno!=10000
value=10000

;Edge distance measurement
[State -2, Right]
Type = Helper
Trigger1 = !NumHelper(11000+id) && !IsHelper && RoundState < 3 && alive
trigger1 = Var(59)
HelperType = Normal
Name = "Right"
PosType = left
StateNo = 11000
ID = 11000+id
facing = -1
pos=160,9999
pausemovetime=2147483647
supermovetime=2147483647
persistent = 0
IgnoreHitPause = 1
KeyCtrl = 0
Ownpal = 0

[State -2, Left]
Type = Helper
Trigger1 = !NumHelper(11005+id) && !IsHelper && RoundState < 3 && alive
trigger1 = Var(59)
HelperType = Normal
Name = "Left"
PosType = left
StateNo = 11000
ID = 11005+id
pos=160,9999
pausemovetime=2147483647
supermovetime=2147483647
persistent = 0
IgnoreHitPause = 1
KeyCtrl = 0
Ownpal = 0

[State -2]
type=selfstate
trigger1= ishelper
trigger1= (ishelper(11000+root,id)||ishelper(11005+root,id)) && stateno !=11000
value=11000

;==============================================================================;
; システム処理
;==============================================================================;
[State -1:          Get UP, 1]
type       = ChangeState
triggerall = !IsHelper
triggerall = RoundState > 2
trigger1   = StateNo = 1505
trigger2   = StateNo = 1515
trigger3   = StateNo = 1525
trigger4   = StateNo = 1535
trigger5   = StateNo = 1545
trigger6   = StateNo = 1555
trigger7   = StateNo = 1565
trigger8   = StateNo = 1575
value      = 1000

;==============================================================================;
; リバティーアーツ
;==============================================================================;
;------------------------------------------------------------------------------;
; ターミナルエミッション
;------------------------------------------------------------------------------;

[State -1:          Terminal Emission]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = Power >= 1000
triggerall = var(27)
triggerall = StateType != A
trigger1   = command = "b"
trigger1   = StateNo = 1545 || StateNo = 1555
trigger2   = ctrl || var(10)
trigger2   = command = "Terminal Emmission"
value      = 2000

[State -1:          EX Gun Port Roar]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = Power >= 1000
triggerall = command != "holddown"
trigger1   = command = "c"
trigger1   = StateNo = 1545 || StateNo = 1555
trigger2   = ctrl || var(10)
trigger2   = command = "EX Gun Port Roar"
value      = 2100

[State -1:          EX Blast Rain]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = Power >= 1000
triggerall = var(27)
triggerall = command != "holddown"
trigger1   = command = "a"
trigger1   = StateNo = 1545 || StateNo = 1555
trigger2   = ctrl || var(10)
trigger2   = command = "EX Blast Rain"
value      = 2200

[State -1:          Invisible]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = Power >= ifelse(palno=12,1500,3000)
triggerall = var(8) <= 0
triggerall = command = "Invisible"
trigger1   = ctrl
trigger2   = var(10)
trigger3   = StateNo = 1545 || StateNo = 1555
value      = 2300

[State -1:          Death Bloom]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = Power >= ifelse(palno=12,1500,3000)
triggerall = var(27) >= ifelse(palno=12,1,3)
triggerall = command = "Death Bloom"
triggerall = command != "holddown"
trigger1   = ctrl
trigger2   = var(10)
trigger3   = StateNo = 1545 || StateNo = 1555
value      = 2400

[State -1:          Expose]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = Power >= ifelse(palno=12,2500,5000)
triggerall = command = "Expose"
triggerall = command != "holddown"
triggerall = ctrl
trigger1   = Life < (0.20+0.20*(palno=12))*LifeMax
trigger2   = EnemyNear,Life < (0.20+0.20*(palno=12))*EnemyNear,LifeMax
value      = 2500

[State -1:          Expose]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = Power >= ifelse(palno=12,3000,5000)
triggerall = fvar(35) >= ifelse(palno=12,3,5)
triggerall = command = "Final Attack"
trigger1   = ctrl || StateNo = 1505 || StateNo = 1515 || StateNo = 1525 || StateNo = 1535
trigger2   = StateNo = 1545 || StateNo = 1555 || StateNo = 1565 || StateNo = 1575
trigger3   = var(10)
value      = 3000

;==============================================================================;
; 必殺攻撃
;==============================================================================;
;------------------------------------------------------------------------------;
; ガンポートロア
;------------------------------------------------------------------------------;
[State -1:          Gun Port Roar]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "Gun Port Roar"
triggerall = command != "holddown"
trigger1   = ctrl
trigger2   = var(10)            ; 通常技キャンセル (チェーンコンボ)
trigger3   = StateNo = [150,155]
trigger3   = Power >= 1000
value      = 1100

;------------------------------------------------------------------------------;
; チャームバレット
;------------------------------------------------------------------------------;
[State -1:          Charm Bullet]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = !NumHelper(7020)
triggerall = command = "Charm Bullet"
triggerall = command != "holddown"
trigger1   = ctrl
trigger2   = var(10)            ; 通常技キャンセル
value      = 1200

;------------------------------------------------------------------------------;
; ブラストレイン
;------------------------------------------------------------------------------;
[State -1:          Blast Rain]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command != "holddown"
triggerall = ctrl || var(10)
triggerall = PrevStateNo != 1350
trigger1   = command = "[L] Blast Rain" && (var(40) := 0) = 0
trigger2   = command = "[M] Blast Rain" && (var(40) := 1) = 1
trigger3   = command = "[H] Blast Rain" && (var(40) := 2) = 2
value      = 1300; + var(9)

[State -1:          Blast Rain]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateNo = 1300 || ((StateNo = [150,155]) && StateType = A && Power >= 1000)
triggerall = AnimElemTime(4) > 0 || ((StateNo = [150,155]) && StateType = A && Power >= 1000)
trigger1   = command = "a" && (var(40) := 0) = 0
trigger2   = command = "b" && (var(40) := 1) = 1
trigger3   = command = "c" && (var(40) := 2) = 2
value      = 1350

;------------------------------------------------------------------------------;
; リボルバーメゾット 壱
;------------------------------------------------------------------------------;
[State -1:          Revolver Method 1]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "Revolver Method 1"
triggerall = command != "holddown"
trigger1   = ctrl
trigger2   = var(10)            ; 通常技キャンセル
trigger3   = StateNo = [150,155]
trigger3   = Power >= 1000
value      = 1501

;------------------------------------------------------------------------------;
; リボルバーメゾット 弐
;------------------------------------------------------------------------------;
[State -1:          Revolver Method 2]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "Revolver Method 2"
triggerall = command != "holddown"
trigger1   = ctrl
trigger2   = var(10)            ; 通常技キャンセル
trigger3   = StateNo = [150,155]
trigger3   = Power >= 1000
value      = 1511

;------------------------------------------------------------------------------;
; 構え派生
;------------------------------------------------------------------------------;
[State -1:          Throw]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "c" && command = "holddown"
trigger1   = StateNo = 1505
trigger2   = StateNo = 1515
trigger3   = StateNo = 1525
trigger4   = StateNo = 1535
trigger5   = StateNo = 1555
trigger6   = StateNo = 1565
trigger7   = StateNo = 1575
value      = 1630

[State -1:          Low Kick]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "a" && command = "holddown"
trigger1   = StateNo = 1565
value      = 1620

[State -1:          Blast Rain]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "c"
trigger1   = StateNo = 1565
value      = 1640

[State -1:          Back Shoot]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "b"
trigger1   = StateNo = 1565
value      = 1600

[State -1:          Air Kick]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "a"
trigger1   = StateNo = 1555
trigger2   = StateNo = 1575
value      = 1610

[State -1:          Revolver Method 2]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "b"
trigger1   = StateNo = 1505
value      = 1511

[State -1:          Ready, 3, Attack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "c"
trigger1   = StateNo = 1505
trigger2   = StateNo = 1515
value      = 1521

[State -1:          Ready, 4, Attack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "b"
trigger1   = StateNo = 1515
trigger2   = StateNo = 1525
value      = 1531

[State -1:          Ready, 5, Attack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "c"
trigger1   = StateNo = 1525
trigger2   = StateNo = 1535
trigger3   = StateNo = 1575
value      = 1541

[State -1:          Ready, 6, Attack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "b"
trigger1   = StateNo = 1535
trigger2   = StateNo = 1575
value      = 1551

[State -1:          Ready, 1]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "FF"
triggerall = command != "holddown"
trigger1   = ctrl
value      = 1500

[State -1:          Ready, 2]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command != "holddown"
trigger1   = ctrl
trigger1   = command = "BB"
trigger2   = StateNo = 1505
trigger2   = command = "holdback"
value      = 1510

[State -1:          Ready, 3]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "holdfwd"
trigger1   = StateNo = 1505
trigger2   = StateNo = 1515
trigger3   = StateNo = 1565
value      = 1520

[State -1:          Ready, 4]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "holdback"
trigger1   = StateNo = 1515
trigger2   = StateNo = 1525
trigger3   = StateNo = 1565
value      = 1530

[State -1:          Ready, 5]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "holdfwd"
trigger1   = StateNo = 1525
trigger2   = StateNo = 1535
trigger3   = StateNo = 1575
value      = 1540

[State -1:          Ready, 6]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "holdback"
trigger1   = StateNo = 1535
trigger2   = StateNo = 1575
value      = 1550

[State -1:          Ready, 7]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "a"
trigger1   = StateNo = 1505
trigger2   = StateNo = 1515
value      = 1560

[State -1:          Ready, 8]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "a"
trigger1   = StateNo = 1525
trigger2   = StateNo = 1535
trigger3   = StateNo = 1565
value      = 1570

[State -1:          Get UP, 1]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = command = "up"
trigger1   = StateNo = 1505
trigger2   = StateNo = 1515
trigger3   = StateNo = 1525
trigger4   = StateNo = 1535
trigger5   = StateNo = 1545
trigger6   = StateNo = 1555
trigger7   = StateNo = 1565
trigger8   = StateNo = 1575
value      = 1000

[State -1:          Get UP, 2]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
trigger1   = StateNo = 1545
trigger1   = (command = "holdfwd" || command = "holdback" || command = "a")
trigger2   = StateNo = 1555
trigger2   = (command = "holdfwd" || command = "holdback")
trigger3   = Power < 1000 || !var(27)
trigger3   = StateNo = 1545 || StateNo = 1555
trigger3   = command = "c" || command = "b"
value      = 1010

;==============================================================================;
; 防御行動
;==============================================================================;
;------------------------------------------------------------------------------;
; リフレクト
;------------------------------------------------------------------------------;
[State -1:          Stand Reflect]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = (command = "y") || (command = "a" && command = "b")
triggerall = command != "holddown"
trigger1   = ctrl
trigger2   = StateNo = 1505         ; 以下リフレクトキャンセル
trigger3   = StateNo = 1515
trigger4   = StateNo = 1525
trigger5   = StateNo = 1535
trigger6   = StateNo = 1545
trigger7   = StateNo = 1555
trigger8   = StateNo = 1565
trigger9   = StateNo = 1575
trigger10  = palno = 12 && StateNo = 52
trigger11  = palno = 12 && (StateNo = [200,499])
value      = 900

[State -1:          Crouch Reflect]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = (command = "y") || (command = "a" && command = "b")
triggerall = command = "holddown"
trigger1   = ctrl
trigger2   = StateNo = 1505         ; 以下リフレクトキャンセル
trigger3   = StateNo = 1515
trigger4   = StateNo = 1525
trigger5   = StateNo = 1535
trigger6   = StateNo = 1545
trigger7   = StateNo = 1555
trigger8   = StateNo = 1565
trigger9   = StateNo = 1575
trigger10  = palno = 12 && StateNo = 52
trigger11  = palno = 12 && (StateNo = [200,499])
value      = 910

[State -1:          Air Reflect]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType = A
triggerall = (command = "y") || (command = "a" && command = "b")
trigger1   = ctrl
trigger2   = palno = 12 && (StateNo = 215 || (StateNo = [600,699]))
value      = 920

;==============================================================================;
; 通常行動
;==============================================================================;
;------------------------------------------------------------------------------;
; 立通常攻撃
;------------------------------------------------------------------------------;
[State -1:          Stand Special Medium Attack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "b" && command = "holdfwd"
triggerall = command != "holddown"
trigger1   = ctrl
trigger2   = var(10) = [1, 2]
value      = 215

[State -1:          Stand Hard Attack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "c"
triggerall = command != "holddown"
trigger1   = ctrl
trigger2   = var(10) = [1, 2]
value      = 220

[State -1:          Stand Medium Attack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "b"
triggerall = command != "holddown"
trigger1   = ctrl
trigger2   = var(10) = 1
value      = 210

[State -1:          Stand Light Attack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "a"
triggerall = command != "holddown"
trigger1   = ctrl
value      = 200

;------------------------------------------------------------------------------;
; 屈通常攻撃
;------------------------------------------------------------------------------;
[State -1:          Crouch Hard Atack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "c"
triggerall = command = "holddown"
trigger1   = ctrl
trigger2   = var(10) = [1, 2]
value      = 420

[State -1:          Crouch Medium Atack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "b"
triggerall = command = "holddown"
trigger1   = ctrl
trigger2   = var(10) = 1
value      = 410

[State -1:          Crouch Light Atack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType != A
triggerall = command = "a"
triggerall = command = "holddown"
trigger1   = ctrl
value      = 400

;------------------------------------------------------------------------------;
; 空通常攻撃
;------------------------------------------------------------------------------;
[State -1:          Air Hard Atack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType = A
triggerall = command = "c"
trigger1   = ctrl
trigger2   = var(10) = [1, 2]
value      = 620

[State -1:          Air Medium Atack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType = A
triggerall = command = "b"
trigger1   = ctrl
trigger2   = var(10) = 1
value      = 610

[State -1:          Air Light Atack]
type       = ChangeState
triggerall = !IsHelper
triggerall = !Var(59)
triggerall = StateType = A
triggerall = command = "a"
trigger1   = ctrl
value      = 600
