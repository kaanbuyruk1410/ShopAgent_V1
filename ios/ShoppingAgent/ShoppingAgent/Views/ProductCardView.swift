//
//  ProductCardView.swift
//  ShoppingAgent
//
//  Created by Kaan on 20.02.2026.
//
import SwiftUI

struct ProductCardView: View {
    let product: Product
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            // 1. Ürün Görseli Alanı
            ZStack {
                Color.black.opacity(0.3) // Koyu temada resim arkası daha da koyu şık durur
                Image(systemName: product.image_name)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .foregroundColor(Theme.textSecondary) // İkon rengi (Gri)
            }
            .frame(height: 140)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            
            // 2. Ürün Bilgileri Alanı
            VStack(alignment: .leading, spacing: 6) {
                Text(product.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(Theme.textPrimary) // BEYAZ METİN (Ana renk)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .frame(height: 40, alignment: .top)
                
                Text(product.price)
                    .font(.headline)
                    .foregroundColor(Theme.accent) // NEON SARI FİYAT! (İşte can alıcı nokta)
                    .bold()
                
                // 3. Mağaza Rozeti (Siber Mavi detay)
                Text(product.source)
                    .font(.caption2)
                    .fontWeight(.bold)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Theme.accentSecondary.opacity(0.2)) // Siber mavi hafif saydam arka plan
                    .foregroundColor(Theme.accentSecondary) // Siber mavi yazı
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 8)
            .padding(.bottom, 12)
        }
        .background(Theme.cardBackground) // LACİVERT KART ZEMİNİ
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: Color.black.opacity(0.4), radius: 8, x: 0, y: 4) // Koyu temaya uygun belirgin gölge
    }
}

#Preview {
    ProductCardView(product: Product(id: 1, title: "Kırmızı %100 Pamuk Basic Bisiklet Yaka T-Shirt", price: "₺252,99", source: "Trendyolmilla", image_name: "tshirt"))
        .padding()
        .frame(width: 200) // Önizlemede gerçek bir kart boyutunda görelim
        .background(Theme.background) // ANA ZEMİN (Çok Koyu Lacivert)
}
