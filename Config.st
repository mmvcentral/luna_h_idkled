;==============================================================================;
;                  [ 露娜·姬木 from 《先锋公主》 ]                  ;
;==============================================================================;

;==============================================================================;
;                           [ 设置文件 ]                               ;
;==============================================================================;
[Statedef 9000]
type = S
anim = 9999
ctrl = 0

;==============================================================================;
[State 9000:            AI开关与AI等级设置]
;                              AIスイッチとAIレベル設定
;                              AI switch and AI level setting
type     = VarSet

trigger1 = 1;←此处可选择是否开启角色AI（常时），1为开启，0为关闭，默认为1
;                   ←ここでキャラクターAI(常时)を開くかどうかを選択できます。1はオープン、0はクローズ、デフォルトは1です
;                   ←Here you can choose whether to enable the character AI (always), 1 is on, 0 is off, default is 1
v        = 59

value    = 10;←此处可设置AI等级，最低为1，最高为11,设置为11时为常时超反应，默认为10
;                    ←ここでAIレベルを設定できます。最低1、最高11、11に設定した場合は常時間超反応です。デフォルトは10です
;                    ←Here you can set the AI level, the lowest is 1, the highest is 11, when set to 11 is the constant super reaction, the default is 10

;==============================================================================;
[State 9000:            AI精确防御等级设置]
;                              AI精確防御レベル設定
;                              AI precision defense level setting
type     = VarSet
trigger1 = Var(59)
v        = 47

value    = 3;←此处可设置AI进行精确防御的概率等级，0-10级可供设置，数字越大精确防御的概率越高，默认为3
                  ;←ここではAI精確な防御レベルを設定します。0-10レベルは設定できます。数字が大きいほど精確に防御する確率が高く、デフォルトは3です
                  ;←Here you can set the level of AI precision defense. 0-10 levels can be set. The higher the number, the higher the probability of precise defense. The default is 3.

;==============================================================================;
[State 9000:            AI格挡频率等级设置]
;                              AIブロックレベル設定
;                              AI block level setting
type     = VarSet
trigger1 = Var(59)
v        = 45

value    = 9;←此处可设置AI进行格挡的频率等级，0-10级可供设置，数字越大格挡的频率越高，默认为9
;                  ←ここではAIブロックレベルを設定できます。0-10レベルで設定できます。数字が大きいほどブロックの確率が高くなります。デフォルトは9です。
;                  ←Here you can set the level of the AI block, 0-10 can be set, the higher the number, the higher the probability of the block, the default is 9

;==============================================================================;
[State 9000:            超必杀闪光风格选择]
;                              超必殺技エフェクト選択
;                              Hyper-Spark Effect Groove setting
type     = VarSet
trigger1 = 1
v        = 53

value    = 1;←此处可选择超必杀闪光的演出风格，1为CVS CAP GROOVE风格，0为CVS SNK GROOVE风格，默认为1
;                  ←ここでは超必殺技エフェクト演出スタイルを選択できます。1はCVS CAP GROOVEスタイル、0はCVS SNK GROOVEスタイル、デフォルトは1です。
;                  ←Here you can choose the Hyper-Spark Effect Groove, 1 for CVS CAP GROOVE style, 0 for CVS SNK GROOVE style, default is 1

;==============================================================================;
[State 9000:            胜利台词语种选择]
;                              勝利セリフ言語選択
;                              Language Choice of Victory Words
type     = VarSet
trigger1 = 1
v        = 24

value    = 1;←此处可选择胜利台词的语种，0为日语，1为英语，2为汉语，默认为1
;                  ←ここで勝利セリフを選ぶことができます。0は日本語、1は英語、2は中国語で、デフォルトは1です
;                  ←Here you can choose the language of the victory words, 0 is Japanese, 1 is English, 2 is Chinese, the default is 1

;==============================================================================;
[State 9000:            连击补正最低触发hit数设置]
;                              コンボ補正最低HIT数設定
;                              Minimum Trigger Hit Number for Continuous Correction setting
type     = VarSet
trigger1 = 1
v        = 55

