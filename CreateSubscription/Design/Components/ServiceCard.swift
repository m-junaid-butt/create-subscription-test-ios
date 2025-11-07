//
//  ServiceCard.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import Foundation
import SwiftUI

struct ServiceCard: View {
    let title: String
    let amount: String
    let imageName: String
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: Theme.Metrics.Icon.service, height: Theme.Metrics.Icon.service)

                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(Theme.TypeScale.body)
                        .foregroundStyle(Theme.textMuted)
                    Text(amount)
                        .font(Theme.TypeScale.foot)
                        .foregroundStyle(Theme.textMuted)
                }
                Spacer()
            }
            .padding(.vertical, 14)
            .padding(.horizontal, Theme.Metrics.Layout.sectionPad)
            .background(Theme.surface)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Metrics.Layout.sectionRadius, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}
