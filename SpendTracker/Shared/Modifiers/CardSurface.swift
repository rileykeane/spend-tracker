//
//  CardSurface.swift
//  SpendTracker
//
//  White rounded card with the subtle shadow used throughout the design.
//

import SwiftUI

extension View {
    func cardSurface(cornerRadius: CGFloat) -> some View {
        self
            .background(AppTheme.card, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .shadow(color: .black.opacity(0.05), radius: 1, y: 1)
    }
}
