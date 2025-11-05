# 🚀 Setup Guide for Particle Playground

## Method 1: Using Xcode (Recommended)

### Step 1: Create New Xcode Project

1. Open **Xcode**
2. Select **File → New → Project**
3. Choose **iOS** → **App**
4. Click **Next**

### Step 2: Configure Project

1. **Product Name**: `ParticlePlayground`
2. **Team**: Select your team or leave as "None"
3. **Organization Identifier**: `com.yourname` (or any identifier)
4. **Interface**: Select **SwiftUI**
5. **Language**: Select **Swift**
6. **Storage**: Leave as **None**
7. Click **Next** and choose a location to save

### Step 3: Add Source Files

1. In Xcode's Project Navigator, **delete** the default `ContentView.swift` file (Move to Trash)
2. Copy all `.swift` files from the `ParticlePlayground` folder:
   - `ParticlePlaygroundApp.swift`
   - `ContentView.swift`
   - `Particle.swift`
   - `ParticleSystem.swift`
   - `SettingsView.swift`
3. Drag and drop them into your Xcode project
4. When prompted, make sure **"Copy items if needed"** is checked
5. Click **Finish**

### Step 4: Build and Run

1. Select your target device or simulator from the device menu
2. Press **⌘ + R** (or click the Play button)
3. Wait for the build to complete
4. Enjoy the Particle Playground!

---

## Method 2: Swift Playground (Quick Test)

### For Quick Testing on iPad or Mac

1. Open **Swift Playgrounds** app
2. Create a new **App** playground
3. Copy the contents of each `.swift` file into separate pages
4. Run the playground
5. Interact with the live preview

---

## Method 3: Using Swift Package Manager

### If you want to use this as a package:

1. Open your existing iOS project in Xcode
2. Go to **File → Add Packages...**
3. Enter the repository URL
4. Select version and add to your project

---

## 📱 Minimum Requirements

- **iOS**: 15.0 or later
- **Xcode**: 14.0 or later
- **macOS**: 12.0 or later (for development)
- **Swift**: 5.9 or later

---

## 🎯 Targeting Devices

The app works on:
- ✅ iPhone (iOS 15+)
- ✅ iPad (iPadOS 15+)
- ✅ Mac with Apple Silicon (using Mac Catalyst)

### To enable Mac Catalyst:

1. Select your project in Xcode
2. Go to **Signing & Capabilities**
3. Check **Mac** under **Supported Destinations**

---

## 🐛 Troubleshooting

### Build Errors

**Problem**: "Cannot find type 'ParticleSystem' in scope"
- **Solution**: Make sure all `.swift` files are added to your target. Check the file inspector in Xcode.

**Problem**: Preview crashes or doesn't work
- **Solution**: Try cleaning the build folder (**Product → Clean Build Folder**) and rebuild

**Problem**: App runs but screen is black
- **Solution**: Make sure you're using a device/simulator with iOS 15.0 or later

### Performance Issues

**Problem**: Laggy animations on simulator
- **Solution**: Test on a real device for best performance. Simulators are slower.

**Problem**: Too many particles causing slowdown
- **Solution**: The system automatically limits to 2000 particles. This is tunable in `ParticleSystem.swift`

---

## 🎨 Customization Tips

### Change Default Color Scheme

In `ParticleSystem.swift`, modify the initial color scheme:

```swift
var colorScheme: [Color] = [.blue, .purple, .pink, .cyan]
```

### Change Default Mode

In `ParticleSystem.swift`, change the initial mode:

```swift
var mode: ParticleMode = .fountain  // Change to .explosion, .gravity, etc.
```

### Adjust Particle Count

In `ParticleSystem.swift`, find the particle limit and adjust:

```swift
if particles.count > 2000 {  // Change 2000 to your desired limit
    particles.removeFirst(particles.count - 2000)
}
```

### Change Background

In `ContentView.swift`, modify the gradient colors:

```swift
LinearGradient(
    gradient: Gradient(colors: [Color.black, Color.blue]),  // Customize these
    startPoint: .topLeading,
    endPoint: .bottomTrailing
)
```

---

## 💡 Next Steps

Once you have the app running:

1. Try all six particle modes
2. Experiment with different color themes
3. Test different gesture patterns
4. Modify the physics parameters
5. Add your own custom modes!

---

## 🆘 Need Help?

- Check the main [README.md](README.md) for detailed documentation
- Review the inline code comments in each `.swift` file
- Open an issue if you encounter problems

---

**Happy particle creating! 🎉**
