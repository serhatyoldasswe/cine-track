# 🎬 CineTrack

CineTrack, **TMDB (The Movie Database) API v3** entegrasyonu ile en son trend ve popüler filmleri keşfetmenizi, arama yapmanızı ve beğendiğiniz filmleri kişisel izleme listenize kaydetmenizi sağlayan modern, şık ve hızlı bir **Flutter** mobil uygulamasıdır.

Uygulama, sinematik bir deneyim sunmak amacıyla özel **Karanlık Tema (Dark Mode)** tasarımı, akıcı mikro animasyonlar ve çevrimdışı öncelikli (**Offline-First**) mimari ile geliştirilmiştir.

---

## ✨ Özellikler

*   **🔥 Haftanın Trendleri:** Haftalık olarak en popüler ve en çok konuşulan filmleri yatay kaydırılabilir liste ile keşfedin.
*   **⭐ Popüler Filmler:** Tüm zamanların en popüler filmlerini dikey grid düzeniyle görüntüleyin.
*   **🔍 Gerçek Zamanlı Arama:** İstediğiniz filmi ismiyle arayın ve anında sonuçları görün.
*   **📋 İzleme Listem (Watchlist):** Beğendiğiniz filmleri yerel veritabanına kaydedin ve istediğiniz zaman çevrimdışı olarak görüntüleyin veya listeden kaldırın.
*   **ℹ️ Detaylı Film Bilgisi:** Filmin puanı, çıkış yılı, TMDB ID'si ve detaylı özetini (konusunu) inceleyin.
*   **📱 Modern UI/UX:** Hero animasyonları, özel gölgelendirmeler, degrade (gradient) geçişler ve akıcı sayfa içi etkileşimler.
*   **⚡ Çevrimdışı Çalışma Desteği:** Hive NoSQL veritabanı sayesinde daha önce kaydettiğiniz izleme listesine internet bağlantınız olmasa bile erişebilirsiniz.

---

## 🛠️ Kullanılan Teknolojiler

*   **Flutter & Dart** - Mobil uygulama geliştirme framework'ü
*   **Provider** - Durum yönetimi (State Management)
*   **Hive & Hive Flutter** - Yüksek performanslı, hafif NoSQL yerel veritabanı (Watchlist için)
*   **http** - TMDB REST API istekleri için ağ istemcisi
*   **CachedNetworkImage** - Film afişlerini ağdan indirip önbelleğe alma ve akıcı görsel yükleme için
*   **Google Fonts (Outfit & Inter)** - Premium ve okunabilir modern tipografi

---

## 📂 Proje Klasör Yapısı

Proje, temiz kod (Clean Code) standartlarına ve katmanlı mimariye (Layered Architecture) uygun olarak düzenlenmiştir:

```text
lib/
│
├── constants/          # Tema, renk ve stil sabitleri (AppTheme)
├── models/             # JSON serileştirme destekli veri modelleri (MovieModel)
├── providers/          # İş mantığı ve state management (MovieProvider, WatchlistProvider)
├── screens/            # Kullanıcı arayüzü ekranları (Discover, MovieDetail, Watchlist)
├── services/           # Dış servisler ve veritabanı iletişimi (ApiService, DatabaseService)
├── widgets/            # Yeniden kullanılabilir UI bileşenleri (MovieCard)
└── main.dart           # Uygulama giriş noktası ve Hive/Provider başlatıcıları
```

---

## 🚀 Kurulum ve Çalıştırma

Projeyi yerel bilgisayarınızda çalıştırmak için aşağıdaki adımları izleyin:

### Gereksinimler
*   Bilgisayarınızda **Flutter SDK** yüklü olmalıdır ([Flutter Kurulum Rehberi](https://docs.flutter.dev/get-started/install)).
*   Geçerli bir **TMDB API Key** (v3).

### Adımlar

1.  **Projeyi klonlayın:**
    ```bash
    git clone https://github.com/serhatyoldasswe/cine-track.git
    cd cine-track
    ```

2.  **Bağımlılıkları yükleyin:**
    ```bash
    flutter pub get
    ```

3.  **API Anahtarınızı Tanımlayın:**
    *   `lib/services/api_service.dart` dosyasını açın.
    *   `_apiKey` değişkenine kendi TMDB API anahtarınızı girin:
    ```dart
    static const String _apiKey = 'YOUR_TMDB_API_KEY';
    ```

4.  **Uygulamayı çalıştırın:**
    ```bash
    flutter run
    ```

---

## 🎨 Tasarım Sistemi (Renk Kodları)

Uygulamada kullanılan özel karanlık tema renk paleti:
*   **Arka Plan:** `#0A0E21` (Derin Sinematik Lacivert)
*   **Birincil Vurgu (CTA):** `#E94560` (Canlı Kırmızı-Pembe)
*   **İkincil Aksan:** `#6C63FF` (Gece Moru)
*   **Puan / Yıldız:** `#FFD700` (Altın Sarısı)

---

## 📝 Lisans

Bu proje eğitim ve portfolyo amaçlı geliştirilmiştir. Film verileri ve görselleri [TMDb](https://www.themoviedb.org/) API'si kullanılarak çekilmektedir.
