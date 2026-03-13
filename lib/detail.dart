import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomeScreen(),
  ));
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),
      body: Center(
        child: ElevatedButton(
          child: const Text("View Product"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DetailScreen(
                  productName: "Fresh Matooke",
                  price: 15000,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// DetailScreen with navigation to ThirdScreen
class DetailScreen extends StatelessWidget {
  final String productName;
  final double price;

  const DetailScreen({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(productName)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Product: $productName',
              style: const TextStyle(fontSize: 24),
            ),
            Text(
              'Price: UGX ${price.toStringAsFixed(0)}',
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Go to Image Screen'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ThirdScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ThirdScreen showing only an image
class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Third Screen")),
      body: Center(
        child: Image.asset(
          'assets/images/matooke.jpg', // <-- make sure this matches pubspec.yaml
          width: 300,
        ),
      ),
    );
  }
}