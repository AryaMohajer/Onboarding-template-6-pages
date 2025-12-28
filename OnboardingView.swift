//
//  OnboardingView.swift
//  Onboarding Template (6 Pages)
//
//  A beautiful, customizable 6-page onboarding flow for iOS apps
//  Features: App Icon, Video, Permissions, Features, Notice, Rating
//

import SwiftUI
import UIKit
import AVKit
import AVFoundation
import StoreKit

struct OnboardingView: View {
    @Binding var isPresented: Bool
    @State private var currentPage = 0
    
    // Theme colors - customize these for your app
    private let backgroundColor = Color.white
    private let textColor = Color.black
    private let subtitleColor = Color.gray
    private let primaryColor = Color(red: 0x3F/255, green: 0x6F/255, blue: 0x5E/255) // Default green
    
    // Total number of onboarding pages
    private let totalPages = 6
    
    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Page content
                TabView(selection: $currentPage) {
                    FirstOnboardingPage()
                        .tag(0)
                    
                    SecondOnboardingPage()
                        .tag(1)
                    
                    ThirdOnboardingPage(isVisible: currentPage == 2)
                        .tag(2)
                    
                    FourthOnboardingPage()
                        .tag(3)
                    
                    FifthOnboardingPage()
                        .tag(4)
                    
                    SixthOnboardingPage()
                        .tag(5)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .indexViewStyle(.page(backgroundDisplayMode: .never))
                
                // Pagination dots
                HStack(spacing: 8) {
                    ForEach(0..<totalPages, id: \.self) { index in
                        Circle()
                            .fill(index == currentPage ? Color.black : Color.gray.opacity(0.3))
                            .frame(width: 8, height: 8)
                            .animation(.easeInOut, value: currentPage)
                    }
                }
                .padding(.top, 20)
                .padding(.bottom, 20)
                
                // Navigation buttons
                HStack(spacing: 20) {
                    if currentPage > 0 {
                        Button {
                            withAnimation {
                                currentPage -= 1
                            }
                        } label: {
                            Text("Back")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 30)
                                        .fill(Color.white)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 30)
                                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                                        )
                                )
                        }
                    }
                    
                    Button {
                        if currentPage < totalPages - 1 {
                            withAnimation {
                                currentPage += 1
                            }
                        } else {
                            completeOnboarding()
                        }
                    } label: {
                        Text(buttonTextForPage(currentPage))
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(primaryColor)
                            )
                    }
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 50)
            }
        }
    }
    
    private func completeOnboarding() {
        OnboardingManager.shared.completeOnboarding()
        withAnimation {
            isPresented = false
        }
    }
    
    private func buttonTextForPage(_ page: Int) -> String {
        switch page {
        case 4: // Important Notice page
            return "I Understand"
        case 5, totalPages - 1: // Rate Us page or last page
            return "Get Started"
        default:
            return "Next"
        }
    }
}

// MARK: - First Onboarding Page (App Icon & Welcome)
struct FirstOnboardingPage: View {
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            // App Icon - customize this section
            AppIconView()
                .frame(width: 120, height: 120)
                .padding(.top, 60)
            
            // Title - customize
            Text("Your App Name")
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.black)
                .padding(.top, 20)
            
            // Description - customize
            Text("Welcome to your amazing app! Get started with this simple onboarding flow.")
                .font(.system(size: 16, weight: .regular))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.horizontal, 40)
            
            Spacer()
        }
        .padding(.bottom, 100)
    }
}

// MARK: - App Icon View
struct AppIconView: View {
    @State private var appIcon: UIImage?
    private let primaryColor = Color(red: 0x3F/255, green: 0x6F/255, blue: 0x5E/255)
    
