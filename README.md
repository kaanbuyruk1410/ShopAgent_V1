# 🛒 ShoppingAgent: AI-Powered Autonomous Shopping Assistant

**Undergraduate Senior Thesis Project**

## 📖 Abstract
Today, information overload, fake reviews, and thousands of options on e-commerce platforms create "decision fatigue" for users. **ShopAgent** is a mobile shopping assistant that allows users to search using Natural Language Processing (NLP) capabilities; it scans products on the internet in real-time and analyzes user reviews with Large Language Models (LLM) to provide the most rational purchasing recommendations.

## ✨ Key Features
1. **Natural Language Search:** Instead of standard keywords, users can specify their needs in a conversational format (e.g., *"Find an orthopedic chair for office use under 5000 TL that doesn't cause back pain"*).
2. **Cross-Platform Scanning:** Without being tied to a single e-commerce site, prices across all major marketplaces (Trendyol, Amazon, Hepsiburada, etc.) are compared using the Google Shopping infrastructure.
3. **AI-Backed Review Analysis:** Thousands of product reviews are read by the LLM in seconds, and their pros and cons are presented to the user as a structured summary.
4. **Curated Interface:** Instead of boring lists, it offers a modern iOS experience with "Smart Cards" that accelerate decision-making.
5. **Clean Architecture:** Built on the **MVVM (Model-View-ViewModel)** design pattern, ensuring a scalable, maintainable, and testable codebase by strictly separating UI components from business logic.

## 🛠 Tech Stack
* **Frontend (Client):** Swift, SwiftUI (iOS), MVVM Architecture
* **Backend (Server):** Python, FastAPI
* **Data Scraper:** SerpApi (Google Shopping API)
* **AI (LLM):** OpenAI API / Google Gemini API
* **Version Control & CI/CD:** Git, GitHub

---

## ⚙️ Architecture Flowchart
The following diagram illustrates the data flow within the Client-Server architecture of the system:

```mermaid
sequenceDiagram
    autonumber
    actor User as User (iOS App)
    participant Backend as Python FastAPI
    participant API as SerpApi (Google Shopping)
    participant LLM as AI (GPT/Gemini)

    User->>Backend: Sends natural language search request
    Backend->>API: HTTP Request (Parameters: Price, Category, Language)
    API-->>Backend: Raw Product List (JSON)
    Backend->>LLM: Prompt feeding with product data and reviews
    LLM-->>Backend: Analyzed, summarized decision text
    Backend-->>User: Filtered Products and AI Summary (JSON)
    User->>User: UI rendering process with SwiftUI