import Foundation

// Python'dan gelen JSON verisiyle %100 aynı isimlere sahip olmalı
struct Product: Identifiable, Codable {
    let id: String
    let title: String
    let price: String
    let source: String
    let image_url: String     // YENİ: Gerçek fotoğraf linki
    let product_link: String  // YENİ: Satın alma linki
}

struct SearchResponse: Codable {
    let query: String
    let message: String
    let products: [Product]
}
