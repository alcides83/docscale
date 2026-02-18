//
//  Color+Extensions.swift
//  docscale
//
//  Created by Alcides da Costa Lino Neto on 12/02/26.
//

import SwiftUI
import UIKit

extension Color {
    static let shiftPalette: [String] = [
            "#FF5733", "#33FF57", "#3357FF", "#F333FF",
            "#FF33A8", "#33FFF5", "#F5FF33", "#FF8C33",
            "#8C33FF", "#33FF8C", "#581845", "#900C3F"
        ]
    
    // MARK: - 1. Convert Color -> Hex String (For SwiftData storage)
    /// Converts a SwiftUI Color to a Hex String (e.g., "#FF5733").
    /// Returns nil if the color cannot be converted to RGB space.
    func toHex() -> String? {
        // Convert SwiftUI Color to UIKit UIColor to access components
        // Note: This works best with fixed custom colors, not dynamic system colors.
        let uiColor = UIColor(self)
        
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        
        // Attempt to extract RGBA components
        guard uiColor.getRed(&red, green: &green, blue: &blue, alpha: &alpha) else {
            return nil
        }
        
        // Convert to integers (0-255)
        let r = Int(red * 255)
        let g = Int(green * 255)
        let b = Int(blue * 255)
        
        // Return the formatted string in Uppercase (e.g., #FF5733)
        // We use %02X to ensure two digits per component (e.g., 5 becomes 05)
        return String(format: "#%02X%02X%02X", r, g, b)
    }
    // MARK: - 2. Convert Hex String -> Color (For reading from SwiftData)
    /// Initializes a Color from a Hex String (e.g., "#FF5733" or "FF5733").
    /// Supports 3, 6, or 8-digit hex codes. Defaults to Black if invalid.
    init(hex: String) {
        // Remove non-alphanumeric characters (like "#")
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        
        // Scan the string into a 64-bit integer
        Scanner(string: hex).scanHexInt64(&int)
        
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit) - e.g. "F00" becomes "FF0000"
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit) - e.g. "FF0000"
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit) - e.g. "FFFF0000" (Includes Alpha)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0) // Default to Black if format is invalid
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
