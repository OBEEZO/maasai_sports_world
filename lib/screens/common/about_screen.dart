import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_constants.dart';
import '../../config/api_config.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('About Us'),
        backgroundColor: AppColors.primaryRed,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Logo
          Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primaryRed.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.sports_soccer,
                size: 60,
                color: AppColors.primaryRed,
              ),
            ),
          ),
          const SizedBox(height: 20),

          const Center(
            child: Text(
              'MAASAI SPORTS WORLD',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 6),
          const Center(
            child: Text(
              'Handcrafted Sports Accessories from Kenya',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textMuted,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const SizedBox(height: 30),

          _buildSection(
            'Our Story',
            'MAASAI SPORTS WORLD was born from a deep love for sports and a '
                'profound respect for Maasai craftsmanship. Every product is '
                'handcrafted by Maasai artisans in Kenya, using traditional '
                'techniques passed down through generations. Each piece tells '
                'a story of heritage, passion, and the beautiful game.',
          ),
          const SizedBox(height: 20),

          _buildSection(
            'Our Mission',
            'To bring authentic African craftsmanship to sports fans around '
                'the world, celebrating the beautiful game while supporting '
                'artisan communities in Kenya.',
          ),
          const SizedBox(height: 20),

          _buildSection(
            'Our Values',
            '• Authentic Craftsmanship\n'
                '• Fair Trade & Ethical Practices\n'
                '• Cultural Preservation\n'
                '• Sustainable Production\n'
                '• Customer Satisfaction',
          ),
          const SizedBox(height: 30),

          // Contact
          const Text(
            'Contact Us',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 12),
          _buildContactTile(
            Icons.email_outlined,
            'Email',
            AppConstants.supportEmail,
            'mailto:${AppConstants.supportEmail}',
          ),
          _buildContactTile(
            Icons.phone_outlined,
            'Phone',
            AppConstants.supportPhone,
            'tel:${AppConstants.supportPhone}',
          ),
          _buildContactTile(
            Icons.public,
            'Website',
            'maasaisportsworld.com',
            ApiConfig.websiteUrl,
          ),
          const SizedBox(height: 30),

          // Version
          const Center(
            child: Text(
              'Version ${AppConstants.appVersion}',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textMuted,
            height: 1.7,
          ),
        ),
      ],
    );
  }

  Widget _buildContactTile(
    IconData icon,
    String label,
    String value,
    String url,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primaryRed.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.primaryRed, size: 20),
        ),
        title: Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textMuted,
          ),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textDark,
          ),
        ),
        onTap: () async {
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          }
        },
      ),
    );
  }
}
