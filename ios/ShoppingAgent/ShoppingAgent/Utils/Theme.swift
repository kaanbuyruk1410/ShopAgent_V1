//
//  Theme.swift
//  ShoppingAgent
//
//  Created by Kaan on 20.02.2026.
//
import SwiftUI

// Tüm uygulamanın renklerini tek bir noktadan yönettiğimiz Tasarım Sistemimiz
struct Theme {
    // 1. Zemin Renkleri (Arka planlar için)
    static let background = Color(hex: "0B132B")      // Çok Derin Lacivert (Midnight)
    static let cardBackground = Color(hex: "1C2541")  // Kartlar için bir tık daha açık lacivert
    
    // 2. Vurgu Renkleri (Butonlar, Fiyatlar, AI Simgeleri için)
    static let accent = Color(hex: "F4D03F")          // Parlak/Neon Sarı
    static let accentSecondary = Color(hex: "00B4D8") // Alternatif ince detaylar için Siber Mavi
    
    // 3. Metin Renkleri
    static let textPrimary = Color.white              // Ana başlıklar
    static let textSecondary = Color(hex: "8D99AE")   // Alt başlıklar ve mağaza isimleri
}

// HEX kodlarını (Örn: "0B132B") SwiftUI renklerine çeviren profesyonel eklenti
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
