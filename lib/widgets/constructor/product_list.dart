import 'package:flutter/material.dart';

import 'package:flutter/material.dart';


class ProductList extends StatelessWidget {
  final Widget title;
  final Widget price;
  final Widget smallDescription;
  final Widget rating;

  ProductList({
    super.key,
    required this.title,
    required this.price,
    required this.smallDescription,
    required this.rating
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[100],
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          shrinkWrap: true, // Important: This allows the GridView to size itself
          physics: NeverScrollableScrollPhysics(), // Disable internal scrolling
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.4,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: 8, // Number of products
          itemBuilder: (context, index) {
            return ProductCard(
              title: title,
              price: price,
              smallDescription: smallDescription,
              rating: rating,
              index: index,
            );
          },
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Widget title;
  final Widget price;
  final Widget smallDescription;
  final Widget rating;
  final int index;

  const ProductCard({
    Key? key,
    required this.title,
    required this.price,
    required this.smallDescription,
    required this.rating,
    required this.index,
  }) : super(key: key);

  // Sample data with network images
  List<Map<String, dynamic>> get sampleProducts => [
    {
      'image': 'https://images.unsplash.com/photo-1621072156002-e2fccdc0b176?w=400&h=400&fit=crop',
      'title': 'Pretty Glamorous Men Shirts',
      'price': '₹160',
      'originalPrice': '₹300',
      'discount': '47% off',
      'offer': '₹125 with 1 Special Offer',
      'rating': '4.4',
      'reviews': '(2,785)',
      'delivery': 'Free Delivery',
      'color': Colors.white,
    },
    {
      'image': 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400&h=400&fit=crop',
      'title': 'Classic Fashionista Men Shirts',
      'price': '₹107',
      'originalPrice': '₹194',
      'discount': '45% off',
      'offer': '₹79 with 1 Special Offer',
      'rating': '3.7',
      'reviews': '(496)',
      'delivery': 'Free Delivery',
      'color': Colors.white,
    },
    {
      'image': 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=400&h=400&fit=crop',
      'title': 'Manas Ethnic Classy Fabulous...',
      'price': '₹197',
      'originalPrice': '₹312',
      'discount': '37% off',
      'offer': '₹159 with 1 Special Offer',
      'rating': '3.9',
      'reviews': '(3,418)',
      'delivery': 'Free Delivery',
      'color': Colors.pink[100],
    },
    {
      'image': 'https://images.unsplash.com/photo-1512428813834-c702c7702b78?w=400&h=400&fit=crop',
      'title': 'New Collections Of Selfie Stick',
      'price': '₹127',
      'originalPrice': '₹199',
      'discount': '36% off',
      'offer': '₹95 with 1 Special Offer',
      'rating': '4.0',
      'reviews': '(3,522)',
      'delivery': 'Free Delivery',
      'color': Colors.orange[100],
    },
    {
      'image': 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&h=400&fit=crop',
      'title': 'FancyTrendy Men Wallets',
      'price': '₹109',
      'originalPrice': '₹171',
      'discount': '36% off',
      'offer': '₹93 with 1 Special Offer',
      'rating': '4.1',
      'reviews': '(6,241)',
      'delivery': 'Free Delivery',
      'color': Colors.green[900],
    },
    {
      'image': 'https://images.unsplash.com/photo-1564859228273-274232fdb516?w=400&h=400&fit=crop',
      'title': 'VSTR8 THE INDIAN TOUCH...',
      'price': '₹183',
      'originalPrice': '₹278',
      'discount': '34% off',
      'offer': '₹154 with 1 Special Offer',
      'rating': '3.8',
      'reviews': '(695)',
      'delivery': 'Free Delivery',
      'color': Colors.grey[300],
    },
    {
      'image': 'https://images.unsplash.com/photo-1581655353564-df123a1eb820?w=400&h=400&fit=crop',
      'title': 'Pretty Modern Men Shirts',
      'price': '₹168',
      'originalPrice': '₹261',
      'discount': '36% off',
      'offer': '₹134 with 1 Special Offer',
      'rating': '4.2',
      'reviews': '(1,256)',
      'delivery': 'Free Delivery',
      'color': Colors.blue[50],
    },
    {
      'image': 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400&h=400&fit=crop',
      'title': 'Trendy Retro Men Shirts',
      'price': '₹141',
      'originalPrice': '₹220',
      'discount': '36% off',
      'offer': '₹106 with 1 Special Offer',
      'rating': '4.0',
      'reviews': '(892)',
      'delivery': 'Free Delivery',
      'color': Colors.green[100],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final product = sampleProducts[index % sampleProducts.length];

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image with heart icon
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                    color: product['color'],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                    child: Image.network(
                      product['image'],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: product['color'],
                          child: Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                                  : null,
                              strokeWidth: 2,
                              color: Colors.grey[600],
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: product['color'],
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.image_not_supported,
                                  size: 30,
                                  color: Colors.grey[600],
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Image not available',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.favorite_border,
                      size: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Product Details
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    product['title'],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[800],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 4),

                  // Price Row
                  Row(
                    children: [
                      Text(
                        product['price'],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        product['originalPrice'],
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey[600],
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        product['discount'],
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 2),

                  // Discount Applied
                  Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: 12,
                        color: Colors.green,
                      ),
                      SizedBox(width: 2),
                      Text(
                        'Discount applied',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 2),

                  // Special Offer
                  Text(
                    product['offer'],
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.orange[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  SizedBox(height: 2),

                  // Free Delivery
                  Text(
                    product['delivery'],
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey[600],
                    ),
                  ),

                  SizedBox(height: 4),

                  // Rating
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              product['rating'],
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 2),
                            Icon(
                              Icons.star,
                              size: 10,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        product['reviews'],
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
