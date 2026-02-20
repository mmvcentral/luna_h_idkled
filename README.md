# Luna Himeki (Arrange)

**奔放的赏金猎人——露娜·姬木_arrange** — The Unrestrained Bounty Hunter

## Introduction

**Character name:** Luna Himeki (Luna=Himeki Arrange)  
**Display name:** Luna_Himeki_A  
**Original creator:** chikuchikugonzalez  
**Arrange creator:** 我不知道LED (IDKLED)  
**Source:** Vanguard Princess (ヴァンガードプリンセス / 先锋公主)  
**MUGEN compatibility:** Universal (1.0 / Win hybrid)

Luna Himeki is an arrange (二次改造) character based on chikuchikugonzalez's original Luna=Himeki. The arrange version features a completely redesigned assist system, new supers, enhanced blocking, and full AI rewrite.

## Character Storyline

One month after the L47-0053 special tank失控案 (out-of-control incident), a mysterious bounty hunter suddenly appeared in the sights of various factions. She fights in a style reminiscent of the Sacred Order's nuns, yet wears revealing attire that contrasts sharply with the Order's conservatism. Her two large-caliber semi-automatic pistols have never appeared in the Sacred Order's inventory, suggesting she does not belong to them. She appears to have undergone body modification surgery, though whether she has been implanted with the Electric Light Mechanism remains unknown. The identities of the two young girls and two young women who fight alongside her are equally mysterious—no information can be found on them. Beyond her name and current profession, nothing is known about her, including why she appeared at this point in time.

## Documentation Index

| Document | Description |
|----------|-------------|
| [docs/TRANSLATION.md](docs/TRANSLATION.md) | Translation tables for Japanese/Chinese comments in CNS, CMD, DEF, and ST files |
| [docs/log.md](docs/log.md) | Creator history logs and update journals |
| [docs/SYSTEM.md](docs/SYSTEM.md) | System architecture analysis (fight modes, skills, animations) |

## Migrated Content

Original Japanese and Chinese files have been consolidated into `docs/`:
- **人物说明.txt** → Content in [docs/log.md](docs/log.md) and [docs/TRANSLATION.md](docs/TRANSLATION.md)
- **原作者各项说明/** (README, VARIABLES, SKILLS, NOTICE, FAQ, SpecialThanks) → [docs/TRANSLATION.md](docs/TRANSLATION.md), [docs/log.md](docs/log.md)

The empty `原作者各项说明` folder may be removed.

## File Structure

| File | Purpose |
|------|---------|
| `Luna_Himeki_A.def` | Character definition |
| `Luna.cns` | Core CNS (constants, variables, base states) |
| `Luna.cmd` | Command definitions |
| `Luna.air` | Animation definitions |
| `common1.cns` | Common state definitions |
| `Config.st` | User-configurable settings |
| `System.st` | System states (block, reflect, etc.) |
| `NormalMoves.st` | Normal attacks |
| `SuperMoves.st` | Special moves |
| `HyperMoves.st` | Super moves |
| `TargetMoves.st` | Target / assist attacks |
| `Helpers.st` | Helper / projectile logic |
| `Poses.st` | Victory poses, win screens |
| `Compatibility.st` | Platform compatibility |

## License

**Creative Circle License**

This character is an edition/arrange (二次改造) from the original author. The following terms apply:

- **No third-degree edits:** Do not create further edits from this arrange. Use chikuchikugonzalez's original Luna=Himeki for that.
- **Code reference:** You may reference code and files freely.
- **Asset usage:** Follow the terms of the original authors (see [docs/log.md](docs/log.md) and [docs/TRANSLATION.md](docs/TRANSLATION.md) for credits).
- **Base stats:** Modifying attack, defense, power, life, etc. is allowed.
- **Video use:** Allowed; older versions may have video restrictions.
- **Commercial use:** Prohibited.
- **Distribution:** When sharing or reposting, include a link to the original release post.

**Contact:** QQ: 1370769884@QQ.com | Baidu Tieba: 我不知道LED

---

*For translation content and creator logs, see [docs/TRANSLATION.md](docs/TRANSLATION.md) and [docs/log.md](docs/log.md).*
