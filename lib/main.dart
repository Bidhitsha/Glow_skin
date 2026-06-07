import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const GlowSkinApp());
}

// ─── Theme & Colors ───────────────────────────────────────────────────────────
class GlowColors {
  static const bg = Color(0xFFFFF8F5);
  static const surface = Color(0xFFFFFFFF);
  static const card = Color(0xFFFFFFFF);
  static const blush = Color(0xFFFFB6C1);
  static const rose = Color(0xFFE8919C);
  static const peach = Color(0xFFFFD4C2);
  static const lavender = Color(0xFFE8D5F5);
  static const mint = Color(0xFFD4F0E8);
  static const gold = Color(0xFFD4A853);
  static const text = Color(0xFF2D1B1B);
  static const textMuted = Color(0xFF9E7E7E);
  static const divider = Color(0xFFF0E4E0);
  static const deepRose = Color(0xFFC4606A);
}

// ─── Data Models ─────────────────────────────────────────────────────────────
class SkinProduct {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double originalPrice;
  final String imageUrl;
  final String category;
  final String tag;
  final double rating;
  final int reviews;
  final String highlight;
  final List<String> ingredients;
  final String skinType;
  final bool bestseller;
  final Color cardAccent;

  const SkinProduct({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.originalPrice,
    required this.imageUrl,
    required this.category,
    required this.tag,
    required this.rating,
    required this.reviews,
    required this.highlight,
    required this.ingredients,
    required this.skinType,
    required this.bestseller,
    required this.cardAccent,
  });

  int get discountPercent =>
      ((1 - price / originalPrice) * 100).round();
}

const List<SkinProduct> kSkinProducts = [
  SkinProduct(
    id: '1',
    name: 'Rose Glow Serum',
    brand: 'Glow & Co',
    price: 2499,
    originalPrice: 3299,
    imageUrl: 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=400&q=80',
    category: 'Serum',
    tag: 'BESTSELLER',
    rating: 4.9,
    reviews: 3241,
    highlight: 'Brightens & hydrates in 7 days',
    ingredients: ['Rosehip', 'Vitamin C', 'HA'],
    skinType: 'All Skin Types',
    bestseller: true,
    cardAccent: GlowColors.blush,
  ),
  SkinProduct(
    id: '2',
    name: 'Cloud Skin Moisturizer',
    brand: 'Petal Lab',
    price: 1899,
    originalPrice: 1899,
    imageUrl: 'https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400&q=80',
    category: 'Moisturizer',
    tag: 'NEW',
    rating: 4.7,
    reviews: 1820,
    highlight: 'Feather-light, 72hr hydration',
    ingredients: ['Hyaluronic', 'Ceramides', 'Aloe'],
    skinType: 'Dry & Normal',
    bestseller: false,
    cardAccent: GlowColors.lavender,
  ),
  SkinProduct(
    id: '3',
    name: 'Peach Blur SPF 50',
    brand: 'Soleil',
    price: 2199,
    originalPrice: 2699,
    imageUrl: 'https://images.unsplash.com/photo-1571781926291-c477ebfd024b?w=400&q=80',
    category: 'SPF',
    tag: 'SUMMER',
    rating: 4.8,
    reviews: 5621,
    highlight: 'No white cast. Silky finish.',
    ingredients: ['Zinc Oxide', 'Niacinamide', 'Peach Extract'],
    skinType: 'All Skin Types',
    bestseller: true,
    cardAccent: GlowColors.peach,
  ),
  SkinProduct(
    id: '4',
    name: 'Velvet Lip Oil',
    brand: 'Petal Lab',
    price: 899,
    originalPrice: 1199,
    imageUrl: 'https://images.unsplash.com/photo-1586495777744-4e6232bf4796?w=400&q=80',
    category: 'Lip Care',
    tag: 'VIRAL',
    rating: 4.9,
    reviews: 8901,
    highlight: 'Plumping & nourishing gloss',
    ingredients: ['Castor Oil', 'Vitamin E', 'Rose Hip'],
    skinType: 'For All',
    bestseller: true,
    cardAccent: GlowColors.rose,
  ),
  SkinProduct(
    id: '5',
    name: 'Niacinamide 10% Toner',
    brand: 'Clear Skin',
    price: 1299,
    originalPrice: 1599,
    imageUrl: 'https://images.unsplash.com/photo-1594938298603-c8148c4b4d17?w=400&q=80',
    category: 'Toner',
    tag: 'ACNE',
    rating: 4.6,
    reviews: 2456,
    highlight: 'Minimizes pores & controls oil',
    ingredients: ['Niacinamide', 'Zinc', 'Salicylic'],
    skinType: 'Oily & Combination',
    bestseller: false,
    cardAccent: GlowColors.mint,
  ),
  SkinProduct(
    id: '6',
    name: 'Retinol Night Cream',
    brand: 'Glow & Co',
    price: 3299,
    originalPrice: 3999,
    imageUrl: 'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=400&q=80',
    category: 'Night Cream',
    tag: 'ANTI-AGING',
    rating: 4.7,
    reviews: 1203,
    highlight: 'Wake up with smoother skin',
    ingredients: ['Retinol 0.5%', 'Peptides', 'Squalane'],
    skinType: 'Normal & Dry',
    bestseller: false,
    cardAccent: GlowColors.lavender,
  ),
];

