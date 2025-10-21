# Quick Start Guide

## 🚀 Your Xcode Project is Ready!

The complete iOS skeleton detection app has been created and the Xcode project should now be open.

## ✅ What's Been Set Up

- ✓ Complete Xcode project structure
- ✓ All Swift source files configured
- ✓ Camera permissions in Info.plist
- ✓ Asset catalogs ready
- ✓ Build scheme configured
- ✓ iOS 14.0+ deployment target

## 📱 Next Steps

### 1. **Connect Your iOS Device**
   - Connect your iPhone or iPad via USB
   - Unlock your device and trust the computer if prompted

### 2. **Select Your Device in Xcode**
   - Look at the top toolbar in Xcode
   - Click on the device selector (next to the Run button)
   - Choose your connected device from the list

### 3. **Configure Code Signing**
   - In the left sidebar, click on the **SkeletonDetection** project (blue icon)
   - In the main area, select the **SkeletonDetection** target
   - Click on **Signing & Capabilities** tab
   - Under "Team", select your Apple ID
   - If you don't see your Apple ID:
     - Click "Add Account..."
     - Sign in with your Apple ID
     - Come back and select it as the Team

### 4. **Build and Run**
   - Click the **Run** button (▶️) in the top left, or
   - Press `Cmd + R`

### 5. **Grant Camera Permission**
   - When the app launches on your device, it will request camera access
   - Tap **"Allow"**

### 6. **Test the App**
   - Stand back from the camera so your full body is visible
   - The skeleton overlay should appear automatically
   - Move around to see it track your movements in real-time!

## 🎯 First Time Issues?

### "Failed to register bundle identifier"
**Solution:** 
- Change the bundle identifier to something unique
- In Xcode: Target → General → Bundle Identifier
- Change `com.skeleton.detection` to `com.yourname.skeleton`

### "Untrusted Developer"
**Solution:**
- On your iOS device: Settings → General → VPN & Device Management
- Trust your developer account

### "No code signing identities found"
**Solution:**
- Add your Apple ID to Xcode
- Xcode → Settings (⌘,) → Accounts → Click "+"
- Sign in with your Apple ID (free accounts work!)

## 📂 Project Files Overview

```
SkeletonDetection/
├── SkeletonDetectionApp.swift      ← App entry point
├── ContentView.swift                ← Main UI
├── CameraManager.swift              ← Camera handling
├── CameraView.swift                 ← Video display
├── PoseDetectionService.swift      ← AI pose detection
├── SkeletonOverlayView.swift       ← Drawing skeleton
└── Info.plist                       ← Permissions
```

## 🛠️ Useful Xcode Shortcuts

- `Cmd + R` - Build and Run
- `Cmd + .` - Stop Running
- `Cmd + Shift + K` - Clean Build Folder
- `Cmd + B` - Build Only
- `Cmd + 0` - Toggle Navigator
- `Cmd + Shift + Y` - Toggle Console

## 🎨 Quick Customizations

### Change Skeleton Color
Open `SkeletonOverlayView.swift` and change:
```swift
.stroke(Color.cyan, lineWidth: 3)  // Try .red, .purple, .pink
```

### Use Back Camera Instead
Open `CameraManager.swift` and change:
```swift
position: .back  // Change from .front
```

### Make Joints Bigger
Open `SkeletonOverlayView.swift` and change:
```swift
.frame(width: 12, height: 12)  // Increase from 8
```

## 💡 Pro Tips

1. **Better Detection**: Good lighting and plain backgrounds work best
2. **Full Body**: Stand 6-10 feet from the camera
3. **Performance**: Newer devices (iPhone 8+) work better
4. **Landscape Mode**: Rotate your device for wider view

## 🐛 Debugging

If something's not working:
1. Check the **Console** (Cmd + Shift + Y) for error messages
2. Verify camera permissions in device Settings
3. Clean build folder (Cmd + Shift + K) and rebuild
4. Restart Xcode if needed

## 📖 Learn More

- See `README.md` for complete documentation
- Check Apple's Vision Framework documentation
- Explore the source code - it's well commented!

## 🎉 You're All Set!

The project is ready to build and run. Just connect your device, click Run, and watch the skeleton detection magic happen!

Need help? Check the console output or README.md for troubleshooting tips.

Happy coding! 🦴✨

