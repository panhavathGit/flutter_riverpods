import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_riverpod/providers/products_provider.dart';
import 'package:learn_riverpod/shared/cart_icon.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final products = ref.watch(productProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("Groceries"),
        actions: [CartIcon()],
        ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index){
            return Container(
              decoration: BoxDecoration(
                color: Colors.blueGrey.withOpacity(0.05)
              ),
              child: Column(
                children: [
                  Image.asset(products[index].image, width: 120,height: 120,),
                  Text(products[index].title),
                  Text(products[index].price.toString())
                ],
              ),
            );
          },
          
        ),
      ),
    );
  }
}
