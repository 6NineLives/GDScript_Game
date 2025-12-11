# Combat System Documentation

## Overview
This combat system is inspired by Sekiro, Hollow Knight, and Souls-like games, featuring deep mechanics that reward skill and timing.

---

## Core Mechanics

### 1. **Stamina System**
- **Max Stamina**: 100
- **Regeneration**: 25 per second (after 1 second delay)
- **Attack Cost**: 20 stamina
- **Dodge Cost**: 25 stamina

**Strategy**: Manage stamina carefully. Spamming attacks leaves you vulnerable without dodge options.

---

### 2. **Posture System (Sekiro-Inspired)**
Both player and enemies have a posture meter that fills when:
- Taking damage
- Blocking attacks
- Getting hit while attacking

**Posture Break Effects**:
- **Player**: Stunned for 3 seconds, vulnerable to attacks
- **Enemy**: Stunned for 4 seconds, takes 2x damage

**Posture Recovery**:
- Starts recovering after 2 seconds of not taking posture damage
- Player recovers 30/second
- Enemies recover 20/second

---

### 3. **Parry System (Sekiro-Style)**

#### Perfect Parry
- **Window**: 0.15 seconds (very tight!)
- **Input**: Tap Right Mouse at the exact moment of enemy attack
- **Rewards**:
  - Deals 80 posture damage to enemy (near instant break)
  - Restores 30 stamina
  - Restores 10 health
  - Reduces your posture by 30
  - Massive hitstop and camera shake

#### Normal Parry
- **Window**: 0.3 seconds total (0.15s after perfect window)
- **Rewards**:
  - Deals 40 posture damage to enemy
  - Restores 15 stamina
  - Reduces your posture by 15
  - Medium hitstop and camera shake

#### Block
- **Input**: Hold Right Mouse
- **Effect**:
  - Takes 30% damage
  - Takes 50% posture damage
  - Slight knockback
  - Slows movement

**Pro Tip**: Don't hold block! Tap for parries to maximize rewards.

---

### 4. **Dodge Roll with I-Frames**
- **Input**: Space (Jump button) while grounded
- **Duration**: 0.4 seconds of invincibility
- **Speed**: 450 (faster than running)
- **Direction**: Based on movement input, or forward if standing still

**Uses**:
- Dodge through enemy attacks
- Reposition quickly
- Escape combos

---

### 5. **Enhanced Combat Feedback**

#### Hitstop (Hit Pause)
- **Perfect Parry**: 0.15s freeze
- **Normal Parry**: 0.08s freeze
- **Regular Hit**: 0.08s freeze
- Creates satisfying impact feel

#### Camera Shake
- **Perfect Parry**: Intense shake (8.0 intensity)
- **Posture Break**: Heavy shake (6-8 intensity)
- **Normal Hit**: Medium shake (3-5 intensity)
- **Block**: Light shake (2 intensity)

---

### 6. **Enemy AI Improvements**

#### Attack Telegraphing
- **Telegraph Time**: 0.8 seconds
- **Visual**: Enemy glows red before attacking
- **Purpose**: Gives player time to react with parry or dodge

#### Attack Pattern
1. Chase player until within range (40 units)
2. Stop and telegraph attack (red glow)
3. Execute attack after 0.8s
4. Cooldown for 2 seconds
5. Repeat

#### Posture Break Behavior
- Enemy becomes vulnerable
- Cannot attack
- Takes increased damage
- Stunned for 4 seconds

---

## Combat Stats

### Player
- **Health**: 100
- **Stamina**: 100
- **Posture**: 100 max
- **Speed**: 300
- **Dodge Speed**: 450

### Attacks
- **Regular Attack**: 12 damage, 20 stamina
- **Sky Attack**: 20 damage, 20 stamina
- **Fall Attack**: 25 damage, 20 stamina

### Golem Enemy
- **Health**: 150 (increased from 100)
- **Posture**: 100 max
- **Damage**: 25 (increased from 20)
- **Speed**: 30
- **Attack Range**: 40 units
- **Attack Cooldown**: 2 seconds

---

## Combat Strategies

### Offensive Approach (Sekiro Style)
1. Stay aggressive and pressure enemy posture
2. Learn attack patterns and parry timings
3. Perfect parry to break posture quickly
4. Punish posture-broken enemies with full combos

### Defensive Approach (Souls Style)
1. Maintain distance and observe patterns
2. Dodge through attacks with i-frames
3. Punish after enemy attacks
4. Manage stamina carefully

### Balanced Approach (Hollow Knight Style)
1. Mix dodges and parries based on situation
2. Use stamina for both offense and defense
3. Watch posture meter and back off when high
4. Counter-attack after successful parries

---

## Advanced Techniques

### Posture Pressure
- Keep attacking to prevent enemy posture recovery
- Force enemy into defensive state
- Break posture for massive damage window

### Stamina Management
- Don't spam attacks
- Save stamina for emergency dodges
- Perfect parries restore stamina (use them!)

### Perfect Parry Practice
- Watch for red telegraph glow
- Parry right as enemy starts attack animation
- 0.15s window requires practice but very rewarding

### I-Frame Dodging
- Dodge INTO attacks, not away
- 0.4s invincibility is generous
- Use to reposition behind enemies

---

## UI Elements

### Health Bar (Red)
- Shows current HP
- Depletes when taking damage

### Stamina Bar (Green)
- Shows current stamina
- Depletes with attacks/dodges
- Regenerates automatically

### Posture Bar (Blue/Orange/Red)
- **Blue**: Safe (0-40)
- **Orange**: Caution (40-70)
- **Red**: Danger (70-100)
- Breaks at 100 = stunned

---

## Tips for Success

1. **Master the parry timing** - It's the key to this combat system
2. **Don't panic dodge** - Stamina is precious
3. **Watch enemy telegraphs** - Red glow = parry opportunity
4. **Manage posture** - Back off when meter is high
5. **Perfect parries are OP** - Practice them!
6. **Posture break = free damage** - Go all out
7. **Stamina before health** - Can't fight without stamina

---

## Controls Summary

- **A/D**: Move left/right
- **Space**: Jump / Dodge Roll
- **Left Mouse**: Regular/Fall Attack
- **Right Mouse (Tap)**: Parry
- **Right Mouse (Hold)**: Block

---

## Future Enhancements (Optional)

- Multiple enemy types with different patterns
- Combo system with attack chains
- Special moves that cost extra stamina
- Deflect mechanic (auto-parry on perfect timing)
- Execution moves on posture-broken enemies
- Boss fights with multiple phases
- Weapon upgrades and movesets
