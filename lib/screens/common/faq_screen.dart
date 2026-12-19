import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  final List<Map<String, String>> _faqs = const [
    {
      'q': 'How long does shipping take?',
      'a': 'We offer standard shipping (5-10 business days) and express '
          'shipping (2-4 business days). All orders are processed within '
          '1-2 business days.',
    },
    {
      'q': 'Do you ship internationally?',
      'a': 'Yes! We ship to customers worldwide. International shipping '
          'rates are calculated at checkout based on your location.',
    },
    {
      'q': 'Are your products authentic Maasai crafts?',
      'a': 'Yes! All our products are handcrafted by Maasai artisans in '
          'Kenya using traditional techniques passed down through '
          'generations.',
    },
    {
      'q': 'What payment methods do you accept?',
      'a': 'We accept PayPal and credit/debit card payments through PayPal. '
          'No PayPal account is required for card payments.',
    },
    {
      'q': 'What is your return policy?',
      'a': 'We offer a 30-day return policy. Items must be unused and in '
          'original condition. Contact our support team to initiate a '
          'return.',
    },
    {
      'q': 'Can I customize a product?',
      'a': 'Yes! We offer customization services for bulk orders. Contact '
          'our team to discuss custom designs and colors.',
    },
    {
      'q': 'Are your products sustainably made?',
      'a': 'Yes! We work directly with artisan communities, ensuring fair '
          'wages, safe working conditions, and sustainable practices.',
    },
    {
      'q': 'How can I track my order?',
      'a': 'Once your order ships, you will receive a tracking number via '
          'email. You can also view your order status in the My Orders '
          'section of the app.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGray,
      appBar: AppBar(
        title: const Text('FAQs'),
        backgroundColor: AppColors.primaryRed,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _faqs.length,
        itemBuilder: (context, index) {
          return _buildFAQCard(_faqs[index]);
        },
      ),
    );
  }

  Widget _buildFAQCard(Map<String, String> faq) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          iconColor: AppColors.primaryRed,
          collapsedIconColor: AppColors.primaryRed,
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          title: Text(
            faq['q'] ?? '',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          children: [
            Text(
              faq['a'] ?? '',
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textMuted,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}