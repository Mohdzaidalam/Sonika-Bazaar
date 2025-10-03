import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:rechargeapp/view/product/shipping_adress_screen.dart';

class ProductCartScreen extends StatelessWidget {
  const ProductCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartItems = [
      {
        'title': 'NutroZ: Women Care (Re-Purchase)',
        'price': 649.0,
        'originalPrice': 999.0,
        'quantity': 1,
        'zv': 250,
        'image':
        'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=400',
      },
      {
        'title': 'NutroZ: Men\'s Flyer (Re-Purchase)',
        'price': 1199.0,
        'originalPrice': 1599.0,
        'quantity': 7,
        'zv': 450,
        'image':
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
      },
    ];

    final totalMRP = cartItems.fold<double>(
      0,
          (sum, item) => sum + (item['originalPrice'] as double) * (item['quantity'] as int),
    );
    final totalPrice = cartItems.fold<double>(
      0,
          (sum, item) => sum + (item['price'] as double) * (item['quantity'] as int),
    );
    final totalZV = cartItems.fold<int>(
      0,
          (sum, item) => sum + (item['zv'] as int),
    );
    final discount = totalMRP - totalPrice;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)),
                        child: Image.network(
                          item['image'] as String,
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['title'] as String,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(
                                    '₹${item['price']}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '₹${item['originalPrice']}',
                                    style: const TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text('Quantity: ${item['quantity']}'),
                              const SizedBox(height: 4),
                              Row(
                                children: const [
                                  Chip(
                                    label: Text('Size: All'),
                                    backgroundColor: Colors.red,
                                    labelStyle: TextStyle(color: Colors.white),
                                    padding: EdgeInsets.symmetric(horizontal: 8),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                // remove logic
                              },
                              child: const CircleAvatar(
                                backgroundColor: Colors.red,
                                radius: 14,
                                child: Icon(Icons.close, size: 16, color: Colors.white),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text('ZV: ${item['zv']}'),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Price Summary
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Price Details', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                _buildPriceRow('Total MRP', '₹${totalMRP.toStringAsFixed(2)}'),
                _buildPriceRow('Discount on MRP', '-₹${discount.toStringAsFixed(2)}',
                    valueColor: Colors.red),
                _buildPriceRow('Total ZV :', totalZV.toString(), valueColor: Colors.green),
                const Divider(thickness: 1, height: 24),
                _buildPriceRow(
                  'Total Amount',
                  '₹${totalPrice.toStringAsFixed(2)}',
                  isBold: true,
                ),
              ],
            ),
          ),
        ],
      ),

      // Bottom Button
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 50,
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Get.to(ShippingAddressScreen());
              // place order logic
            },
            child: const Text(
              'Place Order',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {Color? valueColor, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? Colors.black,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
