import os
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from serpapi import GoogleSearch
from dotenv import load_dotenv

# .env dosyasındaki şifreleri yükle
load_dotenv()

app = FastAPI()

# --- YENİ VERİ MODELİMİZ ---
# iOS tarafına göndereceğimiz paketin yeni şablonu.
# Artık sahte 'image_name' yerine gerçek 'image_url' ve 'product_link' var.
class Product(BaseModel):
    id: str
    title: str
    price: str
    source: str
    image_url: str      # Gerçek ürün fotoğrafının internet adresi
    product_link: str   # Trendyol, Amazon vb. satıcının kendi ürün linki

@app.get("/search")
async def search_products(q: str):
    api_key = os.getenv("SERPAPI_KEY")
    if not api_key:
        raise HTTPException(status_code=500, detail="SerpApi anahtarı bulunamadı!")

    # Google Shopping'e gönderilecek arama parametreleri
    params = {
        "engine": "google_shopping",
        "q": q,
        "hl": "tr", # Türkçe sonuçlar
        "gl": "tr", # Türkiye lokasyonu
        "api_key": api_key
    }

    try:
        search = GoogleSearch(params)
        results = search.get_dict()
        shopping_results = results.get("shopping_results", [])
        
        products = []
        
        # Ürün limitini 5'ten 15'e çıkardık ki vitrinimiz dolu dolu görünsün!
        for i, item in enumerate(shopping_results[:15]):
            # Her bir ürünü yeni şablonumuza göre paketliyoruz
            product = Product(
                id=str(i), # Benzersiz kimlik
                title=item.get("title", "Bilinmeyen Ürün"),
                price=item.get("price", "Fiyat Yok"),
                source=item.get("source", "Bilinmeyen Satıcı"),
                # SerpApi'den gelen 'thumbnail' (fotoğraf) ve 'link' verilerini alıyoruz
                image_url=item.get("thumbnail", "https://via.placeholder.com/150"),
                product_link=item.get("link", "https://google.com")
            )
            products.append(product)
            
        return products

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# Sunucunun çalışıp çalışmadığını test etmek için basit bir kök dizin
@app.get("/")
def read_root():
    return {"message": "ShopAgent Backend is running! Go to /docs to test the API."}