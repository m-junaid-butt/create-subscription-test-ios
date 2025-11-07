//
//  PreviewHelpers.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import Foundation
import SwiftUI

enum PreviewDevicePreset: String, CaseIterable {
    case iPhoneSE = "iPhone SE (3rd generation)"
    case iPhone15 = "iPhone 15"
    case iPhone15Pro = "iPhone 15 Pro Max"
}

extension View {
    func previewDevices() -> some View {
        ForEach(PreviewDevicePreset.allCases, id: \.rawValue) { preset in
            self.previewDisplayName(preset.rawValue)
                .previewDevice(PreviewDevice(rawValue: preset.rawValue))
        }
    }
}

extension View {
    @ViewBuilder
    func sheetDetentsMediumLarge() -> some View {
        if #available(iOS 16.0, *) {
            self
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        } else {
            self
        }
    }
}
