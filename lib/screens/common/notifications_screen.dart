import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../widgets/empty_widget.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: AppColors.primaryRed,
        foregroundColor: Colors.white,
      ),
      body: const EmptyWidget(
        icon: Icons.notifications_none,
        title: 'No Notifications',
        message: 'You will receive notifications here',
      ),
    );
  }
}