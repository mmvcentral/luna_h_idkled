# System Architecture Analysis

## Fight Modes (Palette / Power Level)

Luna Himeki uses palette number (P) to determine fight mode and power scaling:

| P | Mode | Description | Approx. Tier |
|---|------|-------------|--------------|
| 1–6 | Normal | Default mode, no special buffs | 凶上位 (凶 upper) |
| 7–11 | Enhanced | Extended invincibility, +20% ATK/DEF, improved move properties | 狂下–狂中 (狂 lower–mid) |
| 11 | Enhanced + | Same as 7–10 but with infinite power (meter) | 狂下上位–狂中中下位 |
| 12 | Limit | Max invincibility, most moves enhanced, guard cancel, super parry, half meter cost for 2+ bar moves, +50% ATK/DEF | 狂中上位–狂上位 |

### Mode-Specific Mechanics

- **7P+:** Block can parry projectiles; 7P+ block can paralyze opponent
- **12P:** Normal moves can whiff-cancel into block; all supers have parry; 5-bar instant kill conditions relaxed; assists usable during hitstun; [Excitability] debuff (poison, non-lethal)

---

## Skill Architecture

### Normal Moves (NormalMoves.st)

| State | Type | Notes |
|-------|------|-------|
| 200–2xx | Standing | Light (A), Medium (B), Heavy (C) |
| 220–2xx | Crouching | Light, Medium, Heavy |
| 240–2xx | Air | Light, Medium, Heavy |

- Light attacks break standing/air guard
- Medium breaks crouch guard
- 6B and P8 spin kick can cause air spin state

### Special Moves (SuperMoves.st)

**Stance system (准备姿势 1–8):**  
Stances derive from direction and attack inputs. Up (7/8/9) exits stance and reloads. Stance affects bullet reload count and meter gain.

| Move | Input | Notes |
|------|-------|-------|
| Spin Kick | →+B | Breaks crouch |
| Stance 1–8 | Various | Reload 1–3 bullets depending on stance |
| Reload | ↑ (in stance) | Returns to stand |
| Block | Y | Stand, crouch, air; parries projectiles (7P+); 7P+ can paralyze |
| Shooting 1–6 | Stance-dependent | Consume 1 bullet each |
| Blast Rain | ←↓←+A/B/C | Forward flip, different distances; air OK |
| Charm Bullet | →↓←+A | Heart projectile, paralyzes on hit |
| Gun Port Roar | →↓←+C / A+B+C | Heavy laser, block during draw |

### Super Moves (HyperMoves.st)

| Move | Cost | Notes |
|------|------|-------|
| EX Blast Rain | 1 bar | Short dash kick → clone air combo |
| Terminal Emission | 1 bar | Rush behind opponent, rapid fire |
| EX Gun Port Roar | 1 bar | Sustained laser, block during draw |
| Invisible | 3 bar (12P: 1.5) | Immune to projectiles, +50% first hit, -20% DEF, 10s |
| Death Bloom | 3 bar (12P: 1.5) | Teleport center, clone barrage, spin ender |
| Expose (意外收获) | 5 bar (12P: 2.5), HP condition | Parry instant kill |

### Final Attack (月神出击)

- **Cost:** 5 bar (12P: 3 bar) + 5 Heart Marks (12P: 3)
- **Heart Marks:** Gained by landing different supers (1 per unique super except Expose)
- **Effect:** Wall dive, instant kill on hit; 7P+ unblockable; 12P enhanced

---

## Animation & Counter-Party Mapping

### System.st

- **900/901:** Reflect (Stand) — ReversalDef for SA, AA (1–6P); SA, AA, AT (7–11P); SA, AA, AT, AP (12P)
- **Block states:** Stand, crouch, air block with different reversal attributes by P

### Helpers.st

- **7700/7701:** Reflect Shield, Reflect Shield Effect
- **5335/5336:** Explosion / spark helpers
- **6550:** Hyper Effect
- **6900:** Hyper Cut-In (super flash)

### Poses.st

- **180:** Victory pose; triggers Final Win helper (29998) on match end
- **29999:** Center helper for camera

### Compatibility.st

- **5900:** Round init; clears vars, sets sysfvar for resolution, spawns Config Helper (9000)
- Config.st **9000:** Loads all user toggles (AI, block level, combo correction, etc.)

---

## Variable Usage (Key)

| Var | Purpose |
|-----|---------|
| 4 | UI X |
| 9 | Cut-in / super flash mode |
| 21 | [Excitability] toggle (12P) |
| 24 | Victory line language (0=JP, 1=EN, 2=CN) |
| 27 | Bullet count |
| 28 | Last bullet (special) |
| 45 | AI block level |
| 47 | AI precision defense level |
| 50 | Round / final win counter |
| 53 | Hyper Spark style (CAP/SNK) |
| 55 | Combo correction min hits |
| 59 | AI on/level |

| FVar | Purpose |
|------|---------|
| 38 | Combo correction rate |
| 39 | SuperPause defense multiplier |

---

## File Dependencies

```
Luna_Himeki_A.def
├── Luna.cns (st)
├── common1.cns (stcommon)
├── Compatibility.st (st1)
├── Config.st (st2)
├── Helpers.st (st3)
├── System.st (st4)
├── Poses.st (st5)
├── NormalMoves.st (st6)
├── SuperMoves.st (st7)
├── HyperMoves.st (st8)
└── TargetMoves.st (st9)
```
