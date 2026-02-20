//
//  ProductModel.swift
//  ShoppingAgent
//
//  Created by Kaan on 20.02.2026.
//
import Foundation
// --- 1. Python ile Aynı Dili Konuşan Veri Modelleri ---
struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let price: String
    let source: String       // Trendyol, LC Waikiki vb.
    let image_name: String
    
}

struct SearchResponse: Codable {
    let query: String
    let message: String
    let products: [Product]
}
