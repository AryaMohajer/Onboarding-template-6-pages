# Onboarding Template (6 Pages)

A beautiful, customizable 6-page onboarding flow for iOS apps built with SwiftUI. Perfect for introducing your app to first-time users.

## 🎨 Features

- **6 Beautiful Pages:**
  1. **Welcome Page** - App icon, title, and description
  2. **Feature Demo** - Video showcase with autoplay
  3. **Permission Request** - Camera permission with iOS native dialog
  4. **Feature Showcase** - Full-screen image display
  5. **Important Notice** - Animated information display
  6. **Rate Us** - Star animation with App Store rating prompt

- **Smooth Animations** - Professional animations throughout
- **Customizable** - Easy to customize colors, text, images, and videos
- **Native iOS Experience** - Uses native iOS components and patterns
- **Clean Code** - Well-structured, commented, and easy to modify

## 📋 Requirements

- iOS 17.0+
- Swift 5.0+
- Xcode 15.0+

## 🚀 Quick Start

### 1. Add Files to Your Project

Copy the following files to your Xcode project:
- `OnboardingView.swift` - Main onboarding view
- `OnboardingManager.swift` - Manages onboarding state

### 2. Show Onboarding in Your App

In your main `ContentView.swift` or `App.swift`:

```swift
@State private var showOnboarding = !OnboardingManager.shared.hasCompletedOnboarding

var body: some View {
    ZStack {
        // Your main app content
        YourMainView()
    }
    .sheet(isPresented: $showOnboarding) {
        OnboardingView(isPresented: $showOnboarding)
    }
}
```

### 3. Customize the Onboarding

#### Change Colors
Edit the `primaryColor` constant in `OnboardingView.swift`:
```swift
private let primaryColor = Color(red: 0x3F/255, green: 0x6F/255, blue: 0x5E/255)
```

#### Customize Page 1 (Welcome)
- Change app icon loading in `AppIconView`
- Update title and description text

#### Customize Page 2 (Video)
- Add your video file to the project (name it `onboarding_video.mp4` or update the filename in code)
- Update feature title and description

#### Customize Page 3 (Permission)
- Modify the icon (currently camera)
- Update permission text
- Change permission type if needed (currently camera)

#### Customize Page 4 (Feature Image)
- Add your image to Assets.xcassets
- Change image name from `"Onboarding_Historypage"` to your image name

#### Customize Page 5 (Notice)
- Update notice icon (currently `"Alaram_for_results"`)
- Modify title, description, and bullet points

#### Customize Page 6 (Rate Us)
- Update rating request text

### 4. Add Required Assets

#### Images (Optional)
- App Icon (automatically loaded from your app icon)
- Feature showcase image (add to Assets.xcassets)
- Notice icon (add to Assets.xcassets)

#### Video (Optional)
- Add `onboarding_video.mp4` or `onboarding_video.MP4` to your project
- Or update the filename in `SecondOnboardingPage.loadVideo()`

### 5. Add Required Permissions

Add to your `Info.plist` or project settings:
- `NSCameraUsageDescription` - For camera permission request (Page 3)

## 📱 Usage Example

```swift
import SwiftUI

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear {
                    // Onboarding is automatically shown for first-time users
                }
        }
    }
}
```

```swift
struct ContentView: View {
    @State private var showOnboarding = !OnboardingManager.shared.hasCompletedOnboarding
    
    var body: some View {
        // Your app content
        Text("Welcome to My App")
            .sheet(isPresented: $showOnboarding) {
                OnboardingView(isPresented: $showOnboarding)
            }
    }
}
```

## 🎨 Customization Guide

### Change Theme Colors

1. **Primary Color**: Edit `primaryColor` in `OnboardingView`
2. **Background Color**: Edit `backgroundColor` 
3. **Text Colors**: Edit `textColor` and `subtitleColor`

### Modify Page Content

Each page is a separate struct, making it easy to customize:
- `FirstOnboardingPage` - Welcome page
- `SecondOnboardingPage` - Video/feature demo
- `ThirdOnboardingPage` - Permission request
- `FourthOnboardingPage` - Feature showcase
- `FifthOnboardingPage` - Important notice
- `SixthOnboardingPage` - Rate us

### Add/Remove Pages

1. Change `totalPages` constant
2. Add/remove page structs
3. Add/remove tags in `TabView`
4. Update pagination dots (automatically adjusts)

## 🔧 Advanced Customization

### Custom Animation Timings

Modify delay values in animation functions:
```swift
withAnimation(.easeOut(duration: 0.4).delay(0.5)) {
    // Your animation
}
```

### Custom Permission Types

In `ThirdOnboardingPage`, you can request different permissions:
- `.video` - Camera (current)
- `.audio` - Microphone
- `.location` - Location (requires different import)

## 📝 Notes

- Onboarding is shown only once per app installation
- To test again, call `OnboardingManager.shared.resetOnboarding()` in development
- Video automatically loops if provided
- App Store rating prompt may not appear every time (iOS controls this)

## 🤝 Contributing

Feel free to fork and customize for your projects!

## 📄 License

Free to use in your projects. Attribution appreciated but not required.

## 🙏 Credits

Created as a reusable onboarding template for iOS apps.

---

**Made with ❤️ for iOS developers**

