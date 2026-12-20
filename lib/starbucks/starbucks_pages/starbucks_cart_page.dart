import 'package:flutter/material.dart';
import 'package:order_helper/sentence_generator/models/note.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:order_helper/sentence_generator/sentence_generator_main.dart';
import 'package:order_helper/starbucks/models/product_model.dart';
import 'package:provider/provider.dart';

class StarbucksCartPage extends StatelessWidget {
  const StarbucksCartPage({Key? key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: Colors.grey[800],
        ),
      ),
      body: Consumer<CartProvider>(
        builder: (context, cartProvider, child) {
          final cartItems = cartProvider.cartItems;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Let's order items for you
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "My Cart",
                  style: GoogleFonts.notoSerif(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // list view of cart
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    padding: const EdgeInsets.all(12),
                    itemBuilder: (context, index) {
                      final cartItem = cartItems[index];
                      return Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ListTile(
                            leading: Image.asset(
                              'lib/assets/${cartItem.image}',
                              height: 40,
                            ),
                            title: Text(
                              cartItem.size == null ? cartItem.name : '${cartItem.size} ${cartItem.name}',
                              style: const TextStyle(fontSize: 18),
                            ),
                            subtitle: Text(
                              '\$${cartItem.price.toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 12),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.cancel),
                              onPressed: () => cartProvider.removeItemFromCart(
                                  cartItem), // Remove item from the cart using the 'cartProvider'.
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // total amount + pay now
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.green,
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Price',
                            style: TextStyle(color: Colors.green[200]),
                          ),
                          const SizedBox(height: 8),
                          // total price
                          Text(
                            '\$${cartProvider.calculateTotal().toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),

                      // generate sentences now
                      GestureDetector(
                        onTap: () {
                          if (cartProvider.cartItems.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Add items to your order first.')));
                            return;
                          }
                          addOrderPracticeNote('Starbucks', cartItems.map((item) => item.size == null ? item.name : '${item.size} ${item.name}'));
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const SentenceGenerator()));
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.green.shade200),
                            borderRadius: BorderRadius.circular(28),
                            color: Colors
                                .green, // You can set the button background color here.
                          ),
                          padding: const EdgeInsets.all(12),
                          child: const Row(
                            children: [
                              Text(
                                'Generate Sentences',
                                style: TextStyle(color: Colors.white),
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
