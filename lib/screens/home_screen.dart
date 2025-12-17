import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const products = [
    Product(
      id: '1',
      name: 'Shoes',
      price: 1200,
      imageUrl: 'https://i8.amplience.net/t/jpl/jd_product_list?plu=jd_763081_al&qlt=85&qlt=92&w=320&h=320&v=1&fmt=auto',
    ),
    Product(
      id: '2',
      name: 'Bag',
      price: 900,
      imageUrl: 'https://static.nike.com/a/images/t_web_pw_592_v2/f_auto/5657e8fe-485e-4185-a868-99c1bb401abe/Y+NK+ELMNTL+BKPK+SHOEBOX.png',
    ),
    Product(
      id: '3',
      name: 'Watch',
      price: 1500,
      imageUrl: 'https://static.swatch.com/images/product/SS07B115/sa200/SS07B115_sa200_er005.png',
    ),
    Product(
      id: '4',
      name: 'Jacket',
      price: 2000,
      imageUrl: 'https://img01.ztat.net/article/spp-media-p1/b74639f607db4e938b57ebb88578c51b/d4c0632a5b5845f6b5961fe9cc3c9fbf.jpg?imwidth=1800&filter=packshot',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (ctx, i) => ProductCard(product: products[i]),
      ),
    );
  }
}