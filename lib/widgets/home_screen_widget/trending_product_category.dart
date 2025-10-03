import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class SocialMediaCategoryWidget extends StatelessWidget {
  const SocialMediaCategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'For Latest Update Contact With Sonika Bazaar',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSocialMediaCategory(
                icon: Icons.camera_alt,
                iconColor: Colors.white,
                backgroundColor: const Color(0xFFE4405F), // Instagram pink
                title: 'Instagram',
                subtitle: '@sonikabazaar',
                onTap: () {
                  // Add Instagram link logic here
                },
              ),
              _buildSocialMediaCategory(
                icon: Icons.facebook,
                iconColor: Colors.white,
                backgroundColor: const Color(0xFF1877F2), // Facebook blue
                title: 'Facebook',
                subtitle: 'Sonika Bazaar',
                onTap: () {
                  // Add Facebook link logic here
                },
              ),
              _buildSocialMediaCategory(
                icon: Icons.chat,
                iconColor: Colors.white,
                backgroundColor: const Color(0xFF25D366), // WhatsApp green
                title: 'WhatsApp',
                subtitle: 'Chat Now',
                onTap: () {
                  // Add WhatsApp link logic here
                },
              ),
              _buildSocialMediaCategory(
                icon: Icons.play_arrow,
                iconColor: Colors.white,
                backgroundColor: const Color(0xFFFF0000), // YouTube red
                title: 'YouTube',
                subtitle: 'Subscribe',
                onTap: () {
                  // Add YouTube link logic here
                },
              ),
              _buildSocialMediaCategory(
                icon: Icons.send,
                iconColor: Colors.white,
                backgroundColor: const Color(0xFF0088CC), // Telegram blue
                title: 'Telegram',
                subtitle: 'Join Channel',
                onTap: () {
                  // Add Telegram link logic here
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSocialMediaCategory({
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          // Circular container with icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: backgroundColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: backgroundColor.withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 30,
            ),
          ),
          const SizedBox(height: 12),
          // Title and subtitle
          Column(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),

            ],
          ),
        ],
      ),
    );
  }
}