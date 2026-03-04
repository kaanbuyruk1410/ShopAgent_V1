import os
from typing import Optional, List
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from serpapi import GoogleSearch
from dotenv import load_dotenv

load_dotenv()
app = FastAPI()

class Product(BaseModel):
    id: str
    product_id: Optional[str] = None
    title: str
    price: str
    source: str
    image_url: str
    product_link: str

class Review(BaseModel):
    source: str
    rating: Optional[float] = None
    content: str

class ProductReviewsResponse(BaseModel):
    product_id: str
    overall_rating: Optional[float] = None
    # 1. DÜZELTME: Artık total_reviews de boş (None) gelebilir dedik
    total_reviews: Optional[int] = 0 
    reviews: List[Review] = []

@app.get("/search")
async def search_products(q: str):
    api_key = os.getenv("SERPAPI_KEY")
    if not api_key:
        raise HTTPException(status_code=500, detail="SerpApi anahtarı bulunamadı!")

    params = {
        "engine": "google_shopping",
        "q": q,
        "hl": "tr",
        "gl": "tr",
        "api_key": api_key
    }

    try:
        search = GoogleSearch(params)
        results = search.get_dict()
        shopping_results = results.get("shopping_results", [])
        
        products = []
        for i, item in enumerate(shopping_results[:15]):
            product = Product(
                id=str(i),
                product_id=item.get("product_id"), 
                title=item.get("title", "Bilinmeyen Ürün"),
                price=item.get("price", "Fiyat Yok"),
                source=item.get("source", "Bilinmeyen Satıcı"),
                image_url=item.get("thumbnail", "https://via.placeholder.com/150"),
                product_link=item.get("link", "https://google.com")
            )
            products.append(product)
            
        return products
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.get("/product-reviews")
async def get_product_reviews(product_id: str):
    api_key = os.getenv("SERPAPI_KEY")
    if not api_key:
        raise HTTPException(status_code=500, detail="SerpApi anahtarı bulunamadı!")

    params = {
        "engine": "google_product",
        "product_id": product_id,
        "hl": "tr",
        "gl": "tr",
        "reviews": "1", # YENİ 1: Google'a "Bana sadece ürünü değil, yorumları da ver!" diyoruz.
        "api_key": api_key
    }

    try:
        search = GoogleSearch(params)
        results = search.get_dict()
        
        # Ürünün genel bilgileri (Puanı, kaç yorum aldığı vb.)
        product_results = results.get("product_results", {})
        
        # YENİ 2: Yorumlar metinleri artık gizli 'reviews_results' klasöründen çıkıyor
        reviews_results = results.get("reviews_results", {})
        reviews_list = reviews_results.get("reviews", [])
            
        parsed_reviews = []
        for rev in reviews_list[:20]: 
            parsed_reviews.append(Review(
                source=rev.get("source", "Bilinmeyen Kaynak"),
                rating=rev.get("rating"),
                content=rev.get("content", rev.get("title", "İçerik yok"))
            ))
            
        response = ProductReviewsResponse(
            product_id=product_id,
            overall_rating=product_results.get("rating"),
            total_reviews=product_results.get("reviews") or 0,
            reviews=parsed_reviews
        )
        
        return response
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/")
def read_root():
    return {"message": "ShopAgent Backend is running! Go to /docs to test the API."}