# CreateSubscription – iOS (SwiftUI)

**GitHub:** https://github.com/m-junaid-butt/create-subscription-test-ios

A SwiftUI single-screen application built from scratch. 
Demonstrates modern architecture, dynamic presentation, and UI/UX precision.

## Overview Users can: - Choose a service (e.g., Netflix, Hulu) - Select a category (e.g., Subscription, Utility) - Pick a start date and billing frequency - Toggle active/inactive - Save the subscription with validation

## Architecture - MVVM: CreateSubscriptionScreen (View) + CreateSubscriptionViewModel (ViewModel, @MainActor) - Clean separation of concerns, lightweight models, and an in-memory repository for saving data - SwiftUI-only: no storyboards, no UIKit - Uses iOS 17 APIs: NavigationStack, presentationDetents, onChange

## Folder Structure 
CreateSubscription/ 
├── CreateSubscriptionApp.swift 
├── Design/ 
│ ├── Components/ 
│ └── Theme/ 
├── Features/ 
│ ├── Data/ 
│ ├── Models/ 
│ ├── Sheets/ 
│ ├── ViewModels/ 
│ └── Views/ 
├── Support/ 
└── Assets/

## Key Features - Dynamic sheet heights based on content for service/frequency pickers - Pre-selection logic e.g. Category defaults to “Subscription” on first open, then retains user selection - Validation logic: Save button enabled only when all required fields are set - Theming and typography centralized in Theme

## Technical Details - Deployment Target: iOS 17.6 - Language: Swift 5+ - Framework: SwiftUI (iOS only) - Concurrency: async/await, @MainActor - Repository pattern (mocked) for saving data

## Running the App 
1. Clone the repo:
bash
   git clone https://github.com/m-junaid-butt/create-subscription-test-ios
   cd create-subscription-test-ios
   
   2. Open in Xcode 16+: open CreateSubscription.xcodeproj 
   
   3.Run target CreateSubscription on iPhone Simulator (e.g., iPhone 16 Pro)
