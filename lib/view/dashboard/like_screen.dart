import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:get/get_navigation/get_navigation.dart';
import 'package:rechargeapp/view/product/product_detail_screen.dart';
import 'package:rechargeapp/widgets/home_screen_widget/product_item_widget.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // Modern App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Shop',
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
              ),
              centerTitle: false,
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 20),
                child: IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      color: Colors.black87,
                    ),
                  ),
                  onPressed: () {},
                ),
              ),
            ],
          ),

          // Search Bar
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    hintStyle: TextStyle(color: Colors.grey[400]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(16),
                  ),
                ),
              ),
            ),
          ),




          // Products Grid
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  return ProductItemWidget(
                    onTap: () {
                      Get.to(ProductDetailScreen(
                        title: _getProductTitle(index),
                        description: _getDescription(index),
                        imageUrl: _getImageUrl(index),
                        currentPrice: _getCurrentPrice(index),
                        originalPrice: _getOriginalPrice(index),
                      ));
                    },

                    title: _getProductTitle(index),
                    currentPrice: _getCurrentPrice(index),
                    description: _getDescription(index),
                    originalPrice: _getOriginalPrice(index),
                    imageUrl: _getImageUrl(index),
                    // discount: _getDiscount(index),
                  );
                },
                childCount: 6,
              ),
            ),
          ),

          // Bottom Spacing
          const SliverToBoxAdapter(
            child: SizedBox(height: 20),
          ),
        ],
      ),
    );
  }


  String _getProductTitle(int index) {
    final titles = [
      'Stylish Cap',
      'Premium Headphones',
      'Smart Watch',
      'Designer Sunglasses',
      'Leather Wallet',
      'Wireless Earbuds'
    ];
    return titles[index % titles.length];
  }

  double _getCurrentPrice(int index) {
    final prices = [299.0, 199.0, 399.0, 149.0, 89.0, 129.0];
    return prices[index % prices.length];
  }

  String _getDescription(int index) {
    final descriptions = [
      'Premium quality stylish cap',
      'Noise-canceling headphones',
      'Fitness tracking smartwatch',
      'UV protection sunglasses',
      'Genuine leather wallet',
      'True wireless earbuds'
    ];
    return descriptions[index % descriptions.length];
  }

  double _getOriginalPrice(int index) {
    final prices = [520.0, 299.0, 599.0, 249.0, 129.0, 199.0];
    return prices[index % prices.length];
  }

  String _getImageUrl(int index) {
    final images = [
      'https://m.media-amazon.com/images/I/71Rqy89KiyL._AC_UY1100_.jpg',
      'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
      'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=400',
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
      'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=400',
    ];
    return images[index % images.length];
  }


}