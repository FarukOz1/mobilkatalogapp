import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/mock_data.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView( 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ürün Görseli Alanı
            Container(
              width: double.infinity,
              height: 350,
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
              ),
              child: Hero(
                tag: 'product_image_${product.id}',
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Image.asset(product.imageUrl, fit: BoxFit.contain),
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Kategori ve Fiyat Satırı
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        product.category.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.blueAccent, 
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1
                        ),
                      ),
                      Text(
                        "\$${product.price}",
                        style: const TextStyle(
                          fontSize: 26, 
                          fontWeight: FontWeight.w900, 
                          color: Colors.black
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  // Ürün Başlığı
                  Text(
                    product.name,
                    style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    product.subTitle,
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // İNGİLİZCE AÇIKLAMA BÖLÜMÜ
                  const Text(
                    "Product Details",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    product.description,
                    style: TextStyle(
                      fontSize: 16, 
                      color: Colors.grey[800], 
                      height: 1.6 
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Sepete Ekle Butonu
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)
                        ),
                        elevation: 5,
                      ),
                      onPressed: () {
                        MockData.cartItems.add(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${product.name} added to cart!"),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.blueAccent,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: const Text(
                        "Add to Cart",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30), // Alt boşluk
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}