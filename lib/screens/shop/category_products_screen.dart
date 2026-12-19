import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../widgets/product_card.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/empty_widget.dart';
import '../product/product_detail_screen.dart';

class CategoryProductsScreen extends StatefulWidget {
  final String title;
  final String? categorySlug;
  final String? sportSlug;
  final String? collectionSlug;

  const CategoryProductsScreen({
    super.key,
    required this.title,
    this.categorySlug,
    this.sportSlug,
    this.collectionSlug,
  });

  @override
  State<CategoryProductsScreen> createState() => _CategoryProductsScreenState();
}

class _CategoryProductsScreenState extends State<CategoryProductsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadProducts();
    });
  }

  void _loadProducts() {
    context.read<ProductProvider>().loadProducts(
          refresh: true,
          category: widget.categorySlug,
          sport: widget.sportSlug,
          collection: widget.collectionSlug,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGray,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: AppColors.primaryRed,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          if (provider.isLoadingProducts && provider.products.isEmpty) {
            return const LoadingWidget();
          }

          if (provider.products.isEmpty) {
            return const EmptyWidget(
              icon: Icons.inventory_2_outlined,
              title: 'No products found',
              message: 'Check back soon for new arrivals',
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.62,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: provider.products.length,
            itemBuilder: (context, index) {
              final product = provider.products[index];
              final wishlist = context.watch<WishlistProvider>();

              return ProductCard(
                product: product,
                isInWishlist: wishlist.isInWishlist(product.id),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailScreen(
                        productId: product.id,
                      ),
                    ),
                  );
                },
                onWishlistTap: () async {
                  await context
                      .read<WishlistProvider>()
                      .toggleWishlist(product.id);
                },
                onAddToCart: () async {
                  final success =
                      await context.read<CartProvider>().addToCart(
                            productId: product.id,
                          );
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        success ? 'Added to cart!' : 'Failed to add to cart',
                      ),
                      backgroundColor:
                          success ? AppColors.success : AppColors.danger,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}