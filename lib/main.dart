import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Root App
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bottom Navigation + Navigation Demo',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const MainApp(),
    );
  }
}

// ----------------- Main App with BottomNavigationBar -----------------
class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _currentIndex = 0;

  // Screens for each tab
  final List<Widget> _screens = [
    const HomeTab(),
    const SearchTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// ----------------- Tabs -----------------

// Home Tab with button to Detail Screen
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Go to Detail Screen'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DetailScreen(
                  productName: 'Fresh Matooke',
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

// Search Tab
class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: const Center(
        child: Text('Search Screen', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

// Profile Tab
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(
        child: Text('Profile Screen', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

// ----------------- Detail Screen -----------------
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
            Text('Product: $productName', style: const TextStyle(fontSize: 24)),
            Text('Price: UGX ${price.toStringAsFixed(0)}'),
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

// ----------------- Third Screen (Image) -----------------
class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Third Screen')),
      body: Center(
        child: Image.asset(
          'assets/image/matooke.jpg', // Make sure this exists
          width: 300,
        ),
      ),
    );
  }
}
// commented worker

// import 'package:flutter/material.dart';

// void main() {
//   // Entry point of the Flutter app
//   runApp(MyApp());
// }

// // Root widget of the app
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false, // Removes the debug banner
//       title: "Drawer Navigation", // App title

//       // First screen that opens when the app starts
//       home: DrawerScreen(),

//       // Named routes allow navigation without directly passing widgets
//       routes: {
//         "/settings": (context) => SettingsScreen(),
//       },
//     );
//   }
// }

// // ---------------- DRAWER SCREEN ----------------
// class DrawerScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // AppBar at the top of the screen
//       appBar: AppBar(
//         title: Text("My App"),
//       ),

//       // Drawer widget allows side navigation menu
//       drawer: Drawer(
//         child: ListView(
//           padding: EdgeInsets.zero, // Removes default padding at top
//           children: [
//             // Header of the drawer
//             DrawerHeader(
//               decoration: BoxDecoration(
//                 color: Colors.purple, // Background color of header
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start, // Align content to the left
//                 children: [
//                   CircleAvatar(
//                     radius: 30,
//                     child: Icon(Icons.person, size: 30), // Placeholder profile icon
//                   ),
//                   SizedBox(height: 8), // Space between avatar and text
//                   Text(
//                     "Student Name",
//                     style: TextStyle(color: Colors.white, fontSize: 16),
//                   ),
//                   Text(
//                     "student@email.com",
//                     style: TextStyle(color: Colors.white70),
//                   ),
//                 ],
//               ),
//             ),

//             // Drawer item: Home
//             ListTile(
//               leading: Icon(Icons.home), // Icon for Home
//               title: Text("Home"), // Text for Home
//               onTap: () {
//                 // Close the drawer
//                 Navigator.pop(context);
//               },
//             ),

//             // Drawer item: Settings
//             ListTile(
//               leading: Icon(Icons.settings), // Icon for Settings
//               title: Text("Settings"), // Text for Settings
//               onTap: () {
//                 Navigator.pop(context); // Close the drawer first
//                 Navigator.pushNamed(context, "/settings"); // Navigate to Settings screen
//               },
//             ),

//             Divider(), // Adds a horizontal line

//             // Drawer item: Logout
//             ListTile(
//               leading: Icon(Icons.logout, color: Colors.red), // Red icon for logout
//               title: Text(
//                 "Logout",
//                 style: TextStyle(color: Colors.red),
//               ),
//               onTap: () {
//                 // Handle logout functionality here
//               },
//             ),
//           ],
//         ),
//       ),

//       // Main content of the screen
//       body: Center(
//         child: Text(
//           "Home Screen",
//           style: TextStyle(fontSize: 20),
//         ),
//       ),
//     );
//   }
// }

// // ---------------- SETTINGS SCREEN ----------------
// class SettingsScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Settings"), // AppBar title
//       ),
//       body: Center(
//         child: Text("Settings Screen"), // Main content
//       ),
//     );
//   }
// }
