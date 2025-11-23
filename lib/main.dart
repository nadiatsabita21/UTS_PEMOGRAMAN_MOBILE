import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const HomePage(),
    );
  }
}

class Product {
  final String name;
  final double price;
  final String category;
  final String emoji;

  Product({
    required this.name,
    required this.price,
    required this.category,
    required this.emoji,
  });
}

// Data Produk
final List<Product> allProducts = [
  // Makanan
  Product(name: "Nasi Goreng", price: 15000, category: "Makanan", emoji: "🍛"),
  Product(name: "Mie Ayam", price: 12000, category: "Makanan", emoji: "🍜"),
  Product(name: "Sate Ayam", price: 20000, category: "Makanan", emoji: " 🍢"),
  Product(name: "Bakso", price: 13000, category: "Makanan", emoji: "🍲"),
  
  // Minuman
  Product(name: "Es Boba", price: 5000, category: "Minuman", emoji: "🧋"),
  Product(name: "Es Jeruk", price: 7000, category: "Minuman", emoji: "🍊"),
  Product(name: "Kopi", price: 10000, category: "Minuman", emoji: "☕"),
  Product(name: "Jus Alpukat", price: 15000, category: "Minuman", emoji: "🥑"),
  
  // Elektronik
  Product(name: "Charger HP", price: 50000, category: "Elektronik", emoji: "🔌"),
  Product(name: "Earphone", price: 75000, category: "Elektronik", emoji: "🎧"),
  Product(name: "Power Bank", price: 150000, category: "Elektronik", emoji: "🔋"),
  Product(name: "Smartwatch", price: 300000, category: "Elektronik", emoji: "⌚"),
];

// HOME PAGE
class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MyShop Mini', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Pilih Kategori',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            
            _buildCategoryCard(
              context,
              "Makanan",
              "🍽️",
              Colors.orange,
            ),
            const SizedBox(height: 15),
            
            _buildCategoryCard(
              context,
              "Minuman",
              "🥤",
              Colors.blue,
            ),
            const SizedBox(height: 15),
            
            _buildCategoryCard(
              context,
              "Elektronik",
              "💻",
              Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, String category, String emoji, Color color) {
    return Card(
      elevation: 3,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductListPage(category: category),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 50)),
              const SizedBox(width: 20),
              Text(
                category,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const Spacer(),
              Icon(Icons.arrow_forward_ios, color: color),
            ],
          ),
        ),
      ),
    );
  }
}

//PRODUCT LIST PAGE 
class ProductListPage extends StatelessWidget {
  final String category;

  const ProductListPage({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final products = allProducts.where((p) => p.category == category).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.85,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              elevation: 2,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(product: product),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        product.emoji,
                        style: const TextStyle(fontSize: 60),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        product.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Rp ${product.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// PRODUCT DETAIL
class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    product.emoji,
                    style: const TextStyle(fontSize: 100),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'Rp ${product.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}