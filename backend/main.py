from fastapi import FastAPI
from pydantic import BaseModel
from typing import List
from serpapi import GoogleSearch
import os
from dotenv import load_dotenv

# .env dosyasındaki şifreleri Python'a yükle
load_dotenv()

app = FastAPI()

# --- AYARLAR ---
# Şifreyi koddan sildik, güvenli kasadan çekiyoruz!
API_KEY = os.getenv("SERPAPI_KEY") 

if not API_KEY:
    print("CRITICAL ERROR: API_KEY bulunamadı! Lütfen .env dosyasını kontrol et.")

# --- Veri Modelleri ---
class Product(BaseModel):
    id: int
    title: str
    price: str
    source: str      # Trendyol, Amazon vb.
    image_name: str  # Şimdilik iOS sistem ikonu

class SearchResponse(BaseModel):
    query: str
    message: str
    products: List[Product]

# --- API Uç Noktaları ---
@app.get("/")
def read_root():
    return {"status": "ShopAgent Backend Çalışıyor!"}

@app.get("/search", response_model=SearchResponse)
def search_product(q: str):
    print(f"iOS'tan gelen arama: {q}")
    
    # Google Shopping Arama Parametreleri
    params = {
        "engine": "google_shopping",
        "q": q,
        "gl": "tr",          # Türkiye
        "hl": "tr",          # Türkçe
        "api_key": API_KEY
    }
    
    try:
        # SerpApi'ye isteği gönder
        search = GoogleSearch(params)
        results = search.get_dict()
        shopping_results = results.get("shopping_results", [])
        
        clean_products = []
        # İlk 5 ürünü alıyoruz (Hızlı olması için)
        for index, item in enumerate(shopping_results[:5]):
            new_product = Product(
                id=index,
                title=item.get("title", "İsimsiz Ürün"),
                price=item.get("price", "Fiyat Yok"),
                source=item.get("source", "Bilinmiyor"),
                image_name="cart"
            )
            clean_products.append(new_product)
            
        return SearchResponse(
            query=q,
            message=f"Google üzerinden {len(clean_products)} ürün başarıyla çekildi.",
            products=clean_products
        )
    except Exception as e:
        return SearchResponse(query=q, message=f"Hata oluştu: {str(e)}", products=[])