//
//  ServicePickerSheet.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import Foundation
import SwiftUI

struct ServicePickerSheet: View {
    @ObservedObject var viewModel: CreateSubscriptionViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                SearchField(text: $viewModel.searchQuery)
                    .padding(.horizontal, Theme.Metrics.Layout.sectionPad)

                serviceList
            }
            .toolbar {
                // Center title
                ToolbarItem(placement: .principal) {
                    Text("Services")
                        .font(Theme.TypeScale.title)
                        .foregroundStyle(Theme.baseBlack)
                }
                // Trailing Done (commit + close)
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { viewModel.applyDraftAndDismiss() }
                        .font(Theme.TypeScale.done)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .listRowBackground(Theme.surface)
        }
    }

    // MARK: - List
    @ViewBuilder
    private var serviceList: some View {
        
        List(viewModel.filteredServices) { item in
            ServiceRow(
                item: item,
                isSelected: (viewModel.draftSelectedService?.id ?? viewModel.selectedService?.id) == item.id
            )
            .contentShape(Rectangle())
            .onTapGesture { viewModel.pickInSheet(item) }
            .listRowInsets(EdgeInsets(
                top: 10,
                leading: Theme.Metrics.Layout.genericPadding,
                bottom: 10,
                trailing: Theme.Metrics.Layout.genericPadding
            ))
            .listRowSeparator(.visible, edges: .bottom)
            .alignmentGuide(.listRowSeparatorLeading) { d in d[.leading] }
            .alignmentGuide(.listRowSeparatorTrailing) { d in
                d[.trailing]}
            
        }
        .listStyle(.plain)
        
    }
}

// MARK: - Row
private struct ServiceRow: View {
    let item: ServiceItem
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(item.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: Theme.Metrics.Icon.sheet, height: Theme.Metrics.Icon.sheet)

            VStack(alignment: .leading, spacing: 2) {
                Text(item.title)
                    .font(Theme.TypeScale.body)
                    .foregroundStyle(Theme.text)
                if let sub = item.subtitle {
                    Text(sub)
                        .font(Theme.TypeScale.foot)
                        .foregroundStyle(Theme.textMuted)
                }
            }

            Spacer()

            if isSelected {
                Image("imgCircleCheckFilled")
                    .resizable()
                    .scaledToFit()
                    .frame(width: Theme.Metrics.Icon.check, height: Theme.Metrics.Icon.check)
            }
        }
        .frame(height: Theme.Metrics.Row.listHeight)
    }
}
