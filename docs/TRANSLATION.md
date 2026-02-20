# Translation Reference

This document contains translations of comments and text from CNS, CMD, DEF, and ST files. Original text is preserved for reference.

---

## Luna.cmd — Button Layout & Commands

### Header
| Original (Japanese) | English |
|--------------------|---------|
| ルナ・姫木 from ヴァンガードプリンセス | Luna Himeki from Vanguard Princess |
| ボタン配置 | Button layout |
| デフォルト設定 | Default settings |
| デフォルトコマンド入力時間 (F) | Default command input time (frames) |
| 先行入力時間 (F) | Buffer input time (frames) |
| 超必殺攻撃 | Super / Hyper attacks |
| 必殺攻撃 | Special attacks |

### Command Names (as in file)
- Final Attack — 月神出击 (Moon God Strike)
- Expose — 意外收获 (Unexpected Harvest)
- Death Bloom — 死亡绽放
- Invisible — 隐身
- EX Blast Rain — EX腾空爆射
- EX Gun Port Roar — EX枪口咆哮
- Terminal Emission — 终结射击
- Final Support — 围攻 (Combined Assault)
- Support Character 1-1/1-2/1-3 — 雪拉 (Shera)
- Support Character 2-1/2-2/2-3 — 希尔达·莉泽 (Hilda Lize)

---

## Luna.cns — Data Section (Base Constants)

### [Data]
| Original | English |
|---------|---------|
| 体力 | Life / HP |
| パワー | Power / meter |
| 攻撃力 (%) | Attack (%) |
| 防御力 (%) | Defense (%) |
| 落下中防御力上昇率 (%) | Fall defense increase rate (%) |
| ダウン時間 (転び上がるまでの時間) | Down time (time until stand) |
| ジャグgleポイント | Juggle points |
| デフォルトスパークナンバー | Default spark number |
| ガードスパークナンバー | Guard spark number |
| KO時音声エコー効果 (1:on 0:off) | KO echo (1:on 0:off) |
| 音量ボリューム | Volume |
| IntPersistIndex | Integer persist index |
| FloatPersistIndex | Float persist index |

### [Size]
| Original | English |
|---------|---------|
| 横方向倍率 | X scale |
| 縦方向倍率 | Y scale |
| 後方コリジョン幅 | Back collision width |
| 前方コリジョン幅 | Front collision width |
| 後方コリジョン幅 (空中) | Back collision width (air) |
| 前方コリジョン幅 (空中) | Front collision width (air) |
| コリジョン高さ | Collision height |
| 攻撃距離 | Attack distance |
| 飛び道具攻撃距離 | Projectile attack distance |
| 飛び道具スケール適用 (1:on 0:off) | Projectile scale (1:on 0:off) |
| コリジョン頭部位座標 | Head position |
| コリジョン中心位置座標 | Mid position |
| 影描画位置座標 | Shadow offset |
| コリジョン描画位置座標 | Draw offset |

### [Velocity]
| Original | English |
|---------|---------|
| 前方歩行速度 | Walk forward speed |
| 後方歩行速度 | Walk back speed |
| 前方走り速度 | Run forward speed |
| 後方走り速度 | Run back speed |
| 垂直ジャンプ速度 (x, y) | Neutral jump speed |
| 後方ジャンプ速度 (x, y) | Back jump speed |
| 前方ジャンプ速度 (x, y) | Forward jump speed |
| 後方ダッシュジャンプ速度 (x, y) | Back dash jump speed |
| 前方ダッシュジャンプ速度 (x, y) | Forward dash jump speed |
| 垂直空中ジャンプ速度 (x, y) | Neutral air jump speed |
| 後方空中ジャンプ速度 (x, y) | Back air jump speed |
| 前方空中ジャンプ速度 (x, y) | Forward air jump speed |
| 以下 MUGEN 1.0用 | Below: MUGEN 1.0 |
| 地上受撃時の速度 (x, y) | Ground hit velocity |
| 空中受撃時の速度倍率 (x, y) | Air hit velocity multiplier |
| 空中受撃時の速度追加 (x, y) | Air hit velocity add |
| 空中受撃時の後方移動速度 (command = "holdback" 時) | Air hit back velocity |
| 空中受撃時の前方移動速度 (command = "holdfwd" 時) | Air hit forward velocity |
| 空中受撃時の上方向移動速度 (command = "holdup" 時) | Air hit up velocity |
| 空中受撃時の下方向移動速度 (command = "holddown" 時) | Air hit down velocity |

### [Movement]
| Original | English |
|---------|---------|
| 空中ジャンプ回数 | Air jump count |
| 空中ジャンプ必要高度 | Air jump required height |
| 重力 | Gravity |
| 立ち摩擦係数 | Stand friction |
| しゃがみ摩擦係数 | Crouch friction |
| 立ち摩擦で静止摩擦に移る速度 | Stand friction threshold |
| しゃがみ摩擦で静止摩擦に移る速度 | Crouch friction threshold |
| 落ち着き摩擦で落下する高さ | Air hit ground level |
| 落下摩擦で地上受撃が始まる高さ | Ground recover threshold |
| 地上受撃でコリが地上に着く高さ | Ground recover groundlevel |
| 空中受撃が使える落下速度 | Air recover threshold |
| 空中受撃時の重力加速度 | Air recover yaccel |
| 転倒時のコリが地上に着く高さ | Trip groundlevel |
| 地上バウンド時の位置 (x, y) | Down bounce offset |
| 地上バウンド時の重力加速度 | Down bounce yaccel |
| 地上バウンド時に地面に着く高さ | Down bounce groundlevel |
| ダウン時に静止摩擦に移る速度 | Down friction threshold |

---

## Config.st — State Labels (Multilingual)

