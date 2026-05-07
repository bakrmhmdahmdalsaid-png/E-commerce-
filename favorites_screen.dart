import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'shop_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // جلب بيانات المنتجات المفضلة فقط من الـ Provider
    final shopData = Provider.of<ShopProvider>(context);

    final favoriteItems = shopData.favoriteItems;

    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text('My Favorites', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: favoriteItems.isEmpty
          ? Center(
              child: Column(

                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('No favorites added yet!', style: TextStyle(color: Colors.grey, fontSize: 18)),
                ],
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: favoriteItems.length,
              itemBuilder: (ctx, i) => Container(
                margin: 

EdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.all(10),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(favoriteItems[i].imageUrl, width: 60, height: 60, fit: BoxFit.cover),

                  ),
                  title: Text(favoriteItems[i].name, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('\$${favoriteItems[i].price}', style: TextStyle(color: Colors.blueAccent)),
                  trailing: IconButton(
                    icon: Icon(Icons.favorite, color: Colors.red),
                    onPressed: () => shopData.toggleFavorite(favoriteItems[i].id),
                  ),
                ),
              ),
            ),
    );

  }
}
