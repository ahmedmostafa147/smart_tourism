import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorites'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(8),
        itemCount: 5, // عدد افتراضي للعناصر
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: Icon(
                Icons.favorite,
                color: Colors.redAccent,
                size: 36,
              ),
              title: Text(
                'Favorite Name $index',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Location $index'),
              trailing: IconButton(
                icon: Icon(Icons.delete),
                color: Colors.redAccent,
                onPressed: () {
                  // إجراء عند الضغط على حذف
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Deleted item $index')),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
