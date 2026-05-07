import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'shop_provider.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MainNavigationScreenState createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends 

State<MainNavigationScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [ProductListScreen(), FavoritesScreen(), CartScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]),
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),

          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (index) => setState(() => _selectedIndex = index),
            selectedItemColor: Colors.blueAccent,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: 'Store'),
              BottomNavigationBarItem(icon: Icon(Icons.favorite_rounded), label: 'Wishlist'),
              BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_rounded), label: 'Cart'),

            ],
          ),
        ),
      ),
    );
  }
}

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shopData = Provider.of<ShopProvider>(context);
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(title: Text('Store Explorer', style: TextStyle(color: 

Colors.black, fontWeight: FontWeight.bold)), backgroundColor: Colors.transparent, elevation: 0),
      body: GridView.builder(
        padding: EdgeInsets.all(15),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 15, mainAxisSpacing: 15),
        itemCount: shopData.products.length,
        itemBuilder: (ctx, i) {
          final product = shopData.products[i];
          return Container(
            decoration: BoxDecoration(color: Colors.white, 

borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)]),
            child: Column(children: [
              Expanded(child: ClipRRect(borderRadius: BorderRadius.vertical(top: Radius.circular(20)), child: Image.network(product.imageUrl, fit: BoxFit.cover))),
              Padding(
                padding: EdgeInsets.all(10),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(product.name, style: TextStyle(fontWeight: FontWeight.bold)),

                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('\$${product.price}', style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
                    IconButton(icon: Icon(product.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red, size: 20), onPressed: () => shopData.toggleFavorite(product.id))
                  ]),
                  SizedBox(height: 5),
                  ElevatedButton(
                    onPressed: () => shopData.addToCart(product),
                    style: 

ElevatedButton.styleFrom(backgroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), minimumSize: Size(double.infinity, 30)),
                    child: Text('Add to Cart', style: TextStyle(color: Colors.white, fontSize: 12)),
                  )
                ]),
              )
            ]),
          );
        },
      ),
    );
  }
}