value    = 1;←此处可修改角色连击补正开始生效的最低hit数，默认为1（从第一击开始触发连击补正），设置为小于0的数字时关闭连击补正
;                  ←ここでコンボ補正がかけられるようにする必要なHIT数を設定します。デフォルトは1です(第一ヒットからコンボ補正を開始します)。0以下の数字に設定するとコンボ補正がオフになります。
;                  ←Here you can set the minimum number of hits that the character combo correction will take effect. The default is 1 (triggering the combo correction from the first hit). When the number is less than 0, the combo correction is turned off.

;==============================================================================;
[State 9000:            连击补正程度设置]
;                              コンボ補正率設定
;                              Combo correction rate setting
type     = VarSet
trigger1 = 1
fv       = 38

value    = 0.9;←此处可设置连击补正的修正程度，在连击补正最低触发hit数为1以上生效，默认为0.9（每次连击减少10%攻击力），设置为小于1的数时为常规补正（连击数越高伤害越低），设置为大于1的数时为逆补正（连击数越高伤害越高），设置为1时为无补正（伤害不随连击数变化）
;                    ←ここでコンボ補正の補正率を設定できます。コンボ補正の最低トリガ数が1以上で有効です。デフォルトは0.9（hitあたり10%の攻撃力が減少します。1未満の数に設定した場合は通常補正（hit数が高いほどダメージが低い）、1より大きい数に設定した場合は逆補正（hit数が高いほどダメージが高くなります）、1に設定した場合は無補正（ヒットごとのダメージは変わらない）
;                    ←Here, you can set the correction level of the combo correction. The minimum number of hits for the combo correction is 1 or more. The default is 0.9 (10% attack reduce per combo). When it is set to less than 1, it is normal correction. The higher the number of combos, the lower the damage. When set to a number greater than 1, it is the inverse correction (the higher the number of combos, the higher the damage). When set to 1, it is uncorrected (the damage does not change with the number of combos)

;==============================================================================;
[State 9000:            对手在超级暂停时的防御力补正程度设置]
;                              SuperPause中相手防御力補正率設定
;                              Defense Compensation Degree Settings for Opponents in Super Pause
type     = VarSet
trigger1 = 1
fv       = 39

value    = 0.75;←此处可设置对手在超级暂停时的防御力补正程度，默认为0.75（防御力降低25%），设置为小于1的数对手防御力下降，设置为大于1的数时对手防御力上升，设置为1时对手防御力无变化，设置为0时对手防御力由主程序mugen.cfg中的相关设置决定
;                       ←ここでは、相手のSuperPause時の防御力補正の程度を設定できます。デフォルトは0.75（防御力25%低減）で、1未満に設定した数の相手の防御力が下がり、1より大きい数に設定した場合は相手の防御力が上昇し、1に設定した場合は相手の防御力が変化しません。0に設定した場合は、相手の防御力はメインプログラムmugen.cfgで設定されます。
;                       ←Here you can set the enemy's defensive correction when SuperPause, the default is 0.75 (the defense is reduced by 25%), the enemy's defense reduced when it set to less than 1, the enemy's defense increased when it set to a number greater than 1. At 1, there is no change in the enemy's defense. When set to 0, the enemy's defense is determined by the relevant settings in the main program mugen.cfg.

;==============================================================================;
[State 9000:            【兴奋度】开关（12P专用）]
;                              【興奮度】スイッチ（12P専用）
;                               [Excitability] switch (Only for 12P)
type     = VarSet
trigger1 = 1
v        = 21

