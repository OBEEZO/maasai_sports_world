import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_constants.dart';
import '../../config/api_config.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGray,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: AppColors.primaryRed,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection('Preferences'),
          _buildSwitchTile(
            Icons.notifications_outlined,
            'Push Notifications',
            'Receive order updates and offers',
            _notificationsEnabled,
            (value) => setState(() => _notificationsEnabled = value),
          ),
          const SizedBox(height: 16),

          _buildSection('Legal'),
          _buildListTile(
            Icons.privacy_tip_outlined,
            'Privacy Policy',
            () => _launchUrl('${ApiConfig.websiteUrl}/privacy'),
          ),
          _buildListTile(
            Icons.description_outlined,
            'Terms & Conditions',
            () => _launchUrl('${ApiConfig.websiteUrl}/terms'),
          ),
          _buildListTile(
            Icons.cookie_outlined,
            'Cookie Policy',
            () => _launchUrl('${ApiConfig.websiteUrl}/cookies'),
          ),
          const SizedBox(height: 16),

          _buildSection('Support'),
          _buildListTile(
            Icons.help_outline,
            'Help Center',
            () => _launchUrl('${ApiConfig.websiteUrl}/faq'),
          ),
          _buildListTile(
            Icons.email_outlined,
            'Email Support',
            () => _launchUrl('mailto:${AppConstants.supportEmail}'),
          ),
          _buildListTile(
            Icons.star_outline,
            'Rate the App',
            () => _launchUrl(AppConstants.playStoreUrl),
          ),
          const SizedBox(height: 16),

          _buildSection('Social'),
          _buildListTile(
            Icons.facebook_outlined,
            'Facebook',
            () => _launchUrl(AppConstants.facebookUrl),
          ),
          _buildListTile(
            Icons.camera_alt_outlined,
            'Instagram',
            () => _launchUrl(AppConstants.instagramUrl),
          ),
          _buildListTile(
            Icons.play_circle_outline,
            'YouTube',
            () => _launchUrl(AppConstants.youtubeUrl),
          ),
          const SizedBox(height: 30),

          // Version
          const Center(
            child: Text(
              'Maasai Sports World v${AppConstants.appVersion}',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
        ),
      ),
    );
  }

  Widget _buildSwitchTile(
    IconData icon,
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.primaryRed,
        secondary: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primaryRed.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.primaryRed, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textMuted,
          ),
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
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
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 14,
          color: AppColors.textMuted,
        ),
        onTap: onTap,
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
