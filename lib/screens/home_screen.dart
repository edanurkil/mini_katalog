import 'package:flutter/material.dart';

import '../data/product_repository.dart';
import '../models/product.dart';
import '../routes/app_routes.dart';
import '../state/cart_service.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/product_card.dart';
import '../widgets/promo_banner.dart';
import 'cart_screen.dart';

/// Ana sayfa. Arama ve kategori seçimi değiştiği için StatefulWidget.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Collection örneği (Map): kategori -> ikon
  static const Map<String, IconData> _categoryIcons = {
    'beauty': Icons.face_retouching_natural,
    'fragrances': Icons.local_florist_outlined,
    'furniture': Icons.chair_outlined,
    'groceries': Icons.local_grocery_store_outlined,
  };

  final ProductRepository _repository = ProductRepository();
  final TextEditingController _searchController = TextEditingController();

  late Future<List<Product>> _productsFuture;
  String _query = ''; // Arama kutusundaki yazı
  String _selectedCategory = 'all'; // Seçili kategori

  @override
  void initState() {
    super.initState();
    _productsFuture = _repository.loadProducts(); // Veriyi bir kere yükle
  }

  @override
  void dispose() {
    _searchController.dispose(); // Bellek sızıntısı olmasın
    super.dispose();
  }

  // ---- Arama + kategori filtresi ----
  List<Product> _filter(List<Product> all) {
    final String q = _query.trim().toLowerCase();
    return all.where((p) {
      final bool matchesCategory =
          _selectedCategory == 'all' || p.category == _selectedCategory;
      final bool matchesQuery =
          q.isEmpty ||
          p.title.toLowerCase().contains(q) ||
          (p.brand ?? '').toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  // ---- Navigasyon ----
  void _openDetail(Product product) {
    // Named route + Route Arguments: ürünü yeni sayfaya taşıyoruz
    Navigator.pushNamed(context, AppRoutes.detail, arguments: product);
  }

  void _openCart() {
    // MaterialPageRoute ile doğrudan sayfa açma (named route'un alternatifi)
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CartScreen()),
    );
  }

  void _addToCart(Product product) {
    CartService.instance.add(product);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.title} added to cart'),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  // ---- Ekran ----
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              // FutureBuilder: veri gelene kadar bekler, sonra ekranı çizer
              child: FutureBuilder<List<Product>>(
                future: _productsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return _buildError();
                  }
                  return _buildContent(snapshot.data ?? []);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 8, 8),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Discover',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 2),
                Text(
                  'Find your perfect product.',
                  style: TextStyle(color: AppTheme.muted),
                ),
              ],
            ),
          ),
          CartIconButton(onPressed: _openCart),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 48, color: AppTheme.muted),
          const SizedBox(height: 8),
          const Text('Products could not be loaded.'),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              setState(() {
                _productsFuture = _repository.loadProducts();
              });
            },
            child: const Text('Try again'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(List<Product> all) {
    // Collection örneği (Set): aynı kategoriyi tekrar etmeden topla
    final Set<String> categories = all.map((p) => p.category).toSet();
    final List<Product> visible = _filter(all);

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchField(),
          const SizedBox(height: 16),
          const PromoBanner(),
          const SizedBox(height: 16),
          _buildCategoryChips(categories),
          const SizedBox(height: 16),
          Text(
            '${visible.length} products',
            style: const TextStyle(color: AppTheme.muted),
          ),
          const SizedBox(height: 8),
          if (visible.isEmpty)
            _buildEmptyResult()
          else
            GridView.builder(
              // Dışarıda zaten SingleChildScrollView kaydırıyor; grid kendi kaydırmasın.
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: visible.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent:
                    220, // Dar ekranda 2, geniş ekranda 3+ sütun
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (context, index) {
                final Product product = visible[index];
                return ProductCard(
                  product: product,
                  onTap: () => _openDetail(product),
                  onAdd: () => _addToCart(product),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      // Her harfte setState: filtre yeniden hesaplanır, ekran yenilenir
      onChanged: (value) => setState(() => _query = value),
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'Search products',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _query.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  _searchController.clear();
                  setState(() => _query = '');
                },
              ),
        filled: true,
        fillColor: AppTheme.surface,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildCategoryChips(Set<String> categories) {
    // List örneği: 'all' + kategoriler
    final List<String> options = ['all', ...categories];

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: options.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final String category = options[index];
          final bool selected = category == _selectedCategory;
          final Color fg = selected ? Colors.white : AppTheme.primary;

          return ChoiceChip(
            avatar: category == 'all'
                ? null
                : Icon(
                    _categoryIcons[category] ?? Icons.category_outlined,
                    size: 18,
                    color: fg,
                  ),
            label: Text(category == 'all' ? 'All' : Product.labelFor(category)),
            labelStyle: TextStyle(color: fg),
            selected: selected,
            showCheckmark: false,
            selectedColor: AppTheme.primary,
            onSelected: (_) => setState(() => _selectedCategory = category),
          );
        },
      ),
    );
  }

  Widget _buildEmptyResult() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.search_off, size: 48, color: AppTheme.muted),
            SizedBox(height: 8),
            Text('No products found', style: TextStyle(color: AppTheme.muted)),
          ],
        ),
      ),
    );
  }
}
