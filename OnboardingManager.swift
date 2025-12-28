//
//  OnboardingManager.swift
//  Onboarding Template
//
//  Manages onboarding state for first-time users
//

import Foundation

class OnboardingManager {
    static let shared = OnboardingManager()
    
    private let hasCompletedOnboardingKey = "hasCompletedOnboarding"
    private let defaults = UserDefaults.standard
    
    private init() {}
    
    /// Check if user has completed onboarding
    var hasCompletedOnboarding: Bool {
        return defaults.bool(forKey: hasCompletedOnboardingKey)
    }
    
    /// Mark onboarding as completed
    func completeOnboarding() {
        defaults.set(true, forKey: hasCompletedOnboardingKey)
    }
    
    /// Reset onboarding (for testing purposes)
    func resetOnboarding() {
        defaults.removeObject(forKey: hasCompletedOnboardingKey)
    }
}

