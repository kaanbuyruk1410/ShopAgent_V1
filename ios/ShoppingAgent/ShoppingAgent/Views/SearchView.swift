//
//  ContentView.swift
//  ShoppingAgent
//
//  Created by Kaan on 19.02.2026.
//
import SwiftUI

struct SearchView: View {
    // İŞTE SİHİR BURADA: ViewModel'imizi View'a bağlıyoruz!
    @StateObject private var viewModel = SearchViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                // Arama Kutusu
                HStack {
                    // Artık $searchText değil, $viewModel.searchText kullanıyoruz
                    TextField("Örn: Kırmızı Tişört", text: $viewModel.searchText)
                        .padding(12)
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                    
                    Button(action: {
                        // İşlemi ViewModel'a devrettik
                        viewModel.searchProducts()
                    }) {
                        Image(systemName: "sparkles.magnifyingglass")
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                    .disabled(viewModel.isLoading)
                }
                .padding()
                
                // Durum / Hata Mesajı
                Text(viewModel.statusMessage)
                    .font(.footnote)
                    .foregroundColor(.gray)
                    .padding(.bottom, 5)
                
                if viewModel.isLoading {
                    ProgressView("İnternet taranıyor...")
                        .padding()
                }
                
                // Ürün Listesi
                List(viewModel.products) { product in
                    HStack(spacing: 15) {
                        Image(systemName: product.image_name)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 30, height: 30)
                            .foregroundColor(.blue)
                            .padding(10)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        
                        VStack(alignment: .leading, spacing: 5) {
                            Text(product.title)
                                .font(.headline)
                                .lineLimit(2)
                            
                            HStack {
                                Text(product.price)
                                    .font(.subheadline)
                                    .foregroundColor(.green)
                                    .bold()
                                
                                Spacer()
                                
                                Text(product.source)
                                    .font(.caption)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.orange.opacity(0.2))
                                    .foregroundColor(.orange)
                                    .cornerRadius(5)
                            }
                        }
                    }
                    .padding(.vertical, 4)
                }
                .listStyle(.plain)
            }
            .navigationTitle("ShopAgent")
        }
    }
}

#Preview {
    SearchView()
}
