//
//  CreateSubscriptionViewModel.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//


import Foundation
import SwiftUI

@MainActor
final class CreateSubscriptionViewModel: ObservableObject {
    @Published var selectedService: ServiceItem? = nil
    @Published var isActive: Bool = true
    @Published var startDate: Date = Date()
    @Published var frequency: String = "Weekly"
    @Published var category: String = "Subscription"
    @Published var selectedCategory: CategoryItem? = nil
    @Published var draftSelectedCategory: CategoryItem? = nil
    @Published var alert: AlertItem? = nil
    
    // Saving state
    @Published var isSaving = false
    @Published var saveError: String? = nil
    @Published var showSaveSuccess = false
    @Published var alertMessage: String? = nil

    
    // Sheets
    @Published var showServicePicker: Bool = false
    @Published var searchQuery: String = ""
    @Published var draftSelectedService: ServiceItem? = nil
    @Published var showCategoryPicker: Bool = false
    @Published var showDatePicker: Bool = false
    @Published var draftStartDate: Date = Date()
    @Published var showFrequencyPicker: Bool = false
    @Published var draftSelectedFrequency: FrequencyItem? = nil
    
    // Bridging + display
    var serviceName: String { selectedService?.title ?? "" }
    var amountDisplay: String { selectedService?.price ?? "$0" }
    var selectedServiceImageName: String? { selectedService?.imageName }
    private let repo: SubscriptionRepository
    init(repo: SubscriptionRepository = InMemorySubscriptionRepository()) {
        self.repo = repo
    }
    
    // Form validity
    var canSave: Bool {
        selectedService != nil && !category.isEmpty && !frequency.isEmpty
    }
    
    // Build the payload
    private func buildSubscription() -> Subscription? {
        guard let svc = selectedService else { return nil }
        return Subscription(
            id: UUID(),
            serviceTitle: svc.title,
            serviceImageName: svc.imageName,
            amountDisplay: svc.price ?? "$0",
            category: category,
            startDate: startDate,
            frequency: frequency,
            isActive: isActive
        )
    }
    
    // Mock SERVICES
    @Published var services: [ServiceItem] = [
        .init(title: "Netflix",       imageName: "imgServiceNetflix",       subtitle: nil, price: "$15"),
        .init(title: "Hulu",          imageName: "imgServiceHulu",          subtitle: nil, price: "$20"),
        .init(title: "Spotify",       imageName: "imgServiceSpotify",       subtitle: nil, price: "$25"),
        .init(title: "PlayStation+",  imageName: "imgServicePlayStaion+",   subtitle: nil, price: "$30"),
        .init(title: "Paramount+",    imageName: "imgServiceParamount",     subtitle: nil, price: "$35"),
        .init(title: "YouTube Music", imageName: "imgServiceYoutubeMusic",  subtitle: nil, price: "$40"),
    ]
    
    var filteredServices: [ServiceItem] {
        let q = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return services }
        return services.filter { $0.title.localizedCaseInsensitiveContains(q) }
    }
    
    // Mock CATEGORIES
    let categories: [CategoryItem] = [
        .init(title: "Subscription", imageName: "imgCategoryDetailsSubscriptionRefresh"),
        .init(title: "Utility",      imageName: "imgCategoryDetailsUtility"),
        .init(title: "Card Payment", imageName: "imgCategoryDetailsCard"),
        .init(title: "Loan",         imageName: "imgCategoryDetailsLoans"),
        .init(title: "Rent",         imageName: "imgCategoryDetailsRent")
    ]
    
    // Mock FREQUENCIES
    let frequencies: [FrequencyItem] = [
        .init(title: "Weekly"),
        .init(title: "Monthly"),
        .init(title: "Annually")
    ]
    
    
    // Services sheet lifecycle
    func openServicePicker() {
        draftSelectedService = selectedService
        showServicePicker = true
    }
    func pickInSheet(_ item: ServiceItem) {
        draftSelectedService = item
    }
    func applyDraftAndDismiss() {
        if let draft = draftSelectedService { selectedService = draft }
        showServicePicker = false
    }
    
    // Category sheet lifecycle
    func openCategoryPicker() {
        if let sel = selectedCategory {
            // User already picked something before → preselect that
            draftSelectedCategory = sel
        } else {
            // First open → preselect the default title in `category` ("Subscription")
            draftSelectedCategory = categories.first { $0.title == category } ?? categories.first
        }
        showCategoryPicker = true
    }
    
    func pickCategoryInSheet(_ item: CategoryItem) {
        draftSelectedCategory = item
    }
    
    func applyCategoryDraftAndDismiss() {
        if let draft = draftSelectedCategory {
            selectedCategory = draft
            category = draft.title
        }
        showCategoryPicker = false
    }
    
    // DatePicker sheet lifecycle
    func openDatePicker() {
        draftStartDate = startDate
        showDatePicker = true
    }
    func applyDateDraftAndDismiss() {
        startDate = draftStartDate
        showDatePicker = false
    }
    
    // Frequency sheet lifecycle
    func openFrequencyPicker() {
        // seed draft with current selected frequency
        draftSelectedFrequency = frequencies.first { $0.title == frequency } ?? frequencies.first
        showFrequencyPicker = true
    }
    
    func pickFrequencyInSheet(_ item: FrequencyItem) {
        draftSelectedFrequency = item
    }
    
    func applyFrequencyDraftAndDismiss() {
        if let draft = draftSelectedFrequency {
            frequency = draft.title
        }
        showFrequencyPicker = false
    }
    
    // Save Subscription
    @MainActor
    func saveTapped() async {
        guard canSave, let sub = buildSubscription() else {
            alert = AlertItem(title: "Notice",
                              message: "Please choose a service and category, and select a frequency.")
            return
        }
        isSaving = true
        defer { isSaving = false }
        do {
            try await repo.save(sub)
            alert = AlertItem(title: "Success",
                              message: "Your subscription has been saved successfully.")
            resetAll()
        } catch {
            alert = AlertItem(title: "Error",
                              message: "Could not save. Please try again.")
        }
    }

    
    
    // Full reset
    @MainActor
    func resetAll() {
        // Services
        selectedService = nil
        draftSelectedService = nil
        searchQuery = ""
        
        // Category
        category = "Subscription"
        selectedCategory = nil
        draftSelectedCategory = nil
        
        // Toggles & dates
        isActive = true
        startDate = Date()
        frequency = "Weekly"
        draftSelectedFrequency = nil
        
        // Sheets
        showServicePicker = false
        showCategoryPicker = false
        showFrequencyPicker = false
        showDatePicker = false
    }
}
