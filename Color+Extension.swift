//
//  Color+Extension.swift
//  SlumberSense
//
//  Created by naren sara on 6/08/25.
//

import SwiftUI

extension Color {
    // Main accent (from your uploaded purple)
    static let accentPurple = Color(red: 106/255, green: 64/255, blue: 228/255) // #6A40E4

    // Backgrounds / surfaces
    static let backgroundBlack = Color(red: 0/255, green: 0/255, blue: 0/255)      // pure black
    static let cardGray = Color(red: 28/255, green: 28/255, blue: 30/255)          // #1C1C1E-like

    // Text
    static let textLight = Color.white
    static let textMuted = Color.white.opacity(0.72) // slightly muted white

    // Helpful extra colors
    static let successGreen = Color(red: 60/255, green: 228/255, blue: 176/255)   // #3CE4B0
    static let warningPink = Color(red: 228/255, green: 72/255, blue: 114/255)    // #E44872
}

