//
//  CreateSubscriptionScreen.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import SwiftUI

struct CreateSubscriptionScreen: View {
    @StateObject var viewModel: CreateSubscriptionViewModel
    @State private var serviceSheetSelection: PresentationDetent = .large
    
    init(viewModel: CreateSubscriptionViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: Theme.Spacing.l) {
                    serviceCard
                    detailsSection
                    dateFrequencySection
                }
                .padding(.horizontal, Theme.Metrics.Layout.screenHPad)
                .padding(.top, Theme.Spacing.l)
            }
            .background(Theme.bg)
            .navigationTitle("Create Subscription")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        withAnimation(.easeInOut) { viewModel.resetAll() }
                    } label: {
                        Image("imgClearButton")
                            .resizable().scaledToFit()
                            .frame(width: Theme.Metrics.Icon.close, height: Theme.Metrics.Icon.close)
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        Task { await viewModel.saveTapped() }
                    }
                    .font(Theme.TypeScale.save)
                    .foregroundStyle(viewModel.canSave ? Theme.accent : Theme.textMuted.opacity(0.5)
                    )
                    .foregroundStyle(viewModel.canSave ? Theme.textMuted : Theme.textMuted.opacity(0.5))
                    .disabled(!viewModel.canSave || viewModel.isSaving)
                }
            }
            
            .sheet(isPresented: $viewModel.showServicePicker) {
                ServicePickerSheet(viewModel: viewModel)
                    .presentationDetents(
                        [.height(serviceSheetHeight), .large],
                        selection: $serviceSheetSelection
                    )
                    .presentationDragIndicator(.visible)
                // Force initial detent when the sheet opens
                    .onAppear { serviceSheetSelection = .height(serviceSheetHeight) }
                // Keep the height in sync as search filtering changes row count
                    .onChange(of: viewModel.filteredServices.count) {
                        serviceSheetSelection = .height(serviceSheetHeight)
                    }
            }
            
            // CategoryPicker sheet
            .sheet(isPresented: $viewModel.showCategoryPicker) {
                CategoryPickerSheet(viewModel: viewModel)
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
            }
            
            // DatePicker sheet
            .sheet(isPresented: $viewModel.showDatePicker) {
                DatePickerSheet(viewModel: viewModel)
                    .presentationDetents([.height(260)])
                    .presentationDragIndicator(.visible)
            }
            
            // FrequencyPicker sheet
            .sheet(isPresented: $viewModel.showFrequencyPicker) {
                FrequencyPickerSheet(viewModel: viewModel)
                    .presentationDetents([frequencyDetent])
                    .presentationDragIndicator(.visible)
            }
            
            // Alert
            .alert(item: $viewModel.alert) { item in
                Alert(
                    title: Text(item.title),
                    message: Text(item.message),
                    dismissButton: .default(Text("OK")) { viewModel.alert = nil }
                )
            }
        }
    }
    
    private var serviceSheetHeight: CGFloat {
        let chrome: CGFloat = 240
        let rows = CGFloat(viewModel.filteredServices.count)
        let target = rows * Theme.Metrics.Row.listHeight + chrome
        return min(target, 560)
    }
    
    private var frequencyDetent: PresentationDetent {
        let rows = CGFloat(viewModel.frequencies.count)
        let estimated = rows * Theme.Metrics.Row.listHeight + 120
        return .height(min(estimated, 320))
    }
    
    private var serviceCard: some View {
        ServiceCard(
            title: viewModel.serviceName.isEmpty ? "Choose a service" : viewModel.serviceName,
            amount: viewModel.amountDisplay,
            imageName: viewModel.selectedServiceImageName ?? "imgPlaceholderImage"
        ) {
            viewModel.openServicePicker()
        }
    }
    
    private var detailsSection: some View {
        VStack(spacing: Theme.Metrics.Row.gap) {
            // Name -> opens Services
            row(label: "Name") {
                HStack(spacing: 4) {
                    Text(viewModel.serviceName.isEmpty ? "Choose a service" : viewModel.serviceName)
                        .foregroundStyle(Theme.textMuted)
                    Image("imgChevronUpDown")
                        .resizable().scaledToFit()
                        .frame(width: Theme.Metrics.Icon.chevron, height: Theme.Metrics.Icon.chevron)
                        .foregroundStyle(Theme.textMuted)
                }
            }
            .contentShape(Rectangle())
            .onTapGesture { viewModel.openServicePicker() }
            
            insetDivider
            
            // Amount
            row(label: "Amount") {
                Text(viewModel.amountDisplay)
                    .foregroundStyle(Theme.text)
                    .underline(true, color: Theme.text)
            }
            
            insetDivider
            
            row(label: "Category") {
                HStack(spacing: 6) {
                    Image("imgRefreshCategory")
                        .resizable().scaledToFit()
                        .frame(width: Theme.Metrics.Icon.refresh, height: Theme.Metrics.Icon.refresh)
                    Text(viewModel.category)
                        .foregroundStyle(Theme.text)
                    Image("imgChevronUpDown")
                        .resizable().scaledToFit()
                        .frame(width: Theme.Metrics.Icon.chevron, height: Theme.Metrics.Icon.chevron)
                        .foregroundStyle(Theme.textMuted)
                }
            }
            .contentShape(Rectangle())
            .onTapGesture { viewModel.openCategoryPicker() }
        }
        .padding(Theme.Metrics.Layout.sectionPad)
        .background(Theme.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Metrics.Layout.sectionRadius, style: .continuous))
    }
    
    private var dateFrequencySection: some View {
        VStack(spacing: Theme.Metrics.Row.gap) {
            row(label: "Start Date") {
                Text(viewModel.startDate.formatted(.dateTime.month(.abbreviated).day().year()))
                    .font(Theme.TypeScale.body)
                    .foregroundStyle(Theme.text)
                    .padding(.vertical, Theme.Metrics.Chip.vPad)
                    .padding(.horizontal, Theme.Metrics.Chip.hPad)
                    .background(Theme.neutral100)
                    .clipShape(RoundedRectangle(cornerRadius: Theme.Metrics.Chip.radius, style: .continuous))
            }
            .contentShape(Rectangle())
            .onTapGesture { viewModel.openDatePicker()}
            
            insetDivider
            
            row(label: "Frequency") {
                HStack(spacing: 6) {
                    Text(viewModel.frequency)
                        .foregroundStyle(Theme.text)
                    Image("imgChevronUpDown")
                        .resizable().scaledToFit()
                        .frame(width: Theme.Metrics.Icon.chevron, height: Theme.Metrics.Icon.chevron)
                        .foregroundStyle(Theme.textMuted)
                }
            }
            .contentShape(Rectangle())
            .onTapGesture { viewModel.openFrequencyPicker() }
            
            insetDivider
            
            HStack {
                Text("Active")
                    .font(Theme.TypeScale.body)
                    .foregroundStyle(Theme.textMuted)
                Spacer()
                Toggle("", isOn: $viewModel.isActive)
                    .labelsHidden()
                    .tint(Theme.accent)
            }
            .frame(height: Theme.Metrics.Row.height)
        }
        .padding(Theme.Metrics.Layout.sectionPad)
        .background(Theme.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Metrics.Layout.sectionRadius, style: .continuous))
    }
    
    private func row<Right: View>(label: String, @ViewBuilder right: () -> Right) -> some View {
        HStack {
            Text(label)
                .font(Theme.TypeScale.body)
                .foregroundStyle(Theme.textMuted)
            Spacer()
            right()
                .font(Theme.TypeScale.body)
        }
        .frame(height: Theme.Metrics.Row.height)
    }
    
    private var insetDivider: some View {
        Rectangle()
            .fill(Theme.divider)
            .frame(height: 1)
            .padding(.leading, 0)
    }
}
