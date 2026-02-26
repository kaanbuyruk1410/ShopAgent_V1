import Foundation
import SwiftUI
import Combine
class SearchViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var products: [Product] = []
    @Published var isLoading: Bool = false
    @Published var statusMessage: String = "Ne aramak istersin?"
    
    func searchProducts() {
        guard !searchText.isEmpty else { return }
        
        isLoading = true
        products = []
        statusMessage = ""
        
        // 1. Python Sunucumuza İstek Atıyoruz
        guard let url = URL(string: "http://127.0.0.1:8000/search?q=\(searchText.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")") else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                self.isLoading = false
                
                if let error = error {
                    self.statusMessage = "Bağlantı hatası: \(error.localizedDescription)"
                    return
                }
                
                guard let data = data else {
                    self.statusMessage = "İnternetten veri alınamadı."
                    return
                }
                
                do {
                    // --- DEDEKTİF KODLARI BAŞLIYOR ---
                    if let jsonString = String(data: data, encoding: .utf8) {
                        print("📦 PYTHON'DAN GELEN PAKET:\n\(jsonString)")
                    }
                    
                    let decodedProducts = try JSONDecoder().decode([Product].self, from: data)
                    if decodedProducts.isEmpty {
                        self.statusMessage = "Bu kelimeyle eşleşen ürün bulunamadı."
                    } else {
                        self.products = decodedProducts
                    }
                    
                } catch {
                    print("🚨 SWIFT ÇEVİRME HATASI (DECODING ERROR): \(error)")
                    self.statusMessage = "Veri okuma hatası."
                }
                // --- DEDEKTİF KODLARI BİTİYOR ---
            }
        }.resume()
    }
}
