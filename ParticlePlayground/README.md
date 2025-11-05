# 🎨 Particle Playground

A mesmerizing iOS particle physics playground built with SwiftUI! Create stunning visual effects with your fingertips.

![Platform](https://img.shields.io/badge/platform-iOS%2015.0%2B-blue)
![Swift](https://img.shields.io/badge/Swift-5.9-orange)
![SwiftUI](https://img.shields.io/badge/SwiftUI-3.0-green)

## ✨ Features

### 🎪 Six Particle Effect Modes

1. **⛲ Fountain** - Classic fountain spray effect with upward particles
2. **💥 Explosion** - Explosive burst radiating in all directions
3. **🌍 Gravity** - Particles fall naturally with gravitational pull
4. **🧲 Attract** - Particles are drawn toward your touch
5. **🌀 Spiral** - Mesmerizing spiral motion around your finger
6. **🎆 Fireworks** - Spectacular firework explosions

### 🎨 Seven Beautiful Color Themes

- **Ocean** - Deep blues and cyans
- **Fire** - Hot reds, oranges, and yellows
- **Forest** - Lush greens and mints
- **Sunset** - Romantic purples, pinks, and oranges
- **Neon** - Vibrant neon colors
- **Arctic** - Cool whites and icy blues
- **Galaxy** - Cosmic purples and blues

### 🎯 Interactive Features

- **Touch & Drag**: Create particles by touching and dragging across the screen
- **Real-time Physics**: Watch particles interact with realistic physics simulation
- **Smooth 60 FPS**: Buttery smooth animations
- **Performance Optimized**: Handles thousands of particles efficiently
- **Beautiful UI**: Clean, modern interface with glass-morphism effects

## 🚀 Getting Started

### Requirements

- iOS 15.0 or later
- Xcode 14.0 or later
- Swift 5.9 or later

### Installation

1. Clone this repository
2. Open `ParticlePlayground.xcodeproj` in Xcode
3. Select your target device or simulator
4. Press `Cmd + R` to build and run

### Quick Start with Xcode

If you don't have an Xcode project file yet, create one:

1. Open Xcode
2. Select "Create a new Xcode project"
3. Choose "iOS" → "App"
4. Name it "ParticlePlayground"
5. Select "SwiftUI" for Interface and "SwiftUI App" for Life Cycle
6. Copy all `.swift` files from the `ParticlePlayground` folder into your project

## 🎮 How to Use

1. **Launch the app** - You'll see the particle canvas
2. **Touch the screen** - Drag your finger to create particles
3. **Open settings** - Tap the slider icon (top right) to access controls
4. **Choose a mode** - Select from 6 different particle effects
5. **Pick a theme** - Choose from 7 beautiful color schemes
6. **Clear particles** - Tap the "Clear All Particles" button to start fresh
7. **Have fun!** - Experiment with different combinations

## 🏗️ Architecture

### Core Components

- **`ParticlePlaygroundApp.swift`** - App entry point
- **`ContentView.swift`** - Main interactive canvas with gesture handling
- **`Particle.swift`** - Individual particle model with physics properties
- **`ParticleSystem.swift`** - Manages particle lifecycle and physics simulation
- **`SettingsView.swift`** - Settings panel for modes and themes

### Physics Engine

The particle system implements:
- Velocity-based movement
- Acceleration and force application
- Drag/friction simulation
- Mode-specific physics behaviors
- Life cycle management with alpha fading

## 🎨 Customization

### Adding New Particle Modes

Edit `ParticleSystem.swift` and add a new case to the `ParticleMode` enum:

```swift
enum ParticleMode {
    case fountain
    case explosion
    // ... existing modes
    case yourNewMode
}
```

Then implement the physics in the `createParticle` and `update` methods.

### Adding New Color Themes

Edit `SettingsView.swift` and add to the `colorSchemes` array:

```swift
("Theme Name", [.color1, .color2, .color3, .color4])
```

## 🔧 Technical Details

- **Framework**: SwiftUI with Canvas for rendering
- **Animation**: 60 FPS update loop using Timer
- **Gestures**: DragGesture for touch interaction
- **State Management**: @StateObject and @ObservedObject for reactive updates
- **Performance**: Particle count limited to 2000 for optimal performance

## 🎯 Future Enhancements

- [ ] Add sound effects
- [ ] Save/load custom configurations
- [ ] Export particle animations as videos
- [ ] Add more particle shapes (stars, squares, etc.)
- [ ] Implement particle collision detection
- [ ] Add haptic feedback
- [ ] Create preset animation sequences

## 📱 Screenshots

_Tap and drag to create stunning particle effects!_

## 🤝 Contributing

Contributions are welcome! Feel free to submit pull requests or open issues for bugs and feature requests.

## 📄 License

This project is open source and available under the MIT License.

## 🙏 Acknowledgments

Built with SwiftUI - Apple's modern declarative UI framework
Physics simulation inspired by classical particle systems
Color schemes designed for visual appeal and accessibility

---

**Made with ❤️ and SwiftUI**

Enjoy creating beautiful particle effects!
