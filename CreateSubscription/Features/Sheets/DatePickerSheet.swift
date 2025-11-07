//
//  DatePickerSheet.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import Foundation
import SwiftUI

struct DatePickerSheet: View {
    @ObservedObject var viewModel: CreateSubscriptionViewModel

    var body: some View {
        NavigationStack {
            VStack {
                DatePicker(
                    "",
                    selection: $viewModel.draftStartDate,
                    in: Date()...,
                    displayedComponents: .date
                )
                .datePickerStyle(.wheel)
                .labelsHidden()
                .frame(maxWidth: .infinity)
                .padding(.top, 8)
                .padding(.horizontal, 8)

                Spacer(minLength: 0)
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("label_start_date")
                        .font(Theme.TypeScale.title)
                        .foregroundStyle(Theme.baseBlack)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { viewModel.applyDateDraftAndDismiss() }
                        .font(Theme.TypeScale.done)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