    var body: some View {
        Group {
            if let icon = appIcon {
                Image(uiImage: icon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .cornerRadius(26)
                    .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
            } else {
                // Fallback placeholder
                ZStack {
                    RoundedRectangle(cornerRadius: 26)
                        .fill(primaryColor)
                        .frame(width: 120, height: 120)
                    
                    Image(systemName: "app.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.white)
                }
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
            }
        }
        .onAppear {
            loadAppIcon()
        }
    }
    
    private func loadAppIcon() {
        if let icon = UIImage(named: "AppIcon") {
            appIcon = icon
            return
        }
        
        if let iconsDictionary = Bundle.main.infoDictionary?["CFBundleIcons"] as? [String: Any],
           let primaryIcons = iconsDictionary["CFBundlePrimaryIcon"] as? [String: Any],
           let iconFiles = primaryIcons["CFBundleIconFiles"] as? [String],
           let lastIcon = iconFiles.last,
           let icon = UIImage(named: lastIcon) {
            appIcon = icon
        }
    }
}

// MARK: - Second Onboarding Page (Video/Feature Demo)
struct SecondOnboardingPage: View {
    @State private var player: AVPlayer?
    
    var body: some View {
        VStack(spacing: 0) {
            // Video - customize video filename
            if let player = player {
                CustomVideoPlayer(player: player)
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .frame(height: 420)
                    .background(Color.white)
                    .clipped()
                    .onAppear {
                        player.play()
                        player.isMuted = false
                        NotificationCenter.default.addObserver(
                            forName: .AVPlayerItemDidPlayToEndTime,
                            object: player.currentItem,
                            queue: .main
                        ) { _ in
                            player.seek(to: .zero)
                            player.play()
                        }
                    }
                    .onDisappear {
                        player.pause()
                    }
            } else {
                ZStack {
                    Color.white
                    ProgressView()
                }
                .frame(height: 420)
                .onAppear {
                    loadVideo()
                }
            }
            
            VStack(spacing: 16) {
                Text("Feature Name")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.black)
                    .padding(.top, 20)
                
                Text("Describe your main feature here. This is where you explain what makes your app special.")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 40)
            }
            .frame(maxWidth: .infinity)
            .background(Color.white)
            
            Spacer()
                .frame(height: 20)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
    }
    
    private func loadVideo() {
        // Customize: Change "onboarding_video" to your video filename
        guard let videoURL = Bundle.main.url(forResource: "onboarding_video", withExtension: "MP4") ??
                             Bundle.main.url(forResource: "onboarding_video", withExtension: "mp4") else {
            print("⚠️ Video file not found in bundle")
            return
        }
        
        let avPlayer = AVPlayer(url: videoURL)
        avPlayer.isMuted = false
        self.player = avPlayer
    }
}

// MARK: - Custom Video Player
struct CustomVideoPlayer: UIViewControllerRepresentable {
    let player: AVPlayer
    
    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let controller = AVPlayerViewController()
        controller.player = player
        controller.showsPlaybackControls = false
        controller.videoGravity = .resizeAspectFill
        controller.view.backgroundColor = .white
        return controller
    }
    
    func updateUIViewController(_ uiViewController: AVPlayerViewController, context: Context) {
        uiViewController.view.backgroundColor = .white
    }
}

// MARK: - Third Onboarding Page (Permission Request)
struct ThirdOnboardingPage: View {
    let isVisible: Bool
    @State private var permissionStatus: AVAuthorizationStatus = .notDetermined
    @State private var hasRequestedPermission = false
    private let primaryColor = Color(red: 0x3F/255, green: 0x6F/255, blue: 0x5E/255)
    private let lightColor = Color(red: 0xE8/255, green: 0xF2/255, blue: 0xED/255)
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            ZStack {
                Circle()
                    .fill(lightColor)
                    .frame(width: 200, height: 200)
                
                Image(systemName: "camera.fill")
                    .font(.system(size: 80, weight: .medium))
                    .foregroundColor(primaryColor)
            }
            .padding(.top, 60)
            
            Text("We need camera access to provide this feature. Your privacy is important to us.")
                .font(.system(size: 16, weight: .regular))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.horizontal, 40)
            
            if permissionStatus == .notDetermined {
                Button {
                    requestCameraPermission()
                } label: {
                    Text("Enable Camera Access")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 25)
                                .fill(primaryColor)
                        )
                }
                .padding(.top, 20)
            } else if permissionStatus == .authorized {
                HStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(primaryColor)
                    Text("Camera access granted")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(primaryColor)
                }
                .padding(.top, 20)
            }
            
            Spacer()
        }
        .padding(.bottom, 120)
        .onAppear {
            checkCameraPermission()
        }
        .onChange(of: isVisible) { visible in
            if visible && !hasRequestedPermission && permissionStatus == .notDetermined {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    if !hasRequestedPermission {
                        requestCameraPermission()
                        hasRequestedPermission = true
                    }
                }
            }
        }
    }
    
    private func checkCameraPermission() {
        permissionStatus = AVCaptureDevice.authorizationStatus(for: .video)
    }
    
    private func requestCameraPermission() {
        AVCaptureDevice.requestAccess(for: .video) { granted in
            DispatchQueue.main.async {
                checkCameraPermission()
            }
        }
    }
}

// MARK: - Fourth Onboarding Page (Feature Showcase - Image)
struct FourthOnboardingPage: View {
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .center) {
                Color.white
                    .ignoresSafeArea()
                
                // Customize: Change "Onboarding_Historypage" to your image asset name
                Image("Onboarding_Historypage")
                    .resizable()
                    .scaledToFill()
                    .frame(
                        width: geometry.size.width,
                        height: geometry.size.height - 0
                    )
                    .clipped()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .padding(.bottom, 20)
    }
}

// MARK: - Fifth Onboarding Page (Important Notice)
struct FifthOnboardingPage: View {
    @State private var showIcon = false
    @State private var showTitle = false
    @State private var showDescription = false
    @State private var showPoints = false
    
    private let primaryColor = Color(red: 0x3F/255, green: 0x6F/255, blue: 0x5E/255)
    
