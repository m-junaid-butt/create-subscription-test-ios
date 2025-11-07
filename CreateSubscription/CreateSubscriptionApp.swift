//
//  CreateSubscriptionApp.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import SwiftUI

@main
struct CreateSubscriptionApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                CreateSubscriptionScreen(viewModel: .init())
            }
            .tint(Theme.accent)
        }
    }
}
