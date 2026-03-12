# DeskPup 🐶

A virtual desktop pet that lives in your MacBook's notch area — like a Dynamic Island for your furry friend!

![macOS](https://img.shields.io/badge/macOS-14.0%2B-blue)
![Swift](https://img.shields.io/badge/Swift-5.9%2B-orange)

## Features

- **Pixel art pets** — Retro-style animated sprites (dog, cat, bunny, hamster, fox)
- **Dynamic Island UI** — Lives in the notch area, expands on click to show stats
- **Pet stats** — Hunger, energy, happiness, health — all decay over time
- **Interactions** — Feed, play, pet, and put to sleep
- **8 tricks** — Sit, shake, roll over, spin, speak, high five, beg, play dead
- **Activity monitor** — Comments on what app you're using, gives break reminders
- **Leveling system** — Earn XP from interactions, level up your pet
- **Idle chatter** — Your pet talks, reacts, and has mood-based behaviors
- **Auto-save** — Pet state persists between launches

## Requirements

- **macOS 14.0+** (Sonoma or later)
- **Swift 5.9+**
- A MacBook with a notch (works without one too, positions at top-center)

## Installation

### Option 1: Build from source

```bash
# Clone the repo
git clone https://github.com/rishika97/deskpup-notch.git
cd deskpup-notch

# Build the app
chmod +x build.sh
./build.sh

# Run it
open DeskPup.app
```

### Option 2: Swift Package Manager (run directly)

```bash
git clone https://github.com/rishika97/deskpup-notch.git
cd deskpup-notch
swift run
```

## Usage

- **Click the pill** to expand and see your pet's stats, feed it, play with it
- **Menu bar icon** (🐶) gives quick access to all actions
- **Tricks** — Use the 🎪 button or menu bar to make your pet do tricks
- **Rename** — Via menu bar > Rename
- The pet **walks around** in the collapsed pill and reacts to clicks
- Stats decay over time — don't forget to feed and play with your pet!

## Keyboard Shortcuts (Menu Bar)

| Shortcut | Action |
|----------|--------|
| `⌘F` | Feed |
| `⌘P` | Play |
| `⌘E` | Pet |
| `⌘S` | Sleep/Wake |
| `⌘R` | Rename |
| `⌘I` | Show Stats |
| `⌘Q` | Quit |

## Project Structure

```
Sources/DeskPup/
├── main.swift          # Entry point
├── AppDelegate.swift   # App lifecycle, menu bar, panel setup
├── NotchPanel.swift    # Floating transparent NSPanel
├── NotchGeometry.swift # Notch detection and positioning
├── PetState.swift      # Pet model: stats, moods, tricks, animation
├── PillView.swift      # Dynamic Island UI (collapsed + expanded)
├── PixelPetView.swift  # Pixel art sprite renderer (all species)
├── DogView.swift       # Legacy smooth vector dog renderer
└── ActivityMonitor.swift # App detection + suggestions
```

## Building a Release

```bash
./build.sh
```

This creates `DeskPup.app` in the project root. You can drag it to `/Applications` or run it directly.

## License

MIT