value    = 1;←此处可选择是否开启12P专用Debuff【兴奋度】，开启后攻击会附带一定的毒伤，使敌人在受击状态中持续损血（不致死），1以上开启，数字越大，对手损血速度越快。默认为1
;                  ←ここでは12P専用Debuff【興奮度】をオンにするかどうかを選択してください。オープン後は攻撃に一定の毒傷がつき、敵にダメージを与え続けます(死には至らない)。1以上オープン、数字が大きいほど、敵のHPを失うスピードが速くなります。デフォルトは1
;                  ←Here you can choose whether to enable 12P Debuff [Excitability], The attack will carry a certain poison, so that the enemy will continue to lose HP in the state of being hit (can't kill enemy), more than 1 open, the greater the number, the enemy's HP loss the faster the speed. The default is 1

;==============================================================================;
[State 9000:            超杀立绘开关]
;                              超必殺技カッティングスイッチ
;                              Cut-in Switch of Superkill
type     = VarSet
trigger1 = 1
v        = 9

value    = 2;←此处可选择是否开启超杀立绘。设置为3，则开启超杀立绘，5气即死技【意外收获】无圣光，开启最终胜利演出；设置为2，则开启超杀立绘，5气即死技【意外收获】打上圣光，开启最终胜利演出；设置为1，则关闭超杀立绘，5气即死技【意外收获】打上圣光，关闭最终胜利演出；设置为0，则关闭全部立绘演出；默认为2
;                  ←機械翻訳は難しいです......つまり、段階によって超必殺技の演出効果を修正します。全部で3、2、1、0の4段階があります。デフォルトは2
;                  ←Here you can choose whether to open the super killing cut-in. Set to 3, then open the super kill cut-in, 【意外收获】has no holy light, open the final victory performance; set to 2, then open the super kill cut-in, 【意外收获】has holy light, turn on the final victory performance; set to 1, close the super killing cut-in, 【意外收获】has holy light, close the final victory performance; set to 0, then close all the cut-in performance; default is 2

;==============================================================================;
;UI界面坐标设置
;==============================================================================;

[State 8200:            援护头像X坐标]
;                              サポーター画像X座標
;                              Supporter Portrait X-coordinates
type     = VarSet
trigger1 = 1
v        = 4
value    = 80;←此处可调整援护头像的X坐标，数字增大则援护头像向右移动，数字减小则援护头像向左移动
;                    ←ここで サポーター画像のX座標を調整できます。数字が大きくなると サポーター画像は右に移動し、数字が小さくなると サポーター画像は左に移動します。
;                    ←Here you can adjust the X coordinate of the Supporter Portrait. When the number is increased, the Supporter Portrait moves to the right. When the number is decreased, the Supporter Portrait moves to the left.

[State 8200:            援护头像Y坐标]
;                              サポーター画像Y座標
;                              Supporter Portrait Y-coordinates
type     = VarSet
trigger1 = 1
v        = 5

value    = 80;←此处可调整援护头像的Y坐标，数字增大则援护头像向下移动，数字减小则援护头像向上移动
;                    ←ここで サポーター画像のY座標を調整できます。数字が大きくなると サポーター画像は下に移動し、数字が小さくなると サポーター画像は上に移動します。
;                    ←Here you can adjust the Y coordinate of the Supporter Portrait. When the number is increased, the Supporter Portrait moves down. When the number is decreased, the Supporter Portrait moves up.

[State 8200:            子弹数图标X坐标]
;                              弾数アイコンX座標
;                              Bullet icon X coordinates
type     = VarSet
trigger1 = 1
v        = 6

value    = 0;←此处可调整子弹数图标的X坐标，数字增大则图标向后移动，数字减小则图标向前移动
;                  ←ここでは弾数アイコンのX座標を調整し、数字を大きくするとアイコンが後ろに移動し、数字を小さくするとアイコンが前に移動します。
;                  ←Here you can adjust the X coordinate of the bullet icon. When the number is increased, the icon moves backward. When the number is decreased, the icon moves forward.

[State 8200:            子弹数图标Y坐标]
;                              弾数アイコンY座標
;                              Bullet icon Y coordinates
type     = VarSet
trigger1 = 1
v        = 7

value    = 0;←此处可调整子弹数图标的Y坐标，数字增大则图标向上移动，数字减小则图标向下移动
;                  ←ここでは弾数アイコンのY座標を調整し、数字を大きくするとアイコンが上ろに移動し、数字を小さくするとアイコンが下に移動します。
;                  ←Here you can adjust the Y coordinate of the bullet icon. When the number is increased, the icon moves up. When the number is decreased, the icon moves down.

[State 8200:            最终攻击计数图标X坐标]
;                              ハートアイコンX座標
;                              Heart icon X coordinate
type     = VarSet
trigger1 = 1
v        = 22

value    = 80;←此处可调整最终攻击计数图标的X坐标，数字增大则图标向前移动，数字减小则图标向后移动
;                    ←ハートアイコンのX座標を設定し、数字を大きくするとアイコンが前に移動し、数字を小さくするとアイコンが後ろに移動します。
;                    ←Here you can adjust the X coordinate of the heart icon. When the number is increased, the icon moves forward. When the number decreases, the icon moves backward.

[State 8200:            最终攻击计数图标Y坐标]
;                              ハートアイコンY座標
;                              Heart icon Y coordinate
type     = VarSet
trigger1 = 1
v        = 23

value    = 80;←此处可调整最终攻击计数图标的Y坐标，数字增大则图标向下移动，数字减小则图标向上移动
;                    ←ハートアイコンのY座標を設定し、数字を大きくするとアイコンが下に移動し、数字を小さくするとアイコンが上ろに移動します。
;                    ←Here you can adjust the Y coordinate of the heart icon. When the number is increased, the icon moves down. When the number decreases, the icon moves up.

;==============================================================================;
; 各项设置到此为止(End)
;==============================================================================;
;------------------------------------------------------------------------------;
; 以下勿动
;------------------------------------------------------------------------------;
[State 9000:            AI Switch & AI Level]
type     = ParentVarSet
trigger1 = 1
v        = 59
value    = var(59)

[State 9000:            AI Just Defence Level]
type     = ParentVarSet
trigger1 = 1
v        = 47
value    = var(47)

[State 9000:            AI Blocking Level]
type     = ParentVarSet
trigger1 = 1
v        = 45
value    = var(45)

[State 9000:            Set Hyper-Spark Groove]
type     = ParentVarSet
trigger1 = 1
v        = 53
value    = var(53)

[State 9000:            Set Words Language]
type     = ParentVarSet
trigger1 = 1
v        = 24
value    = var(24)

[State 9000:            Set Attack Correction Hit Count]
type     = ParentVarSet
trigger1 = 1
v        = 55
value    = var(55)

[State 9000:            Set Attack Correction Ratio]
type     = ParentVarSet
trigger1 = 1
fv       = 38
value    = fvar(38)

[State 9000:            Set Enemy Defence Correction in SuperPause]
type     = ParentVarSet
trigger1 = 1
fv       = 39
value    = fvar(39)

[State 9000:            Degree of Sexual]
type     = ParentVarSet
trigger1 = 1
v        = 21
value    = var(21)

[State 8200:            Cutting Switch]
type     = ParentVarSet
trigger1 = 1
v        = 9
value    = var(9)

[State 8200:            Supprot Face Pos X]
type     = ParentVarSet
trigger1 = 1
v        = 4
value    = var(4)

[State 8200:            Supprot Face Pos Y]
type     = ParentVarSet
trigger1 = 1
v        = 5
value    = var(5)

[State 8200:            Gauge Pos X]
type     = ParentVarSet
trigger1 = 1
v        = 6
value    = var(6)

[State 8200:            Gauge Pos Y]
type     = ParentVarSet
trigger1 = 1
v        = 7
value    = var(7)

[State 8200:            Heart X]
type     = ParentVarSet
trigger1 = 1
v        = 22
value    = var(22)

[State 8200:            Heart Y]
type     = ParentVarSet
trigger1 = 1
v        = 23
value    = var(23)

;------------------------------------------------------------------------------;
; 自毁
;------------------------------------------------------------------------------;
[State 9000:            Destroy]
type     = DestroySelf
trigger1 = RoundState > 1