const List<String> kSkinCategories = [
  'All', 'Serum', 'Moisturizer', 'SPF', 'Toner', 'Lip Care', 'Night Cream',
];

// ─── App ──────────────────────────────────────────────────────────────────────
class GlowSkinApp extends StatelessWidget {
  const GlowSkinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Glow & Co',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: GlowColors.bg,
        colorScheme: const ColorScheme.light(
          primary: GlowColors.rose,
          surface: GlowColors.surface,
        ),
        textTheme: GoogleFonts.dmSansTextTheme(),
        useMaterial3: true,
      ),
      home: const GlowHomeScreen(),
    );
  }
}

// ─── Home Screen ──────────────────────────────────────────────────────────────
class GlowHomeScreen extends StatefulWidget {
  const GlowHomeScreen({super.key});

  @override
  State<GlowHomeScreen> createState() => _GlowHomeScreenState();
}

class _GlowHomeScreenState extends State<GlowHomeScreen>
    with SingleTickerProviderStateMixin {
  int _navIndex = 0;
  int _selectedCategory = 0;
  String _searchQuery = '';
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();
  bool _searchFocused = false;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  List<SkinProduct> get _filteredProducts {
    var products = kSkinProducts;
    if (_selectedCategory != 0) {
      products = products
          .where((p) => p.category == kSkinCategories[_selectedCategory])
          .toList();
    }
    if (_searchQuery.isNotEmpty) {
      products = products
          .where((p) =>
              p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.brand.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.category.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
    return products;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GlowColors.bg,
      extendBody: true,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(child: _buildHeroBanner()),
          SliverToBoxAdapter(child: _buildSearchBar()),
          SliverToBoxAdapter(child: _buildCategoryPills()),
          SliverToBoxAdapter(child: _buildBestsellerStrip()),
          SliverToBoxAdapter(child: _buildSectionHeader()),
          _buildProductGrid(),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: GlowColors.bg,
      floating: true,
      pinned: false,
      elevation: 0,
      toolbarHeight: 68,
      flexibleSpace: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
        child: Row(
          children: [
            // Logo
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text(
                      'glow',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: GlowColors.deepRose,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Text(
                      ' & co.',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        color: GlowColors.text,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
                Text(
                  'your skin, your story ✨',
                  style: GoogleFonts.dmSans(
                    fontSize: 10,
                    color: GlowColors.textMuted,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
            const Spacer(),
            _glowIconBtn(Icons.favorite_border_rounded, GlowColors.blush),
            const SizedBox(width: 8),
            _glowIconBtn(Icons.shopping_bag_outlined, GlowColors.lavender, badge: '2'),
          ],
        ),
      ),
    );
  }

  Widget _glowIconBtn(IconData icon, Color bgColor, {String? badge}) {
    return Stack(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: bgColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: GlowColors.deepRose, size: 20),
        ),
        if (badge != null)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              width: 16,
              height: 16,
              decoration: const BoxDecoration(
                color: GlowColors.deepRose,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(badge,
                    style: const TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      height: 200,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFD4D4), Color(0xFFFCE4FF), Color(0xFFFFEDD8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: GlowColors.blush.withOpacity(0.3),
              ),
            ),
          ),
          Positioned(
            right: 40,
            bottom: -30,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: GlowColors.peach.withOpacity(0.4),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: GlowColors.deepRose.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '🌸 Summer Edit 2025',
                    style: GoogleFonts.dmSans(
                      fontSize: 11,
                      color: GlowColors.deepRose,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Your Glow,\nAmplified.',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: GlowColors.text,
                    height: 1.1,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Up to 30% off skincare essentials',
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    color: GlowColors.textMuted,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: GlowColors.deepRose,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Shop Now ✨',
                    style: GoogleFonts.dmSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.1, end: 0);
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: AnimatedContainer(
        duration: 300.ms,
        decoration: BoxDecoration(
          color: GlowColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _searchFocused ? GlowColors.rose : GlowColors.divider,
            width: _searchFocused ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: GlowColors.blush.withOpacity(_searchFocused ? 0.3 : 0.1),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (v) => setState(() => _searchQuery = v),
          onTap: () => setState(() => _searchFocused = true),
          onTapOutside: (_) => setState(() => _searchFocused = false),
          style: GoogleFonts.dmSans(color: GlowColors.text),
          decoration: InputDecoration(
            hintText: '🔍  Search serums, moisturizers...',
            hintStyle: GoogleFonts.dmSans(
              color: GlowColors.textMuted,
              fontSize: 14,
            ),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close_rounded, color: GlowColors.textMuted, size: 18),
                    onPressed: () => setState(() {
                      _searchQuery = '';
                      _searchController.clear();
                    }),
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryPills() {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: kSkinCategories.length,
        itemBuilder: (context, i) {
          final selected = _selectedCategory == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = i),
            child: AnimatedContainer(
              duration: 250.ms,
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                gradient: selected
                    ? const LinearGradient(
                        colors: [GlowColors.blush, GlowColors.rose],
                      )
                    : null,
                color: selected ? null : GlowColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected ? Colors.transparent : GlowColors.divider,
                ),
                boxShadow: selected
                    ? [BoxShadow(color: GlowColors.rose.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))]
                    : [],
              ),
              child: Text(
                kSkinCategories[i],
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : GlowColors.textMuted,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBestsellerStrip() {
    final bestsellers = kSkinProducts.where((p) => p.bestseller).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFFFFD4D4), Color(0xFFFCE4FF)]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '⭐ Bestsellers',
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: GlowColors.deepRose,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'See all →',
                style: GoogleFonts.dmSans(fontSize: 13, color: GlowColors.deepRose, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: bestsellers.length,
            itemBuilder: (context, i) {
              final p = bestsellers[i];
              return Container(
                width: 260,
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: p.cardAccent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: p.cardAccent.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 70,
                        height: 70,
                        child: Image.network(
                          p.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: p.cardAccent.withOpacity(0.2),
                            child: Icon(Icons.spa, color: p.cardAccent, size: 30),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            p.name,
                            style: GoogleFonts.dmSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: GlowColors.text,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            p.highlight,
                            style: GoogleFonts.dmSans(fontSize: 10, color: GlowColors.textMuted),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'NPR ${p.price}',
                            style: GoogleFonts.dmSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: GlowColors.deepRose,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate(delay: (i * 100).ms).fadeIn().slideX(begin: 0.2, end: 0);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        children: [
          Text(
            'All Products',
            style: GoogleFonts.playfairDisplay(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: GlowColors.text,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: GlowColors.blush.withOpacity(0.3),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '${_filteredProducts.length}',
              style: GoogleFonts.dmSans(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: GlowColors.deepRose,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    final products = _filteredProducts;
    if (products.isEmpty) {
      return SliverToBoxAdapter(
        child: SizedBox(
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('🌸', style: const TextStyle(fontSize: 40)),
                const SizedBox(height: 12),
                Text('No products found', style: GoogleFonts.dmSans(color: GlowColors.textMuted)),
              ],
            ),
          ),
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, i) => SkinCard(product: products[i], index: i),
          childCount: products.length,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.60,
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      (Icons.home_rounded, Icons.home_outlined, 'Home', '🏡'),
      (Icons.explore_rounded, Icons.explore_outlined, 'Explore', '✨'),
      (Icons.shopping_bag_rounded, Icons.shopping_bag_outlined, 'Bag', '🛍'),
      (Icons.person_rounded, Icons.person_outlined, 'Me', '💁'),
    ];
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: GlowColors.surface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: GlowColors.blush.withOpacity(0.3),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          final selected = _navIndex == i;
          return GestureDetector(
            onTap: () => setState(() => _navIndex = i),
            child: AnimatedContainer(
              duration: 250.ms,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                gradient: selected
                    ? const LinearGradient(
                        colors: [Color(0xFFFFD4D4), Color(0xFFFCE4FF)],
                      )
                    : null,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  selected
                      ? Text(items[i].$4, style: const TextStyle(fontSize: 20))
                      : Icon(items[i].$2, color: GlowColors.textMuted, size: 22),
                  if (selected)
                    Text(
                      items[i].$3,
                      style: GoogleFonts.dmSans(
                        fontSize: 10,
                        color: GlowColors.deepRose,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─── Skin Card ────────────────────────────────────────────────────────────────
class SkinCard extends StatefulWidget {
  final SkinProduct product;
  final int index;
  const SkinCard({super.key, required this.product, required this.index});

  @override
  State<SkinCard> createState() => _SkinCardState();
}

class _SkinCardState extends State<SkinCard> with SingleTickerProviderStateMixin {
  bool _wishlisted = false;
  bool _addedToCart = false;
  late AnimationController _heartController;

  @override
  void initState() {
    super.initState();
    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _heartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: GlowColors.card,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: p.cardAccent.withOpacity(0.2),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image section
            Expanded(
              flex: 5,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                    child: Container(
                      width: double.infinity,
                      color: p.cardAccent.withOpacity(0.1),
                      child: Image.network(
                        p.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: p.cardAccent.withOpacity(0.15),
                          child: Center(
                            child: Icon(Icons.spa_rounded, color: p.cardAccent, size: 48),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Subtle gradient at bottom of image
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    height: 40,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.white.withOpacity(0.8)],
                        ),
                      ),
                    ),
                  ),
                  // Tag
                  Positioned(
                    top: 10,
                    left: 10,
                    child: _buildTag(p.tag, p.cardAccent),
                  ),
                  // Wishlist
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        setState(() => _wishlisted = !_wishlisted);
                        if (_wishlisted) {
                          _heartController.forward(from: 0);
                        }
                      },
                      child: AnimatedContainer(
                        duration: 200.ms,
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: _wishlisted
                              ? const Color(0xFFFFB6C1).withOpacity(0.8)
                              : Colors.white.withOpacity(0.85),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: Icon(
                          _wishlisted ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          size: 16,
                          color: _wishlisted ? GlowColors.deepRose : GlowColors.textMuted,
                        ),
                      ),
                    ).animate(target: _wishlisted ? 1 : 0).scale(
                          begin: const Offset(1, 1),
                          end: const Offset(1.2, 1.2),
                          duration: 150.ms,
                        ),
                  ),
                ],
              ),
            ),
            // Info section
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.brand,
                      style: GoogleFonts.dmSans(
                        fontSize: 10,
                        color: GlowColors.textMuted,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      p.name,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: GlowColors.text,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Highlight
                    Text(
                      p.highlight,
                      style: GoogleFonts.dmSans(
                        fontSize: 10,
                        color: GlowColors.textMuted,
                        fontStyle: FontStyle.italic,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Rating
                    Row(
                      children: [
                        ...List.generate(5, (i) => Icon(
                          i < p.rating.floor() ? Icons.star_rounded : Icons.star_outline_rounded,
                          size: 10,
                          color: const Color(0xFFFFB300),
                        )),
                        const SizedBox(width: 4),
                        Text('(${p.reviews})', style: GoogleFonts.dmSans(fontSize: 9, color: GlowColors.textMuted)),
                      ],
                    ),
                    const Spacer(),
                    // Price row
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (p.discountPercent > 0)
                                Text(
                                  'NPR ${p.originalPrice.toInt()}',
                                  style: GoogleFonts.dmSans(
                                    fontSize: 10,
                                    color: GlowColors.textMuted,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                              Text(
                                'NPR ${p.price.toInt()}',
                                style: GoogleFonts.dmSans(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: GlowColors.deepRose,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Add to cart button
                    GestureDetector(
                      onTap: () {
                        setState(() => _addedToCart = !_addedToCart);
                      },
                      child: AnimatedContainer(
                        duration: 300.ms,
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          gradient: _addedToCart
                              ? const LinearGradient(colors: [Color(0xFF4CAF50), Color(0xFF66BB6A)])
                              : LinearGradient(
                                  colors: [p.cardAccent, GlowColors.rose],
                                ),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: (_addedToCart ? Colors.green : p.cardAccent).withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            _addedToCart ? '✓ Added!' : '+ Add to Bag',
                            style: GoogleFonts.dmSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ).animate(delay: (widget.index * 80).ms).fadeIn(duration: 500.ms).slideY(begin: 0.3, end: 0),
    );
  }

  Widget _buildTag(String tag, Color accent) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [BoxShadow(color: accent.withOpacity(0.2), blurRadius: 6)],
      ),
      child: Text(
        tag,
        style: GoogleFonts.dmSans(
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
          color: GlowColors.deepRose,
        ),
      ),
    );
  }
}
