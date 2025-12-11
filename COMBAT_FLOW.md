# Combat System Flow Diagram

## 🔄 Combat Loop

```
┌─────────────────────────────────────────────────────────┐
│                    COMBAT ENCOUNTER                      │
└─────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────┐
│              Enemy Detects Player (Chase)                │
│  • Moves toward player at SPEED 30                       │
│  • Stops when within ATTACK_RANGE (40 units)            │
└─────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────┐
│           Enemy Telegraphs Attack (0.8s)                 │
│  • Glows RED (visual warning)                            │
│  • Stops moving                                          │
│  • Player has time to react                              │
└─────────────────────────────────────────────────────────┘
                            │
                            ▼
                    ┌───────┴───────┐
                    │               │
                    ▼               ▼
        ┌──────────────────┐  ┌──────────────────┐
        │  PLAYER REACTS   │  │  PLAYER IGNORES  │
        └──────────────────┘  └──────────────────┘
                │                       │
        ┌───────┴───────┐              │
        │               │               │
        ▼               ▼               ▼
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│ PERFECT      │ │ NORMAL       │ │ GETS HIT     │
│ PARRY        │ │ PARRY        │ │              │
│ (0.15s)      │ │ (0.3s)       │ │ • 25 damage  │
│              │ │              │ │ • 25 posture │
│ Rewards:     │ │ Rewards:     │ │ • Knockback  │
│ • 80 posture │ │ • 40 posture │ │ • Hitstop    │
│   to enemy   │ │   to enemy   │ │              │
│ • +30 stam   │ │ • +15 stam   │ └──────────────┘
│ • +10 health │ │ • -15 posture│
│ • -30 posture│ │              │
│ • Huge shake │ │ • Med shake  │
└──────────────┘ └──────────────┘
        │               │
        └───────┬───────┘
                │
                ▼
┌─────────────────────────────────────────────────────────┐
│              Check Enemy Posture                         │
│  • If >= 100: POSTURE BREAK (4s stun)                   │
│  • If < 100: Continue fighting                           │
└─────────────────────────────────────────────────────────┘
                │
        ┌───────┴───────┐
        │               │
        ▼               ▼
┌──────────────┐ ┌──────────────┐
│ POSTURE      │ │ CONTINUE     │
│ BROKEN       │ │ COMBAT       │
│              │ │              │
│ • Enemy stun │ │ • Attack CD  │
│ • 2x damage  │ │   (2 seconds)│
│ • Free hits  │ │ • Repeat     │
│ • 4s window  │ │   cycle      │
└──────────────┘ └──────────────┘
```

---

## 🎯 Player Decision Tree

```
Enemy Glows Red (Telegraph)
        │
        ▼
    [DECISION]
        │
    ┌───┴───┬───────┬───────┐
    │       │       │       │
    ▼       ▼       ▼       ▼
┌───────┐ ┌────┐ ┌────┐ ┌────┐
│PERFECT│ │NORM│ │DODG│ │BLOC│
│PARRY  │ │PARR│ │E   │ │K   │
│       │ │Y   │ │    │ │    │
│⭐⭐⭐⭐⭐│ │⭐⭐⭐⭐│ │⭐⭐⭐ │ │⭐⭐  │
│       │ │    │ │    │ │    │
│BEST   │ │GOOD│ │SAFE│ │OKAY│
└───────┘ └────┘ └────┘ └────┘
```

---

## 📊 Posture System Flow

```
┌─────────────────────────────────────────────────────────┐
│                    POSTURE METER                         │
│  [████████████████████████████████████████] 0-100        │
└─────────────────────────────────────────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        │                   │                   │
        ▼                   ▼                   ▼
┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│   SAFE       │  │   CAUTION    │  │   DANGER     │
│   0-40       │  │   40-70      │  │   70-100     │
│   (Blue)     │  │   (Orange)   │  │   (Red)      │
│              │  │              │  │              │
│ • Fight      │  │ • Be careful │  │ • BACK OFF!  │
│   normally   │  │ • Watch bar  │  │ • Let it     │
│              │  │              │  │   recover    │
└──────────────┘  └──────────────┘  └──────────────┘
                                              │
                                              ▼
                                    ┌──────────────┐
                                    │ POSTURE = 100│
                                    │              │
                                    │ BREAK!       │
                                    │ • Stunned 3s │
                                    │ • Vulnerable │
                                    │ • Can't act  │
                                    └──────────────┘
```

---

## ⚡ Stamina Management

```
┌─────────────────────────────────────────────────────────┐
│                  STAMINA: 100 MAX                        │
│  Regen: 25/second (after 1s delay)                      │
└─────────────────────────────────────────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        │                   │                   │
        ▼                   ▼                   ▼
┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│   ATTACK     │  │   DODGE      │  │   REGEN      │
│   -20        │  │   -25        │  │   +25/sec    │
│              │  │              │  │              │
│ • Any attack │  │ • Roll       │  │ • Auto after │
│ • Costs 20   │  │ • I-frames   │  │   1 second   │
│              │  │ • Costs 25   │  │              │
└──────────────┘  └──────────────┘  └──────────────┘
        │                   │
        └───────┬───────────┘
                │
                ▼
        ┌──────────────┐
        │ STAMINA = 0? │
        │              │
        │ • Can't act  │
        │ • Vulnerable │
        │ • Must wait  │
        └──────────────┘
```

---

## 🎮 Optimal Combat Pattern

```
1. APPROACH
   ↓
2. WAIT FOR TELEGRAPH (Red Glow)
   ↓
3. PERFECT PARRY (0.15s window)
   ↓
4. ENEMY POSTURE +80
   ↓
5. REPEAT 1-2 MORE TIMES
   ↓
6. ENEMY POSTURE BREAKS
   ↓
7. UNLEASH FULL COMBO (4s window)
   ↓
8. ENEMY RECOVERS
   ↓
9. REPEAT FROM STEP 1
```

---

## 🏆 Skill Progression

```
BEGINNER
└─ Learn to block
   └─ Practice dodging
      └─ Land normal parries
         └─ Manage stamina

INTERMEDIATE
└─ Land perfect parries
   └─ Break enemy posture
      └─ Punish posture breaks
         └─ Mix parry/dodge

ADVANCED
└─ Perfect parry consistently
   └─ Never get hit
      └─ Aggressive pressure
         └─ Flawless victories

MASTER
└─ Perfect parry every attack
   └─ Posture break in 3 hits
      └─ No damage taken
         └─ Style points!
```

---

## 💡 Key Takeaways

1. **Red Glow = Parry Time**
2. **Perfect Parry = Game Changer**
3. **Posture > Health** (breaks lead to huge damage)
4. **Stamina = Life** (manage it well)
5. **Aggression Wins** (pressure their posture)
6. **Practice Makes Perfect** (0.15s is tight!)

---

**Remember**: This is a rhythm game disguised as a hack-and-slash. Learn the beat, master the timing, dominate the fight! 🎵⚔️
