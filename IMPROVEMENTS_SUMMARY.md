# Combat System Improvements Summary

## What Was Added

### 🎮 Player Mechanics
✅ **Stamina System** - Manage resources for attacks and dodges
✅ **Posture/Poise System** - Get stunned if posture breaks (like Sekiro)
✅ **Perfect Parry Window** - 0.15s tight timing for massive rewards
✅ **Normal Parry Window** - 0.3s total window for good rewards
✅ **Block System** - Hold to reduce damage but take posture damage
✅ **Dodge Roll with I-Frames** - 0.4s invincibility frames
✅ **Knockback on Hit** - Dynamic knockback based on enemy position
✅ **Posture Recovery** - Recovers over time when not taking damage

### 👹 Enemy Improvements
✅ **Attack Telegraphing** - Red glow 0.8s before attack
✅ **Attack Range Detection** - Stops moving when in range
✅ **Attack Cooldown System** - 2 second cooldown between attacks
✅ **Posture System** - Can be posture-broken for 4s vulnerability
✅ **Posture Recovery** - Recovers when not pressured
✅ **Improved AI** - Chases, attacks, and responds to player actions
✅ **Visual Feedback** - Blue tint when posture-broken

### 💥 Combat Feedback
✅ **Hitstop/Hit Pause** - Freeze frame on impacts (0.05-0.15s)
✅ **Camera Shake** - Intensity based on action type
✅ **Damage Numbers Increased** - More impactful combat
✅ **Enemy Health Increased** - Longer, more engaging fights

### 📊 UI System
✅ **Health Bar** - Red bar showing current HP
✅ **Stamina Bar** - Green bar showing stamina
✅ **Posture Bar** - Color-coded danger indicator
✅ **Real-time Updates** - All bars update dynamically

## Key Changes to Files

### scripts/Player.gd
- Added stamina management
- Added posture system
- Implemented parry mechanics (perfect & normal)
- Added dodge roll with i-frames
- Added blocking system
- Enhanced damage calculation
- Added camera shake handling

### scripts/Golem.gd
- Added posture system
- Implemented attack telegraphing
- Added attack range detection
- Added attack cooldown
- Improved AI behavior
- Added posture break vulnerability

### scripts/Global.gd
- Added combat constants
- Added hitstop function
- Added camera shake system
- Centralized timing values

### scenes/stage_level.tscn
- Added combat UI elements
- Added health/stamina/posture bars

### scripts/stage_level.gd
- Created UI update logic
- Connected player stats to UI

## How to Play

1. **Attack** - Left mouse (costs 20 stamina)
2. **Parry** - Tap right mouse just before enemy hits
3. **Block** - Hold right mouse (reduces damage)
4. **Dodge** - Press Space (costs 25 stamina, 0.4s invincible)
5. **Watch Posture** - Don't let it fill or you'll be stunned!

## Combat Flow

1. Enemy glows red (telegraph)
2. You have 0.8s to react
3. Options:
   - **Perfect Parry** (0.15s window) = Huge rewards
   - **Normal Parry** (0.3s window) = Good rewards
   - **Dodge Roll** = Safe escape
   - **Block** = Reduced damage
4. Counter-attack during enemy cooldown
5. Break enemy posture for massive damage window

## Balance Changes

- Player attacks: 8→12, 16→20, 20→25 damage
- Enemy health: 100→150
- Enemy damage: 20→25
- Added stamina costs to all actions
- Added posture system to both sides

## The Result

A deep, skill-based combat system that rewards:
- **Timing** (perfect parries)
- **Resource management** (stamina)
- **Aggression** (posture pressure)
- **Positioning** (dodge i-frames)
- **Pattern recognition** (telegraphs)

Just like Sekiro, Hollow Knight, and Dark Souls!
