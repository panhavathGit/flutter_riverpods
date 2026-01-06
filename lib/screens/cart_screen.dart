import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_riverpod/providers/products_provider.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cartItems = ref.watch(filteredProvider);

    return Scaffold(
      appBar: AppBar(title:Text("Cart")),
      body: Container(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Column(
              children: cartItems.map((item){
                return Column(
                  children: [
                    Row(
                      children: [
                        Image.asset(item.image, width: 60, height: 60,),
                        const SizedBox(width: 10,),
                        Text(item.title),
                        const Expanded(child: SizedBox()),
                        Text('\$${item.price}')
                      ],
                    )

                  ],
                );
              }).toList()
                

              
            )
          ],
        
       )
      ),
    );
    
  }
}