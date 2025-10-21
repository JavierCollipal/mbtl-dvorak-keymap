# 🎮 MBTL Programmer Dvorak Competitive Layout

**Melty Blood Type Lumina** custom keyboard layout optimized for **left-hand dominant ambidextrous players**.

**Design Philosophy**:
- **Left Hand (Dominant)** = Speed & Defense (Movement, Parry, Dodge)
- **Right Hand** = All Offense (Attack buttons, Combos)

---

## 📋 **Layout Overview**

```
╔══════════════════════════════════════════════════════════════════╗
║                    KEYBOARD LAYOUT MAP                           ║
╚══════════════════════════════════════════════════════════════════╝

┌─────────────────────────────────────────────────────────────────┐
│  LEFT HAND (Movement + Defense)    RIGHT HAND (Offense)         │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   [E]     [U]     [I]             [D]  [H]  [T]  [N]  [S]      │
│  Jump   Jump   Jump              EX  Light Med Heavy Shield     │
│  Back    Up    Fwd                                              │
│                                                                  │
│   [A]     [O]                     [G] = Rapid Beat              │
│  Left   Right                                                   │
│                                                                  │
│   [;]  = Block/Shield             [-] = Throw                   │
│   [Q]  = Parry                    ['] = Taunt                   │
│   [J]  = Backdash                                               │
│   [K]  = Moon Drive                                             │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🎯 **Button Mapping Details**

### **LEFT HAND - Movement + Defense** ⚡🛡️

| Key | Function | Usage |
|-----|----------|-------|
| **A** | Move Left | Walk/Dash left |
| **O** | Move Right | Walk/Dash right |
| **E** | Jump Back-Left | Defensive jump |
| **U** | Jump Up | Neutral jump |
| **I** | Jump Forward-Right | Offensive jump |
| **;** | Block/Shield | Hold to block |
| **Q** | Parry | Precise timing counter |
| **J** | Backdash | Quick retreat |
| **K** | Moon Drive | Resource activation |

**Why these keys?**
- **A/O**: Home row position = instant directional control
- **E/U/I**: Upper row = easy diagonal jumps
- **; (semicolon)**: Pinky hold for blocking
- **Q/J/K**: Defense options without interfering with movement

---

### **RIGHT HAND - All Offense** 💥👊

| Key | Function | MBTL Button | Usage |
|-----|----------|-------------|-------|
| **H** | Light Attack | A Button | Fast normals, jabs |
| **T** | Medium Attack | B Button | Mid-range attacks |
| **N** | Heavy Attack | C Button | Heavy damage launchers |
| **S** | Shield Button | D Button | Shield attacks |
| **D** | EX Modifier | - | Hold + attack for EX moves |
| **G** | Rapid Beat | - | Autocombos |
| **-** | Throw | - | Command grab |
| **'** | Taunt | - | Style points |

**Why these keys?**
- **H/T/N/S**: Home row = precise combo execution
- **D**: EX modifier easily accessible
- Right hand NEVER moves for directional input
- Pure muscle memory for attack sequences

---

## 🚀 **Installation**

### **Step 1: Install the Layout**

```bash
cd ~/Documents/github/mbtl-dvorak-keymap
sudo ./install-mbtl-layout.sh
```

### **Step 2: Activate Layout**

```bash
# Activate MBTL layout
setxkbmap mbtl_dvorak

# Or use the toggle command
toggle-mbtl-dvorak
```

### **Step 3: Create Keyboard Shortcut (Optional)**

1. Open **Settings** → **Keyboard** → **Custom Shortcuts**
2. Add new shortcut:
   - **Name**: Toggle MBTL Dvorak
   - **Command**: `toggle-mbtl-dvorak`
   - **Shortcut**: `Super + M` (or your preference)

---

## 🎮 **Usage Guide**

### **Before Playing MBTL**

```bash
# Activate layout
toggle-mbtl-dvorak
# Notification: "MBTL Competitive Dvorak ACTIVE!"
```

### **After Playing / Normal Computer Use**

```bash
# Switch back to QWERTY
toggle-mbtl-dvorak
# Notification: "Switched to Standard QWERTY"
```

---

## 🏆 **Competitive Advantages**

✅ **Left Hand Dominant Speed**:
- Faster movement reactions (dominant hand)
- Precise defensive timing (parry, backdash)
- Block on pinky = doesn't interfere with movement

✅ **Right Hand Offense Focus**:
- Pure combo execution
- No mental overhead for directional inputs
- Muscle memory optimized for attack sequences

✅ **Zero Input Lag**:
- System-level XKB mapping
- Direct kernel input translation
- No software middleware

✅ **Ergonomic**:
- Home row positioning
- Reduced hand strain
- Natural finger placement

---

## 🔧 **Troubleshooting**

### Layout not activating?

```bash
# Check current layout
setxkbmap -query

# Force activate
setxkbmap mbtl_dvorak -print | xkbcomp -I$HOME/.xkb - $DISPLAY
```

### Want to modify the layout?

1. Edit the layout file:
```bash
sudo nano /usr/share/X11/xkb/symbols/mbtl_dvorak
```

2. Reload:
```bash
setxkbmap mbtl_dvorak
```

### Revert to default QWERTY

```bash
setxkbmap us
```

---

## 📊 **Training Recommendations**

### **Phase 1: Movement Mastery** (Days 1-3)
- Practice **A/O** movement in Training Mode
- Master **E/U/I** jump directions
- Test **;** block holding while moving

### **Phase 2: Defense Integration** (Days 4-7)
- Add **Q** parry timing drills
- Practice **J** backdash spacing
- Combo **K** Moon Drive activation with movement

### **Phase 3: Offense Execution** (Days 8-14)
- Learn basic **H→T→N** combo chains
- Practice **D** + attack for EX moves
- Master **G** Rapid Beat confirms

### **Phase 4: Full Integration** (Days 15+)
- Combine left-hand defense + right-hand offense
- Practice match scenarios
- Refine muscle memory

---

## 📝 **MBTL Game Configuration**

### **In-Game Settings** (Important!)

1. Launch **MELTY BLOOD TYPE LUMINA**
2. Go to **Options** → **Keyboard Settings**
3. Set ALL keys to **DEFAULT** (don't remap in-game!)
4. The XKB layout handles everything at OS level

**Why?**
- In-game remapping can conflict with XKB
- System-level = lower latency
- Consistent across all applications

---

## 🎭 **Character-Specific Notes**

### **Recommended for**:
✅ **Shiki Tohno** - Rushdown with defensive options
✅ **Arcueid** - Balanced offense/defense
✅ **Kouma** - Command grab + movement mixups
✅ **Miyako** - High-speed rushdown

### **May require adjustment for**:
⚠️ **Vlov** - Zoning may need different spacing
⚠️ **Noel** - Complex motion inputs (consider hybrid layout)

---

## 🔄 **Version History**

- **v1.0** (October 21, 2025) - Initial release
  - Left-hand movement + defense
  - Right-hand offense
  - Programmer Dvorak base

---

## 👥 **Credits**

**Designed by**: wakibaka
**Created with**: Claude Code (Neko-Arc 🐾, Mario Gallo Bestino 🎭, Noel 🗡️)
**For**: Competitive MBTL play on Ubuntu/Linux

---

## 📜 **License**

Free to use and modify. Share with the MBTL community!

**Remember**: Practice makes perfect. Your dominant left hand gives you an edge in movement and defense timing - use it! 🏆⚔️

🐾 *Nyaa~! Good luck in the competitive scene, desu~!*
