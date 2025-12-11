# HacknSlash - Souls-like Combat Edition

A 2D hack-and-slash platformer with deep, skill-based combat inspired by **Sekiro**, **Hollow Knight**, and **Dark Souls**.

![Version](https://img.shields.io/badge/version-2.0.0-blue)
![Godot](https://img.shields.io/badge/Godot-4.4-green)
![Status](https://img.shields.io/badge/status-playable-success)

---

## 🎮 What Makes This Special?

This isn't your typical button-masher. We've implemented a **deep combat system** that rewards:

- ⚔️ **Perfect Timing** - Sekiro-style parries with tight 0.15s windows
- 🛡️ **Resource Management** - Stamina for attacks and dodges
- 💪 **Aggressive Play** - Posture system that rewards pressure
- 🎯 **Pattern Recognition** - Enemy telegraphs and attack patterns
- 🌟 **Skill Expression** - Multiple viable playstyles

---

## 🚀 Quick Start

1. **Open Project** in Godot 4.4
2. **Run** `scenes/stage_level.tscn`
3. **Fight** 2 Golems with the new combat system
4. **Master** the parry timing
5. **Dominate** with perfect parries!

---

## 📖 Documentation

| Document | Description |
|----------|-------------|
| [QUICK_START.md](QUICK_START.md) | Beginner-friendly guide with controls and tips |
| [COMBAT_SYSTEM.md](COMBAT_SYSTEM.md) | Complete system documentation and strategies |
| [COMBAT_FLOW.md](COMBAT_FLOW.md) | Visual diagrams and decision trees |
| [IMPROVEMENTS_SUMMARY.md](IMPROVEMENTS_SUMMARY.md) | Overview of all changes |
| [CHANGELOG.md](CHANGELOG.md) | Detailed change history |

---

## 🎯 Core Mechanics

### Stamina System
Manage your resources carefully:
- **100 max stamina**
- **Attacks cost 20**
- **Dodges cost 25**
- **Regenerates 25/second**

### Posture System (Sekiro-Inspired)
Break your enemy's guard:
- **0-100 posture meter**
- **Fills from damage and blocks**
- **Break at 100 = 4s stun**
- **Massive damage opportunity**

### Parry System
Master the timing:
- **Perfect Parry (0.15s)**: Huge rewards, breaks posture fast
- **Normal Parry (0.3s)**: Good rewards, solid option
- **Block**: Safe but fills your posture

### Dodge Roll
I-frames for days:
- **0.4s invincibility**
- **Dodge through attacks**
- **Costs 25 stamina**

---

## 🎮 Controls

| Action | Input | Cost |
|--------|-------|------|
| Move | A/D | Free |
| Jump | Space (air) | Free |
| Dodge Roll | Space (ground) | 25 Stamina |
| Attack | Left Mouse | 20 Stamina |
| Parry | Right Mouse (tap) | Free |
| Block | Right Mouse (hold) | Free |

---

## 💡 Combat Tips

### For Beginners
1. Watch for enemy **red glow** (telegraph)
2. Practice **parry timing** (tap right mouse)
3. **Manage stamina** - don't spam attacks
4. **Watch posture bar** - back off when red
5. Use **dodge i-frames** to escape

### For Advanced Players
1. **Perfect parry** every attack (0.15s window)
2. **Pressure posture** aggressively
3. **Punish breaks** with full combos
4. **Mix parries and dodges** situationally
5. **Never get hit** - flawless victories

---

## 📊 Stats

### Player
- **Health**: 100
- **Stamina**: 100
- **Posture**: 100 max
- **Attacks**: 12/20/25 damage
- **Speed**: 300 (450 dodge)

### Golem Enemy
- **Health**: 150
- **Posture**: 100 max
- **Damage**: 25
- **Speed**: 30
- **Attack Range**: 40 units

---

## 🎨 Features

### Visual Feedback
- ✨ **Hitstop** - Freeze frames on impacts
- 📷 **Camera Shake** - Dynamic intensity
- 🎨 **Color Coding** - Posture danger levels
- 🔴 **Telegraphs** - Red glow before attacks
- 💙 **Stun Effects** - Blue tint on posture break

### UI Elements
- ❤️ **Health Bar** - Red, shows HP
- ⚡ **Stamina Bar** - Green, shows stamina
- 🛡️ **Posture Bar** - Color-coded danger
- 👹 **Enemy Bars** - Health and posture above enemies

---

## 🏆 Playstyles

### Aggressive (Sekiro)
- Stay in enemy's face
- Parry everything
- Break posture fast
- High risk, high reward

### Defensive (Dark Souls)
- Keep distance
- Dodge through attacks
- Counter-attack safely
- Low risk, steady damage

### Balanced (Hollow Knight)
- Mix offense and defense
- Adapt to situations
- Manage resources
- Versatile approach

---

## 🔧 Technical Details

### Built With
- **Engine**: Godot 4.4
- **Language**: GDScript
- **Platform**: Mobile (adaptable)
- **Rendering**: Mobile renderer

### Code Quality
- ✅ Zero compilation errors
- ✅ Modular architecture
- ✅ Extensive documentation
- ✅ Performance optimized

---

## 📈 Progression Path

```
BEGINNER → INTERMEDIATE → ADVANCED → MASTER
   ↓            ↓             ↓          ↓
 Block      Normal Parry  Perfect    Flawless
 Dodge      Posture Break  Parry     Victory
 Attack     Combos        Pressure   Style
```

---

## 🎯 Design Philosophy

**"Hesitation is defeat."** - Sekiro

This combat system is designed around:
1. **Skill over stats** - Timing beats button mashing
2. **Risk/reward** - Aggressive play is rewarded
3. **Multiple solutions** - Parry, dodge, or block
4. **Clear feedback** - You always know what happened
5. **Fair challenge** - Telegraphs give you time to react

---

## 🚧 Future Enhancements

Potential additions:
- [ ] Multiple enemy types
- [ ] Combo system
- [ ] Special moves
- [ ] Weapon variety
- [ ] Boss fights
- [ ] Progression system

---

## 🙏 Inspired By

- **Sekiro: Shadows Die Twice** - Posture and parry system
- **Hollow Knight** - Stamina and dodge mechanics
- **Dark Souls** - Resource management and challenge

---

## 📝 License

This is a learning project showcasing advanced combat mechanics in Godot.

---

## 🎮 Ready to Play?

1. Load `scenes/stage_level.tscn`
2. Read [QUICK_START.md](QUICK_START.md)
3. Practice your parries
4. Become a master!

**Remember**: Perfect parries are the key to victory! ⚔️

---

Made with ❤️ and lots of parry practice
