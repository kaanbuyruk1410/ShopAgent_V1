//
//  SearchVİewModel.swift
//  ShoppingAgent
//
//  Created by Kaan on 20.02.2026.
//
import Foundation
import SwiftUI
import Combine

// ObservableObject: Bu sınıfın içindeki veriler değiştiğinde arayüze haber ver demektir.
class SearchViewModel: ObservableObject {
    
    // @Published: Bu değişkenler değişirse, bunlara bağlı olan ekranı (View) otomatik güncelle!
    @Published var searchText: String = ""
    @Published var products: [Product] = []
    @Published var statusMessage: String = "Yapay zeka asistanın emirlerini bekliyor..."
    @Published var isLoading: Bool = false
    
    // Eskiden View'in içinde olan arama fonksiyonumuz artık burada (Beyin kısmında)
    func searchProducts() {
        guard !searchText.isEmpty else { return }
        
        isLoading = true
        statusMessage = "Google Shopping sonuçları getiriliyor..."
        products = []
        
        // Türkçe karakterleri URL'ye uygun hale getir
        let encodedQuery = searchText.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        
        guard let url = URL(string: "http://127.0.0.1:8000/search?q=\(encodedQuery)") else {
            statusMessage = "URL Hatası"
            isLoading = false
            return
        }
        
        // Python sunucusuna bağlan (Garsonu mutfağa gönderiyoruz)
        URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                self.isLoading = false
                
                if let error = error {
                    self.statusMessage = "Bağlantı Hatası: \(error.localizedDescription)"
                    return
                }
                
                guard let data = data else {
                    self.statusMessage = "Sunucudan veri gelmedi."
                    return
                }
                
                // JSON verisini Swift objelerine çevir
                do {
                    let decodedResponse = try JSONDecoder().decode(SearchResponse.self, from: data)
                    self.products = decodedResponse.products
                    self.statusMessage = decodedResponse.message
                } catch {
                    self.statusMessage = "Veri okuma hatası."
                    print("Decode Hatası: \(error)")
                }
            }
        }.resume()
    }
}
