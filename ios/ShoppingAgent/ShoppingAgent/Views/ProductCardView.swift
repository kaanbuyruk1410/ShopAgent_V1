import SwiftUI

struct ProductCardView: View {
    let product: Product
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            // 1. GERÇEK ÜRÜN FOTOĞRAFI (AsyncImage)
            ZStack {
                Color.white // Resimlerin arkası beyaz olsun ki ürün net görünsün
                
                // İnternetten resmi asenkron olarak indirir
                AsyncImage(url: URL(string: product.image_url)) { phase in
                    if let image = phase.image {
                        image
                            .resizable()
                            .scaledToFit()
                            .padding(8) // Resim kenarlara çok yapışmasın
                    } else if phase.error != nil {
                        // Link bozuksa veya resim inmezse gösterilecek hata ikonu
                        Image(systemName: "photo.badge.exclamationmark")
                            .foregroundColor(.gray)
                    } else {
                        // Resim inene kadar dönecek olan yükleme animasyonu
                        ProgressView()
                            .tint(Theme.accent)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: 140)
            }
            .frame(height: 140)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            
            // 2. ÜRÜN BİLGİLERİ
            VStack(alignment: .leading, spacing: 6) {
                Text(product.title)
                    .font(.caption) // Başlıkları biraz küçülttük ki butonlara yer kalsın
                    .fontWeight(.medium)
                    .foregroundColor(Theme.textPrimary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .frame(height: 35, alignment: .top)
                
                Text(product.price)
                    .font(.subheadline)
                    .foregroundColor(Theme.accent)
                    .bold()
                
                Text(product.source)
                    .font(.system(size: 10, weight: .bold))
                    .padding(.horizontal, 6)
                    .padding(.vertical, 3)
                    .background(Theme.accentSecondary.opacity(0.2))
                    .foregroundColor(Theme.accentSecondary)
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 8)
            
            // 3. AKSİYON BUTONLARI (Senin İstediğin Özellik!)
            HStack(spacing: 8) {
                // Ürüne Git Butonu (Tıklayınca Safari'de açılır)
                if let url = URL(string: product.product_link) {
                    Link(destination: url) {
                        Text("Ürüne Git")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .foregroundColor(Theme.background)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(Theme.accent)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
                
                // Favoriye Al Butonu (Şimdilik sadece görsel, işlevini 3. Fazda yazacağız)
                Button(action: {
                    print("Favoriye eklendi: \(product.title)")
                }) {
                    Image(systemName: "heart")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(Theme.accent)
                        .padding(8)
                        .background(Theme.accent.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
            .padding(.horizontal, 8)
            .padding(.bottom, 12)
        }
        .background(Theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: Color.black.opacity(0.4), radius: 8, x: 0, y: 4)
    }
}

// Önizleme için Sahte (Mock) Veri
#Preview {
    ProductCardView(product: Product(
        id: "1",
        title: "Apple MacBook Air M2 Çip 8GB 256GB SSD macOS 13.6 inç Uzay Grisi",
        price: "₺34.999,00",
        source: "Pozitif Teknoloji",
        image_url: "https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/macbook-air-midnight-select-20220606?wid=904&hei=840&fmt=jpeg&qlt=90&.v=1653084303665",
        product_link: "https://www.pt.com.tr"
    ))
    .padding()
    .frame(width: 200)
    .background(Theme.background)
}
