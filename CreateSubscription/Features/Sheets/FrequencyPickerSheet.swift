//
//  FrequencyPickerSheet.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import Foundation
import SwiftUI

struct FrequencyPickerSheet: View {
    @ObservedObject var viewModel: CreateSubscriptionViewModel

    var body: some View {
        NavigationStack {
            List(viewModel.frequencies) { item in
                FrequencyRow(
                    item: item,
                    isSelected: (viewModel.draftSelectedFrequency?.id
                                 ?? viewModel.frequencies.first { $0.title == viewModel.frequency }?.id)
                                == item.id
                )
                .contentShape(Rectangle())
                .onTapGesture { viewModel.pickFrequencyInSheet(item) }
                .listRowInsets(EdgeInsets(
                    top: 10,
                    leading: Theme.Metrics.Layout.genericPadding,
                    bottom: 10,
                    trailing: Theme.Metrics.Layout.genericPadding
                ))
                .listRowSeparator(.visible)
            }
            .listStyle(.plain)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("sheet_title_frequency")
                        .font(Theme.TypeScale.title)
                        .foregroundStyle(Theme.baseBlack)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { viewModel.applyFrequencyDraftAndDismiss() }
                        .font(Theme.TypeScale.done)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

private struct FrequencyRow: View {
    let item: FrequencyItem
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 12) {
            Text(item.title)
                .font(Theme.TypeScale.body)
                .foregroundStyle(Theme.text)
            Spacer()
            if isSelected {
                Image("imgCircleCheckFilled")
                    .resizable()
                    .scaledToFit()
                    .frame(width: Theme.Metrics.Icon.check, height: Theme.Metrics.Icon.check)
            }
        }
        .frame(height: Theme.Metrics.Row.listHeight)
        .background(Theme.surface)
    }
}
