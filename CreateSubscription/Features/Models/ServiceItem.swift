//
//  ServiceItem.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import Foundation

struct ServiceItem: Identifiable, Equatable {
    let id = UUID()
    let title: String
    let imageName: String
    let subtitle: String?
    let price: String?
}
