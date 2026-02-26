import SwiftUI
import UIKit // Tab Bar ve Navigasyon ayarları için gerekli

struct Theme {
    // 1. Zemin Renkleri
    static let background = Color(hex: "0B132B")
    static let cardBackground = Color(hex: "1C2541")
    
    // 2. Vurgu Renkleri
    static let accent = Color(hex: "F4D03F")
    static let accentSecondary = Color(hex: "00B4D8")
    
    // 3. Metin Renkleri
    static let textPrimary = Color.white
    static let textSecondary = Color(hex: "8D99AE")
    
    // 4. Evrensel Tasarım Ayarları (Appearance)
    static func applyGlobalAppearance() {
        // --- TAB BAR (ALT MENÜ) AYARLARI ---
        let tabBarAppearance = UITabBarAppearance()
        tabBarAppearance.configureWithOpaqueBackground()
        tabBarAppearance.backgroundColor = UIColor(Theme.cardBackground)
        
        tabBarAppearance.stackedLayoutAppearance.normal.iconColor = UIColor(Theme.textSecondary)
        tabBarAppearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor(Theme.textSecondary)]
        
        tabBarAppearance.stackedLayoutAppearance.selected.iconColor = UIColor(Theme.accent)
        tabBarAppearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor(Theme.accent)]
        
        UITabBar.appearance().standardAppearance = tabBarAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabBarAppearance
    }
}

// HEX Extension (Aynı kalıyor)
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(.sRGB, red: Double(r)/255, green: Double(g)/255, blue: Double(b)/255, opacity: Double(a)/255)
    }
}
