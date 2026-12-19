import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/product_provider.dart';
import '../shop/category_products_screen.dart';

class SportsScreen extends StatefulWidget {
  const SportsScreen({super.key});

  @override
  State<SportsScreen> createState() => _SportsScreenState();
}

class _SportsScreenState extends State<SportsScreen> {
  final List<Map<String, dynamic>> _defaultSports = [
    {
      'name': 'Football',
      'icon': Icons.sports_soccer,
      'slug': 'football',
      'color': AppColors.footballGreen,
      'description': 'Football-inspired wristbands',
    },
    {
      'name': 'Rugby',
      'icon': Icons.sports_rugby,
      'slug': 'rugby',
      'color': AppColors.rugbyBrown,
      'description': 'Rugby collection',
    },
    {
      'name': 'Running',
      'icon': Icons.directions_run,
      'slug': 'running',
      'color': AppColors.runningBlue,
      'description': 'Running accessories',
    },
    {
      'name': 'Cricket',
      'icon': Icons.sports_cricket,
      'slug': 'cricket',
      'color': AppColors.cricketYellow,
      'description': 'Cricket gear',
    },
    {
      'name': 'Basketball',
      'icon': Icons.sports_basketball,
      'slug': 'basketball',
      'color': AppColors.basketballOrange,
      'description': 'Basketball collection',
    },
    {
      'name': 'Tennis',
      'icon': Icons.sports_tennis,
      'slug': 'tennis',
      'color': AppColors.tennisPurple,
      'description': 'Tennis accessories',
    },
    {
      'name': 'Athletics',
      'icon': Icons.fitness_center,
      'slug': 'athletics',
      'color': AppColors.primaryRed,
      'description': 'Athletics gear',
    },
    {
      'name': 'Cycling',
      'icon': Icons.directions_bike,
      'slug': 'cycling',
      'color': AppColors.info,
      'description': 'Cycling accessories',
    },
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().loadSports();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGray,
      appBar: AppBar(
        title: const Text('Sports'),
        backgroundColor: AppColors.primaryRed,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          final sports =
              provider.sports.isNotEmpty ? provider.sports : _defaultSports;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.95,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: sports.length,
            itemBuilder: (context, index) {
              final sport = sports[index];

              // ✅ Safe color: always resolve by slug (API doesn't send colors)
              final color = _getColorForSport(sport['slug']?.toString() ?? '');

              // ✅ Safe icon: handle both IconData (from _defaultSports)
              //    and String (from API, e.g. 'sports_soccer')
              final IconData icon = sport['icon'] is IconData
                  ? sport['icon'] as IconData
                  : _getIconForSport(sport['slug']?.toString() ?? '');

              final String name = (sport['name'] ?? 'Sport').toString();
              final String slug = (sport['slug'] ?? '').toString();
              final String description =
                  (sport['description'] ?? 'Shop now').toString();

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategoryProductsScreen(
                        title: name,
                        sportSlug: slug,
                      ),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, size: 36, color: color),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          description,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textMuted,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Shop',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: color,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Color _getColorForSport(String slug) {
    switch (slug.toLowerCase()) {
      case 'football':
        return AppColors.footballGreen;
      case 'rugby':
        return AppColors.rugbyBrown;
      case 'running':
        return AppColors.runningBlue;
      case 'cricket':
        return AppColors.cricketYellow;
      case 'basketball':
        return AppColors.basketballOrange;
      case 'tennis':
        return AppColors.tennisPurple;
      case 'athletics':
        return AppColors.primaryRed;
      case 'cycling':
        return AppColors.info;
      default:
        return AppColors.primaryRed;
    }
  }

  IconData _getIconForSport(String slug) {
    switch (slug.toLowerCase()) {
      case 'football':
        return Icons.sports_soccer;
      case 'rugby':
        return Icons.sports_rugby;
      case 'running':
        return Icons.directions_run;
      case 'cricket':
        return Icons.sports_cricket;
      case 'basketball':
        return Icons.sports_basketball;
      case 'tennis':
        return Icons.sports_tennis;
      case 'athletics':
        return Icons.fitness_center;
      case 'cycling':
        return Icons.directions_bike;
      default:
        return Icons.sports;
    }
  }
}
