# Mini Katalog Uygulaması

Bu proje, Flutter framework'ü kullanılarak geliştirilmiş, ürün listeleme ve sepet yönetimi özelliklerine sahip bir mobil katalog uygulamasıdır.

## Proje Hakkında
Uygulama, modern bir e-ticaret arayüzü sunarken arka planda aşağıdaki teknik gereksinimleri karşılamaktadır:
- **Navigasyon:** İsimlendirilmiş rotalar (Named Routes) kullanılmıştır.
- **Veri Aktarımı:** Sayfalar arası veri geçişi Route Arguments (ModalRoute) ile sağlanmıştır.
- **Varlık Yönetimi:** Ürün verileri yerel JSON dosyasından, görseller ise asset klasöründen dinamik olarak çekilmektedir.
- **Durum Yönetimi:** Kategori filtreleme ve sepet işlemleri StatefulWidget ve setState ile yönetilmektedir.

## Kullanılan Flutter Sürümü
- **Flutter SDK:** 3.11.1 veya üzeri
- **Dart SDK:** ^3.11.1

## Çalıştırma Adımları
Projeyi yerel ortamınızda çalıştırmak için aşağıdaki adımları takip ediniz:

1. Proje dosyalarını içeren klasörü bir kod editörü (VS Code / Android Studio) ile açın.
2. Terminal ekranını açarak bağımlılıkları yüklemek için şu komutu çalıştırın:
   ```bash
   flutter pub get
   flutter run

   ## Uygulama Ekran Görüntüleri

<p align="center">
  <img src="screenshots/home.png" width="200" alt="Ana Ekran" />
  <img src="screenshots/detail.png" width="200" alt="Detay Sayfası" />
  <img src="screenshots/cart.png" width="200" alt="Sepet Sayfası" />
</p>