
# 🛒 ShoppingAgent: AI Destekli Otonom Alışveriş Asistanı

**Lisans Bitirme Tezi Projesi**

## 📖 Proje Özeti (Abstract)
Günümüzde e-ticaret platformlarındaki bilgi kirliliği, sahte yorumlar ve binlerce seçenek, kullanıcılarda "karar yorgunluğu" (decision fatigue) yaratmaktadır. **ShopAgent**, kullanıcıların doğal dil işleme (NLP) yeteneklerini kullanarak arama yapabildiği; internetteki ürünleri anlık olarak tarayıp, kullanıcı yorumlarını Büyük Dil Modelleri (LLM) ile analiz ederek en rasyonel satın alma tavsiyelerini sunan bir mobil alışveriş asistanıdır.

## ✨ Temel Özellikler
1. **Doğal Dil ile Arama:** Kullanıcılar standart anahtar kelimeler yerine, ihtiyaçlarını sohbet formatında belirtebilir (Örn: *"Bel ağrısı yapmayan, ofis kullanımı için 5000 TL altı ortopedik koltuk bul"*).
2. **Çapraz Platform Tarama:** Tek bir e-ticaret sitesine bağlı kalmadan, Google Shopping altyapısı ile tüm büyük marketlerdeki (Trendyol, Amazon, Hepsiburada vb.) fiyatlar karşılaştırılır.
3. **Yapay Zeka Destekli Yorum Analizi:** Ürünlerin binlerce yorumu LLM tarafından saniyeler içinde okunur, artı ve eksi yönleri yapılandırılmış bir özet olarak kullanıcıya sunulur.
4. **Küratörlü Arayüz:** Sıkıcı listeler yerine, karar vermeyi hızlandıran "Akıllı Kartlar" (Smart Cards) ile modern bir iOS deneyimi sunulur.

## 🛠 Kullanılan Teknolojiler (Tech Stack)
* **Frontend (İstemci):** Swift, SwiftUI (iOS)
* **Backend (Sunucu):** Python, FastAPI
* **Veri Toplayıcı (Scraper):** SerpApi (Google Shopping API)
* **Yapay Zeka (LLM):** OpenAI API / Google Gemini API
* **Versiyon Kontrol & CI/CD:** Git, GitHub

---

## ⚙️ Sistem Akış Şeması (Architecture Flowchart)
Aşağıdaki şema, sistemin istemci-sunucu (Client-Server) mimarisindeki veri akışını göstermektedir:

```mermaid
sequenceDiagram
    autonumber
    actor Kullanici as Kullanıcı (iOS App)
    participant Backend as Python FastAPI
    participant API as SerpApi (Google Shopping)
    participant LLM as Yapay Zeka (GPT/Gemini)

    Kullanici->>Backend: Doğal dil ile arama isteği gönderir
    Backend->>API: HTTP İsteği (Parametreler: Fiyat, Kategori, Dil)
    API-->>Backend: Ham Ürün Listesi (JSON)
    Backend->>LLM: Ürün verileri ve yorumlar ile Prompt beslemesi
    LLM-->>Backend: Analiz edilmiş, özetlenmiş karar metni
    Backend-->>Kullanici: Filtrelenmiş Ürünler ve AI Özeti (JSON)
    Kullanici->>Kullanici: SwiftUI ile arayüzde (UI) render işlemi
