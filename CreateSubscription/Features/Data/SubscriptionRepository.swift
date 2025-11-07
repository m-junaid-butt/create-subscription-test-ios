//
//  SubscriptionRepository.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import Foundation

protocol SubscriptionRepository {
    func save(_ subscription: Subscription) async throws
}

// Simple in-memory repo
final class InMemorySubscriptionRepository: SubscriptionRepository {
    private var items: [Subscription] = []

    func save(_ subscription: Subscription) async throws {
        items.append(subscription)
        print("Saved:", items)
    }
}

