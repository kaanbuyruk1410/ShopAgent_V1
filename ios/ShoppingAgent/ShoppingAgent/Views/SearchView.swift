//
//  ContentView.swift
//  ShoppingAgent
//
//  Created by Kaan on 19.02.2026.
//
import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = SearchViewModel()
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Theme.background.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    
                    // --- YENİ, BÜTÜNLEŞİK VE PREMİUM ARAMA ÇUBUĞU ---
                    HStack {
                        // Sol taraftaki zarif büyüteç
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(Theme.textSecondary)
                            .padding(.leading, 8)
                        
                        // Arama Metin Kutusu
                        TextField("Örn: Kırmızı Tişört", text: $viewModel.searchText)
                            .foregroundColor(Theme.textPrimary)
                            .tint(Theme.accent) // Yanıp sönen imleci neon sarı yapar
                            .submitLabel(.search) // Klavyedeki "Geç/Return" tuşunu "Ara" ikonuna çevirir
                            .onSubmit {
                                viewModel.searchProducts() // Klavyeden enter'a basınca da arar
                            }
                        
                        // Yazı yazılmaya başlandığında çıkan temizleme (X) butonu
                        if !viewModel.searchText.isEmpty {
                            Button(action: {
                                viewModel.searchText = ""
                            }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(Theme.textSecondary)
                            }
                            .padding(.trailing, 4)
                        }
                        
                        // Zarif ve kapsülün içine gömülü "Ara" butonu
                        Button(action: {
                            viewModel.searchProducts()
                        }) {
                            Text("Ara")
                                .font(.subheadline)
                                .fontWeight(.bold)
                                .foregroundColor(Theme.background) // Yazı rengi lacivert
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Theme.accent) // Arka plan neon sarı
                                .clipShape(Capsule())
                        }
                        .disabled(viewModel.isLoading)
                    }
                    .padding(6)
                    .background(Theme.cardBackground) // Çubuğun kendi lacivert rengi
                    .clipShape(Capsule()) // Tüm çubuğu yuvarlak bir hap şekline sokar
                    .overlay(
                        Capsule().stroke(Color.white.opacity(0.1), lineWidth: 1) // Çok ince bir dış çerçeve
                    )
                    .padding()
                    // ------------------------------------------------
                    
                    if viewModel.isLoading {
                        VStack(spacing: 16) {
                            ProgressView()
                                .tint(Theme.accent)
                                .scaleEffect(1.5)
                            Text("İnternetin derinlikleri taranıyor...")
                                .font(.footnote)
                                .foregroundColor(Theme.textSecondary)
                        }
                        .padding(.top, 50)
                        Spacer()
                        
                    } else if viewModel.products.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "bag.magnify")
                                .font(.system(size: 60))
                                .foregroundColor(Theme.accentSecondary.opacity(0.4))
                            Text(viewModel.statusMessage)
                                .font(.callout)
                                .foregroundColor(Theme.textSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 30)
                        }
                        .padding(.top, 80)
                        Spacer()
                        
                    } else {
                        ScrollView {
                            LazyVGrid(columns: columns, spacing: 16) {
                                ForEach(viewModel.products) { product in
                                    ProductCardView(product: product)
                                }
                            }
                            .padding()
                        }
                    }
                }
            }
            .navigationTitle("ShopAgent")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.background, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

#Preview {
    SearchView()
}
