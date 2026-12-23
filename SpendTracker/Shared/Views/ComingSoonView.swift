//
//  ComingSoonView.swift
//  SpendTracker
//
//  Simple placeholder shown by tabs that aren't built yet (Balance, Bills).
//

import SwiftUI

struct ComingSoonView: View {
    let title: String
    let systemImage: String

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()
            VStack(spacing: 12) {
                Image(systemName: systemImage)
                    .font(.system(size: 44))
                    .foregroundStyle(AppTheme.ink(0.25))
                Text(title)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(AppTheme.label)
                Text("Coming soon")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(AppTheme.ink(0.4))
            }
        }
    }
}
