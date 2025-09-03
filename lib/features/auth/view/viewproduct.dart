import 'package:flutter/material.dart';
import 'package:nacture2/features/auth/view/acount.dart';
import 'package:nacture2/features/auth/widget/productcard.dart';
import 'package:nacture2/features/auth/widget/sectointitle.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Color primaryColor = const Color(0xFF53B175);

  int _selectedIndex = 0;

  final List<Widget> _pages = <Widget>[
    ShopContent(),
     Placeholder(), 
     Placeholder(), 
     Placeholder(), 
     AccountPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.black54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.storefront), label: "Shop"),
          BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: "Explore"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "Favourite"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Account"),
        ],
      ),
    );
  }
}


class ShopContent extends StatelessWidget {
  const ShopContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/image/Group 1.png",
                  height: 80,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search Store",
                  icon: Icon(Icons.search),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SectionTitle(title: "Exclusive Offer"),
            SizedBox(
              height: 220,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  ProductCard(
                    image: "assets/image/apple.png",
                    name: "Organic Bananas",
                    qty: "7pcs",
                    price: "\$20",
                  ),
                  ProductCard(
                    image: "assets/image/apple.png",
                    name: "Red Apple",
                    qty: "1kg",
                    price: "\$8",
                  ),
                  ProductCard(
                    image: "assets/image/apple.png",
                    name: "Grapes",
                    qty: "1kg",
                    price: "\$3",
                  ),
                ],
              ),
            ),
            const SectionTitle(title: "Best Selling"),
            SizedBox(
              height: 220,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  ProductCard(
                    image: "assets/image/apple.png",
                    name: "Bell Pepper Red",
                    qty: "1kg",
                    price: "\$5",
                  ),
                  ProductCard(
                    image: "assets/image/apple.png",
                    name: "Ginger",
                    qty: "250gm",
                    price: "\$4",
                  ),
                  ProductCard(
                    image: "assets/image/apple.png",
                    name: "Tomatoes",
                    qty: "1kg",
                    price: "\$2",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
