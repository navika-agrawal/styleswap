import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://hzyrktzvaxjbrwapdimi.supabase.co/',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imh6eXJrdHp2YXhqYnJ3YXBkaW1pIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODQ5MDMwNzYsImV4cCI6MjEwMDQ3OTA3Nn0.ZlzOTWRzffSgQgLiIQ_7_igCvfUbH85eYiyVTXycHV8',
  );
  
  runApp(const StyleSwapApp());
}

class StyleSwapApp extends StatelessWidget {
  const StyleSwapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StyleSwap',
      theme: ThemeData(
        primaryColor: const Color(0xFFFF5A5F), // A nice pink/red color
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF5A5F)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Dummy data for our marketplace
  final List<Map<String, String>> items = const [
    {'title': 'Zara High-Waist Pants', 'brand': 'Zara', 'price': '₹500', 'mode': 'Sell'},
    {'title': 'Mango Summer Dress', 'brand': 'Mango', 'price': 'Swap', 'mode': 'Swap'},
    {'title': 'H&M Oversized T-Shirt', 'brand': 'H&M', 'price': '₹300', 'mode': 'Sell'},
    {'title': 'Urbanic Denim Jacket', 'brand': 'Urbanic', 'price': 'Swap', 'mode': 'Swap'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('StyleSwap', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: false,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 items per row
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.68, // Makes the cards taller than they are wide
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ClothingCard(
            title: item['title']!,
            brand: item['brand']!,
            price: item['price']!,
            mode: item['mode']!,
          );
        },
      ),
    );
  }
}

class ClothingCard extends StatelessWidget {
  final String title;
  final String brand;
  final String price;
  final String mode;

  const ClothingCard({
    super.key,
    required this.title,
    required this.brand,
    required this.price,
    required this.mode,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Placeholder
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.grey[200],
              child: const Icon(Icons.checkroom, size: 50, color: Colors.grey),
            ),
          ),
          // Item Details
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(brand.toUpperCase(), style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(price, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: mode == 'Sell' ? Colors.black : Theme.of(context).primaryColor)),
                    const Spacer(),
                    if (mode == 'Swap')
                      const Icon(Icons.swap_horiz, size: 16, color: Colors.grey),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}