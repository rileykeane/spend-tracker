//
//  AppTheme.swift
//  SpendTracker
//
//  Design tokens pulled directly from the Spend Tracker design (light theme).
//  Grays are expressed as opacities of black to mirror the design's rgba() usage.
//

import SwiftUI

enum AppTheme {
    static let background = Color(hex: 0xF2F2F7)   // iOS grouped background
    static let card = Color.white
    static let green = Color(hex: 0x1A9E57)        // primary accent
    static let savingsBlue = Color(hex: 0x3B7FD4)  // savings amounts
    static let label = Color(hex: 0x1C1C1E)        // primary text
    static let labelStrong = Color(hex: 0x0A0A0B)  // emphasized totals

    /// The green "Left at end of month" card gradient (135° in the design).
    static let greenGradient = LinearGradient(
        colors: [Color(hex: 0x1A9E57), Color(hex: 0x39B872)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static func ink(_ opacity: Double) -> Color { Color.black.opacity(opacity) }
}
