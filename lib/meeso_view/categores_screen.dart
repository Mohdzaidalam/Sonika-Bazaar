import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:rechargeapp/meeso_view/dashboard/my_bottom_navigation_bar.dart';
import 'package:rechargeapp/meeso_view/product_detail_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String selectedCategory = 'Popular';

  // Define category data
  final Map<String, Map<String, dynamic>> categoryData = {
    'Popular': {
      'title': 'Featured On Sonika Bazaar',
      'items': [
        {
          'name': 'Kurtis\n& Dress Material',
          'image': 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=200&h=200&fit=crop'
        },
        {
          'name': 'Sarees',
          'image': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?w=200&h=200&fit=crop'
        },
        {
          'name': 'Westernwear',
          'image': 'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=200&h=200&fit=crop'
        },
        {
          'name': 'Jewellery',
          'image': 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=200&h=200&fit=crop'
        },
        {
          'name': 'Men Fashion',
          'image': 'https://images.unsplash.com/photo-1490578474895-699cd4e2cf59?w=200&h=200&fit=crop'
        },
        {
          'name': 'Kids',
          'image': 'https://images.unsplash.com/photo-1503944168334-0d33b8235067?w=200&h=200&fit=crop'
        },
        {
          'name': 'Footwear',
          'image': 'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?w=200&h=200&fit=crop'
        },
        {
          'name': 'Beauty &\nPersonal Care',
          'image': 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=200&h=200&fit=crop'
        },
        {
          'name': 'Accessories',
          'image': 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=200&h=200&fit=crop'
        },
      ]
    },
    'Kurti, Saree & Lehenga': {
      'title': 'Traditional Wear',
      'items': [
        {
          'name': 'Cotton Kurtis',
          'image': 'https://images.jdmagicbox.com/quickquotes/images_main/-aziqyv0h.jpg'
        },
        {
          'name': 'Silk Sarees',
          'image': 'https://lajreedesigner.com/cdn/shop/files/KP-Aayna-5055_1_900x1350_crop_center@2x.jpg?v=1748511729'
        },
        {
          'name': 'Designer Lehengas',
          'image': 'https://getethnic.com/wp-content/uploads/2021/12/Yellow-Bridal-lehenga-6-1.jpg'
        },
        {
          'name': 'Palazzo Sets',
          'image': 'https://5.imimg.com/data5/SELLER/Default/2020/9/UD/AF/BU/93048433/whatsapp-image-2020-09-18-at-10-46-14-1-.jpeg'
        },
        {
          'name': 'Anarkali Suits',
          'image': 'https://images.wholesalesalwar.com/2022y/January/29449/Firozi-Art-Silk-Wedding-Wear-Embroidery-Work-Anarkali-Suit-AANAYA133-3301.jpg'
        },
        {
          'name': 'Sharara Sets',
          'image': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?w=200&h=200&fit=crop'
        },
      ]
    },
    'Women Western': {
      'title': 'Western Collection',
      'items': [
        {
          'name': 'Tops & Tees',
          'image': 'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=200&h=200&fit=crop'
        },
        {
          'name': 'Jeans & Pants',
          'image': 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=200&h=200&fit=crop'
        },
        {
          'name': 'Dresses',
          'image': 'https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=200&h=200&fit=crop'
        },
        {
          'name': 'Skirts',
          'image': 'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=200&h=200&fit=crop'
        },
        {
          'name': 'Blazers',
          'image': 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=200&h=200&fit=crop'
        },
        {
          'name': 'Jumpsuits',
          'image': 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=200&h=200&fit=crop'
        },
      ]
    },
    'Lingerie': {
      'title': 'Intimate Wear',
      'items': [
        {
          'name': 'Bras',
          'image': 'https://images-cdn.ubuy.co.in/634d23d9abc486750b77fc05-womens-yoga-gym-suit-tights-sportswear.jpg'
        },
        {
          'name': 'Panties',
          'image': 'https://m.media-amazon.com/images/I/61LdHOtgkfL._AC_UL1500_.jpg'
        },
        {
          'name': 'Nightwear',
          'image': 'https://www.hancockfashion.com/cdn/shop/products/1a0c03f0-2675-4ee5-a18e-c5983294c99a1650629498521-Hancock-Men-Maroon--White-Striped-Night-suit-541165062949781-1_1024x1024.jpg?v=1734413279'
        },
        {
          'name': 'Shapewear',
          'image': 'https://media.istockphoto.com/id/2101619750/photo/curvy-black-woman-putting-hands-on-waist.jpg?s=612x612&w=0&k=20&c=3J3HezvcXl17FQRHixTTt7oC5vkL4T7vPeTs-ciIUqM='
        },
      ]
    },
    'Men': {
      'title': 'Men\'s Fashion',
      'items': [
        {
          'name': 'Shirts',
          'image': 'https://images.unsplash.com/photo-1489987707025-afc232f7ea0f?w=200&h=200&fit=crop'
        },
        {
          'name': 'T-Shirts',
          'image': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=200&h=200&fit=crop'
        },
        {
          'name': 'Jeans',
          'image': 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=200&h=200&fit=crop'
        },
        {
          'name': 'Formal Wear',
          'image': 'https://images.unsplash.com/photo-1617127365659-c47fa864d8bc?w=200&h=200&fit=crop'
        },
        {
          'name': 'Ethnic Wear',
          'image': 'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=200&h=200&fit=crop'
        },
        {
          'name': 'Accessories',
          'image': 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=200&h=200&fit=crop'
        },
      ]
    },
    'Kids & Toys': {
      'title': 'Kids Collection',
      'items': [
        {
          'name': 'Boys Clothing',
          'image': 'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=200&h=200&fit=crop'
        },
        {
          'name': 'Girls Clothing',
          'image': 'https://images.unsplash.com/photo-1518831959646-742c3a14ebf7?w=200&h=200&fit=crop'
        },
        {
          'name': 'Toys',
          'image': 'https://images.unsplash.com/photo-1558060370-d644479cb6f7?w=200&h=200&fit=crop'
        },
        {
          'name': 'Baby Care',
          'image': 'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=200&h=200&fit=crop'
        },
        {
          'name': 'School Supplies',
          'image': 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=200&h=200&fit=crop'
        },
        {
          'name': 'Sports & Games',
          'image': 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=200&h=200&fit=crop'
        },
      ]
    }
    };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'CATEGORIES',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

      ),
      body: Row(
        children: [
          // Left sidebar
          Container(
            width: 120,
            color: Colors.grey[100],
            child: ListView(
              children: [
                _buildSidebarItem(
                  icon: Icons.star,
                  label: 'Popular',
                  isSelected: selectedCategory == 'Popular',
                  onTap: () => _onCategorySelected('Popular'),
                ),
                _buildSidebarItem(
                  icon: Icons.shopping_bag,
                  label: 'Kurti, Saree & Lehenga',
                  isSelected: selectedCategory == 'Kurti, Saree & Lehenga',
                  onTap: () => _onCategorySelected('Kurti, Saree & Lehenga'),
                ),
                _buildSidebarItem(
                  icon: Icons.woman,
                  label: 'Women Western',
                  isSelected: selectedCategory == 'Women Western',
                  onTap: () => _onCategorySelected('Women Western'),
                ),
                _buildSidebarItem(
                  icon: Icons.favorite,
                  label: 'Lingerie',
                  isSelected: selectedCategory == 'Lingerie',
                  onTap: () => _onCategorySelected('Lingerie'),
                ),
                _buildSidebarItem(
                  icon: Icons.person,
                  label: 'Men',
                  isSelected: selectedCategory == 'Men',
                  onTap: () => _onCategorySelected('Men'),
                ),
                _buildSidebarItem(
                  icon: Icons.toys,
                  label: 'Kids & Toys',
                  isSelected: selectedCategory == 'Kids & Toys',
                  onTap: () => _onCategorySelected('Kids & Toys'),
                ),
                _buildSidebarItem(
                  icon: Icons.home,
                  label: 'Home',
                  isSelected: selectedCategory == 'Home',
                  onTap: () => Get.to(MyBottomNavigationBar()),
                ),
              ],
            ),
          ),
          // Main content area
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  selectedCategory.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  categoryData[selectedCategory]?['title'] ?? 'Category',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 16),
                _buildCategoryGrid(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  Widget _buildSidebarItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: isSelected ? Colors.white : Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.pinkAccent : Colors.grey,
                size: 24,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? Colors.pinkAccent : Colors.grey[600],
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryGrid() {
    final categories = categoryData[selectedCategory]?['items'] ?? [];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.6,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return GestureDetector(
          onTap: () {
            // Handle category item tap
          Get.to(ProductDetailScreen());
          },
          child: Column(
            children: [
              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.network(
                    category['image'] as String,
                    fit: BoxFit.cover,
                    width: 60,
                    height: 60,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.image_not_supported,
                        color: Colors.grey[600],
                        size: 30,
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  category['name'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}