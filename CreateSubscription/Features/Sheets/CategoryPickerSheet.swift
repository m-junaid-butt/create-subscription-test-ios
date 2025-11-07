//
//  CategoryPickerSheet.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import Foundation
import SwiftUI

struct CategoryPickerSheet: View {
    @ObservedObject var viewModel: CreateSubscriptionViewModel

    var body: some View {
        NavigationStack {
            List(viewModel.categories) { item in
                CategoryRow(
                    item: item,
                    isSelected: (viewModel.draftSelectedCategory?.id ?? viewModel.selectedCategory?.id) == item.id
                )
                .contentShape(Rectangle())
                .onTapGesture { viewModel.pickCategoryInSheet(item) }
                .listRowInsets(EdgeInsets(top: 10,
                                          leading: Theme.Metrics.Layout.genericPadding,
                                          bottom: 10,
                                          trailing: Theme.Metrics.Layout.genericPadding))
                .listRowSeparator(.visible)
            }
            .listStyle(.plain)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("label_category")
                        .font(Theme.TypeScale.title)
                        .foregroundStyle(Theme.baseBlack)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { viewModel.applyCategoryDraftAndDismiss() }
                        .font(Theme.TypeScale.done)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

private struct CategoryRow: View {
    let item: CategoryItem
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(item.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: Theme.Metrics.Icon.sheet, height: Theme.Metrics.Icon.sheet)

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
