//
//  Color+Extension.swift
//  Shared
//
//  Created by Sambath Rattanakoudom on 27/4/26.
//

import SwiftUI

public extension Color {
    
    static let primaryColor = Color.init(hex: 0xFFFFFF)
    static let secondaryColor = Color.init(hex: 0xE5E7EB)
    static let tertiaryColor = Color.init(hex: 0x374151)
    static let neutralColor = Color.init(hex: 0x111827)
    
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xff) / 255,
            green: Double((hex >> 08) & 0xff) / 255,
            blue: Double((hex >> 00) & 0xff) / 255,
            opacity: alpha
        )
    }
}