Config.st uses triple comments (Chinese, Japanese, English). Key labels:

| Chinese | Japanese | English |
|---------|----------|---------|
| AI开关与AI等级设置 | AIスイッチとAIレベル設定 | AI switch and AI level setting |
| AI精确防御等级设置 | AI精確防御レベル設定 | AI precision defense level setting |
| AI格挡频率等级设置 | AIブロックレベル設定 | AI block level setting |
| 超必杀闪光风格选择 | 超必殺技エフェクト選択 | Hyper-Spark Effect Groove setting |
| 胜利台词语种选择 | 勝利セリフ言語選択 | Language choice of victory words |
| 连击补正最低触发hit数设置 | コンボ補正最低HIT数設定 | Minimum trigger hit number for combo correction |
| 连击补正程度设置 | コンボ補正率設定 | Combo correction rate setting |
| 对手在超级暂停时的防御力补正程度设置 | SuperPause中相手防御力補正率設定 | Defense compensation for opponent in Super Pause |
| 【兴奋度】开关（12P专用） | 【興奮度】スイッチ（12P専用） | [Excitability] switch (12P only) |
| 超杀立绘开关 | 超必殺技カッティングスイッチ | Cut-in switch of super kill |
| 援护头像X坐标 | サポーター画像X座標 | Supporter portrait X coordinate |
| 援护头像Y坐标 | サポーター画像Y座標 | Supporter portrait Y coordinate |

---

## 原作者各项说明 — Original Creator Notes

### README.txt (chikuchikugonzalez)
| Original | English |
|----------|---------|
| キャラクター名 | Character name |
| ルナ・姫木 | Luna Himeki |
| 出典 | Source |
| ヴァンガードプリンセス | Vanguard Princess |
| 作った人 | Creator |
| 備考 | Notes |
| 1.0 / Win版のハイブリッド仕様で再構築 | Rebuilt as 1.0/Win hybrid |
| 開発は1.0ベース | Development based on 1.0 |
| バージョン管理はMercurial | Version control: Mercurial |
| 注意 | Notice |
| 基本的に新MUGEN (>=1.0) 用 | Basically for new MUGEN (>=1.0) |
| デフォルトで簡易AIが搭載 | Simple AI included by default |
| 設定について | Settings |
| リバティアーツ始動エフェクト | Liberty Arts start effect |
| コンボ補正 | Combo correction |
| サポートキャラクター | Support character |
| 連絡先 | Contact |

### SKILLS.txt (Original)
| Original | English |
|----------|---------|
| キー方向 (右向き時) | Key directions (facing right) |
| ボタン配置 | Button layout |
| 通常攻撃 | Normal attacks |
| 弱攻撃 / 中攻撃 / 強攻撃 | Light / Medium / Heavy |
| サポート / リフレクト | Support / Reflect |
| 受身 | Tech / recovery |
| ジャストディフェンス (上段/下段/空中) | Just defense (high/low/air) |
| リボルバーメゾット (壱/弐) | Revolver Method (1/2) |
| ブラストレイン | Blast Rain |
| ガンポートロア | Gun Port Roar |
| チャームバレット | Charm Bullet |
| リバティーアーツ | Liberty Arts |
| ターミナルエミッション | Terminal Emission |
| 構えについて | About stances |
| 構え中に上要素で構え解除 | Up input in stance to exit |
| 構え中にA+B or Eでリフレクトへ強制移行 | A+B or E in stance to force reflect |

### VARIABLES.txt (Original)
| Original | English |
|----------|---------|
| 本体 | Main body |
| 整数変数 | Integer variables |
| 浮動小数点変数 | Float variables |
| 超必殺技消費ゲージ量 | Super meter cost |
| チェーンコンボフラグ | Chain combo flag |
| スーパーキャンセルフラグ | Super cancel flag |
| ブロッキング方向/時間 | Blocking direction/time |
| ジャストディフェンス有効時間 | Just defense active time |
| サポートゲージ量 | Support gauge |
| 残弾数 | Bullet count |
| ラストシューティング残弾数 | Last shot bullet count |
| カーネル空間 | Kernel space |

### NOTICE.txt (Original)
| Original | English |
|----------|---------|
| 製作物に関する注意事項など | Notice regarding works |
| 改変・改造について | Modification / editing |
| 特に制限しません | No particular restrictions |
| AIについて | About AI |
| 動画とか | Videos etc. |
| 動作環境について | Operating environment |
| タッグ戦に関して | Regarding tag battle |

### FAQ.txt (Original)
| Original | English |
|----------|---------|
| キャラクター選択画面に正常に表示されません | Character does not display correctly on select screen |
| 登録するバージョンが間違っている | Wrong version registered |
| Win版用を登録してください | Please register Win version |

---

## 人物说明.txt — Character Description (Chinese)

Key terms used in 人物说明.txt:

| Chinese | English |
|---------|---------|
| 奔放的赏金猎人 | Unrestrained bounty hunter |
| 露娜·姬木 | Luna Himeki |
| 适合mugen版本 | MUGEN version compatibility |
| 通用 | Universal |
| 人物包 | Character pack |
| 二次改造 | Second-degree edit / arrange |
| 三次改变 | Third-degree edit (prohibited) |
| 人物基础属性 | Character base stats |
| 攻防、能量值、生命值 | Attack, defense, power, life |
| 人物设定 | Character setting |
| 主要改变点 | Main changes |
| 援护系统 | Assist system |
| 格挡 | Block / parry |
| 弹幕 | Projectiles / bullet curtain |
| 麻痹 | Paralyze |
| 超杀 | Super move |
| 即死技 | Instant kill |
| 必杀技 | Special move |
| 普通技 | Normal move |
| 出招表 | Move list |
| 更新日志 | Update log |
