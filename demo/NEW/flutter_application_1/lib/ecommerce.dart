import 'package:flutter/material.dart';

class ECommerce extends StatelessWidget {
  const ECommerce({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      {"name": "Mango", "price": "₹120/kg"},
      {"name": "Dragon Fruit", "price": "₹250/kg"},
      {"name": "Organic Honey", "price": "₹400"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("E-Commerce Screen"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 5,
            child: ListTile(
              leading: const Icon(Icons.shopping_cart, color: Colors.green),
              title: Text(products[index]["name"]!),
              subtitle: Text(products[index]["price"]!),
              trailing: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content:
                          Text("${products[index]["name"]} added to cart"),
                    ),
                  );
                },
                child: const Text("Buy"),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context); // Back to Home
        },
        child: const Icon(Icons.home),
      ),
    );
  }
}
