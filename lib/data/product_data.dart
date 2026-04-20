import '../models/product_model.dart';

final List<Map<String, dynamic>> demoProductJson = [
  {
    "id": 1,
    "title": "Kablosuz Kulaklık",
    "imageUrl": "https://picsum.photos/seed/headphone/800/800",
    "description":
        "Günlük kullanım için güçlü ses kalitesi, yumuşak kulak pedleri ve uzun pil ömrü sunan modern kablosuz kulaklık modeli.",
    "price": 1499.99,
    "category": "Elektronik",
    "rating": 4.6,
    "isNew": true,
    "discountPercent": 15,
  },
  {
    "id": 2,
    "title": "Akıllı Saat",
    "imageUrl": "https://picsum.photos/seed/watch/800/800",
    "description":
        "Nabız takibi, bildirim desteği ve günlük aktivite analizi özellikleriyle şık tasarımlı akıllı saat.",
    "price": 2299.99,
    "category": "Giyilebilir",
    "rating": 4.4,
    "isNew": false,
    "discountPercent": 10,
  },
  {
    "id": 3,
    "title": "Bluetooth Hoparlör",
    "imageUrl": "https://picsum.photos/seed/speaker/800/800",
    "description":
        "Taşınabilir ve kompakt tasarıma sahip, güçlü bas performansı sunan bluetooth hoparlör.",
    "price": 999.99,
    "category": "Ses",
    "rating": 4.2,
    "isNew": true,
    "discountPercent": 20,
  },
  {
    "id": 4,
    "title": "Mekanik Klavye",
    "imageUrl": "https://picsum.photos/seed/keyboard/800/800",
    "description":
        "RGB aydınlatmalı, dayanıklı ve hızlı tepki veren switch yapısına sahip mekanik klavye.",
    "price": 1899.99,
    "category": "Bilgisayar",
    "rating": 4.8,
    "isNew": false,
    "discountPercent": 12,
  },
  {
    "id": 5,
    "title": "Gaming Mouse",
    "imageUrl": "https://picsum.photos/seed/mouse/800/800",
    "description":
        "Yüksek hassasiyetli sensörü ve ergonomik yapısıyla oyun ve günlük kullanım için ideal mouse.",
    "price": 749.99,
    "category": "Bilgisayar",
    "rating": 4.5,
    "isNew": true,
    "discountPercent": 8,
  },
  {
    "id": 6,
    "title": "Tablet Standı",
    "imageUrl": "https://picsum.photos/seed/stand/800/800",
    "description":
        "Ayarlanabilir açılı ve sağlam gövdeli masaüstü tablet standı. Eğitim ve çalışma için uygundur.",
    "price": 349.99,
    "category": "Aksesuar",
    "rating": 4.1,
    "isNew": false,
    "discountPercent": 5,
  },
  {
    "id": 7,
    "title": "USB-C Hub",
    "imageUrl": "https://picsum.photos/seed/hub/800/800",
    "description":
        "Birden fazla bağlantı noktası sunan kompakt USB-C hub ile cihaz bağlantılarını kolaylaştırın.",
    "price": 899.99,
    "category": "Aksesuar",
    "rating": 4.3,
    "isNew": true,
    "discountPercent": 18,
  },
  {
    "id": 8,
    "title": "Webcam Full HD",
    "imageUrl": "https://picsum.photos/seed/webcam/800/800",
    "description":
        "Uzaktan toplantı ve yayınlar için net görüntü sunan Full HD çözünürlüklü webcam.",
    "price": 1299.99,
    "category": "Elektronik",
    "rating": 4.4,
    "isNew": false,
    "discountPercent": 9,
  },
];

final List<ProductModel> sampleProducts =
    demoProductJson.map((json) => ProductModel.fromJson(json)).toList();