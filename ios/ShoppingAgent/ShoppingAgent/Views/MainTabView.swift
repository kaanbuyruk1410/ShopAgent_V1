import SwiftUI

struct MainTabView: View {
    // init() bloğu tamamen uçtu! Artık sadece arayüz var.
    
    var body: some View {
        TabView {
            // 1. Sekme: Ana Arama Ekranımız
            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Keşfet")
                }
            
            // 2. Sekme: Gelecekteki AI Ekranımız
            ZStack {
                Theme.background.ignoresSafeArea()
                VStack(spacing: 20) {
                    Image(systemName: "brain.head.profile")
                        .font(.system(size: 60))
                        .foregroundColor(Theme.accentSecondary)
                    Text("AI Asistan Yakında Burada...")
                        .foregroundColor(Theme.textPrimary)
                }
            }
            .tabItem {
                Image(systemName: "sparkles")
                Text("ShopAgent AI")
            }
            
            // 3. Sekme: Favoriler Ekranımız
            ZStack {
                Theme.background.ignoresSafeArea()
                VStack(spacing: 20) {
                    Image(systemName: "heart.slash")
                        .font(.system(size: 60))
                        .foregroundColor(Theme.textSecondary)
                    Text("Henüz favori ürünün yok.")
                        .foregroundColor(Theme.textSecondary)
                }
            }
            .tabItem {
                Image(systemName: "heart.fill")
                Text("Favoriler")
            }
        }
        .tint(Theme.accent) // Aktif sekme rengi
    }
}

#Preview {
    MainTabView()
}
