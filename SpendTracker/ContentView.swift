//
//  ContentView.swift
//  SpendTracker
//
//  Root tab bar. Budget is the screen built from the design; Balance and
//  Bills are placeholders for now. SF Symbols are used for the tab icons,
//  echoing the design's ring / bars / document glyphs.
//

import SwiftUI

struct ContentView: View {
    private enum AppTab: Hashable { case balance, budget, bills }

    @State private var selection: AppTab = .budget

    var body: some View {
        TabView(selection: $selection) {
            Tab("Balance", systemImage: "dollarsign.circle", value: AppTab.balance) {
                BalanceView()
            }
            Tab("Budget", systemImage: "chart.bar.fill", value: AppTab.budget) {
                BudgetView()
            }
            Tab("Bills", systemImage: "doc.text", value: AppTab.bills) {
                BillsView()
            }
        }
        .tint(AppTheme.green)
        .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
}