    var body: some View {
        VStack(spacing: 0) {
            if showIcon {
                Group {
                    if let image = UIImage(named: "Alaram_for_results") {
                        Image(uiImage: image)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 100, height: 100)
                    } else {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.system(size: 50))
                            .foregroundColor(.orange)
                    }
                }
                .transition(.scale.combined(with: .opacity))
                .padding(.top, 30)
            }
            
            VStack(spacing: 16) {
                if showTitle {
                    Text("Important Notice")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.black)
                        .padding(.top, 20)
                        .transition(.opacity)
                }
                
                if showDescription {
                    Text("Customize this message to provide important information to your users about your app's purpose and limitations.")
                        .font(.system(size: 15, weight: .regular))
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .lineSpacing(3)
                        .padding(.horizontal, 40)
                        .transition(.opacity)
                }
                
                if showPoints {
                    VStack(spacing: 12) {
                        NoticePointView(icon: "checkmark.circle.fill", text: "Customize point 1")
                        NoticePointView(icon: "checkmark.circle.fill", text: "Customize point 2")
                        NoticePointView(icon: "checkmark.circle.fill", text: "Customize point 3")
                    }
                    .padding(.horizontal, 40)
                    .padding(.top, 8)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            
            Spacer()
        }
        .onAppear {
            animateElements()
        }
    }
    
    private func animateElements() {
        showIcon = false
        showTitle = false
        showDescription = false
        showPoints = false
        
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7).delay(0.1)) {
            showIcon = true
        }
        
        withAnimation(.easeOut(duration: 0.4).delay(0.3)) {
            showTitle = true
        }
        
        withAnimation(.easeOut(duration: 0.4).delay(0.5)) {
            showDescription = true
        }
        
        withAnimation(.easeOut(duration: 0.4).delay(0.7)) {
            showPoints = true
        }
    }
}

// MARK: - Notice Point View
struct NoticePointView: View {
    let icon: String
    let text: String
    private let primaryColor = Color(red: 0x3F/255, green: 0x6F/255, blue: 0x5E/255)
    
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(.orange)
                .frame(width: 20)
            
            Text(text)
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(.gray)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            
            Spacer()
        }
    }
}

// MARK: - Sixth Onboarding Page (Rate Us)
struct SixthOnboardingPage: View {
    @State private var starVisibility: [Bool] = [false, false, false, false, false]
    @State private var showSparkles = false
    @State private var showTitle = false
    @State private var showDescription = false
    @State private var hasRequestedRating = false
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            ZStack {
                if showSparkles {
                    ForEach(0..<8, id: \.self) { index in
                        Image(systemName: "sparkle")
                            .font(.system(size: 12, weight: .light))
                            .foregroundColor(.yellow.opacity(0.6))
                            .offset(sparkleOffset(for: index))
                    }
                }
                
                HStack(spacing: 8) {
                    ForEach(0..<5) { index in
                        Image(systemName: "star.fill")
                            .font(.system(size: 40, weight: .regular))
                            .foregroundColor(.yellow)
                            .scaleEffect(starVisibility[index] ? 1.0 : 0.0)
                            .opacity(starVisibility[index] ? 1.0 : 0.0)
                    }
                }
            }
            .frame(height: 100)
            .padding(.top, 60)
            
            if showTitle {
                Text("Rate Us")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(.black)
                    .transition(.opacity)
            }
            
            if showDescription {
                Text("If you enjoy using our app, please consider rating us on the App Store!")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, 40)
                    .transition(.opacity)
            }
            
            Spacer()
        }
        .padding(.bottom, 120)
        .onAppear {
            animateElements()
        }
    }
    
    private func sparkleOffset(for index: Int) -> CGSize {
        let angles: [Double] = [0, 45, 90, 135, 180, 225, 270, 315]
        let radius: CGFloat = 60
        let angle = angles[index % angles.count]
        let radians = angle * .pi / 180
        
        return CGSize(
            width: cos(radians) * radius,
            height: sin(radians) * radius
        )
    }
    
    private func animateElements() {
        starVisibility = [false, false, false, false, false]
        showSparkles = false
        showTitle = false
        showDescription = false
        hasRequestedRating = false
        
        for i in 0..<5 {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.15) {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                    starVisibility[i] = true
                    
                    if i == 4 {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                            withAnimation(.easeOut(duration: 0.5)) {
                                showSparkles = true
                            }
                        }
                    }
                }
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            withAnimation(.easeOut(duration: 0.4)) {
                showTitle = true
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.3) {
            withAnimation(.easeOut(duration: 0.4)) {
                showDescription = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                if !hasRequestedRating {
                    requestAppRating()
                    hasRequestedRating = true
                }
            }
        }
    }
    
    private func requestAppRating() {
        DispatchQueue.main.async {
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                SKStoreReviewController.requestReview(in: windowScene)
            }
        }
    }
}

