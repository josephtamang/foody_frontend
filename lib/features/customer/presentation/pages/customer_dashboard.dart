import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/utils/constants.dart';
import '../../../../core/widgets/app_navigation_bar.dart';
import '../../../customer/presentation/pages/customer_cart_page.dart';
import '../../../customer/presentation/pages/customer_orders_page.dart';
import '../../../customer/presentation/pages/customer_announcements_page.dart';
import '../../../customer/presentation/pages/customer_profile_page.dart';
import '../../../customer/presentation/pages/product_detail_page.dart';

class CustomerDashboard extends StatefulWidget {
  const CustomerDashboard({Key? key}) : super(key: key);

  @override
  State<CustomerDashboard> createState() => _CustomerDashboardState();
}

class _CustomerDashboardState extends State<CustomerDashboard> {
  int _selectedIndex = 0;
  List<dynamic> _products = [];
  List<dynamic> _categories = [];
  bool _isLoading = true;
  String _selectedCategory = 'All';
  String _selectedFilter = 'All Items';
  bool _vegOnly = false;
  String _searchQuery = '';

  // Pages for navigation
  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Widget _getCurrentPage() {
    switch (_selectedIndex) {
      case 0:
        return _buildDashboardContent();
      case 1:
        return const CustomerCartPage();
      case 2:
        return const CustomerOrdersPage();
      case 3:
        return const CustomerAnnouncementsPage();
      case 4:
        return const CustomerProfilePage();
      default:
        return _buildDashboardContent();
    }
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      // Load products and categories
      final productsResponse = await http.get(
        Uri.parse('${AppConstants.baseUrl}/products'),
      );
      final categoriesResponse = await http.get(
        Uri.parse('${AppConstants.baseUrl}/categories'),
      );

      if (productsResponse.statusCode == 200 && categoriesResponse.statusCode == 200) {
        final productsData = json.decode(productsResponse.body);
        final categoriesData = json.decode(categoriesResponse.body);
        
        setState(() {
          _products = productsData['products'] ?? [];
          _categories = categoriesData['categories'] ?? [];
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error loading data: $e');
      setState(() => _isLoading = false);
    }
  }

  List<dynamic> get _filteredProducts {
    var filtered = _products.where((product) {
      // Category filter
      if (_selectedCategory != 'All') {
        final categoryName = product['category'] is Map 
            ? product['category']['name'] 
            : '';
        if (categoryName != _selectedCategory) return false;
      }

      // Special filters
      if (_selectedFilter == 'Hot Deals' && !(product['isHotDeal'] ?? false)) return false;
      if (_selectedFilter == 'Featured' && !(product['isFeatured'] ?? false)) return false;
      if (_selectedFilter == "Today's Special" && !(product['isDailySpecial'] ?? false)) return false;
      if (_selectedFilter == "Chef's Special" && !(product['isChefSpecial'] ?? false)) return false;
      if (_selectedFilter == 'On Offer' && (product['discountType'] == 'none' || product['discountType'] == null)) return false;

      // Veg filter
      if (_vegOnly && !(product['isVeg'] ?? false)) return false;

      // Search filter
      if (_searchQuery.isNotEmpty) {
        final name = (product['name'] ?? '').toString().toLowerCase();
        final description = (product['description'] ?? '').toString().toLowerCase();
        final query = _searchQuery.toLowerCase();
        if (!name.contains(query) && !description.contains(query)) return false;
      }

      return true;
    }).toList();

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: _getCurrentPage(),
      bottomNavigationBar: AppNavigationBar(
        items: [
          NavigationItem(
            label: 'Dashboard',
            icon: Icons.home,
            route: '/customer-dashboard',
          ),
          NavigationItem(
            label: 'Cart',
            icon: Icons.shopping_cart,
            route: '/customer-cart',
          ),
          NavigationItem(
            label: 'Orders',
            icon: Icons.receipt_long,
            route: '/customer-orders',
          ),
          NavigationItem(
            label: 'Announcements',
            icon: Icons.campaign,
            route: '/customer-announcements',
          ),
          NavigationItem(
            label: 'Profile',
            icon: Icons.person,
            route: '/customer-profile',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }

  Widget _buildDashboardContent() {
    return Column(
      children: [
        _buildHeader(),
        _buildSearchBar(),
        Expanded(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: _loadData,
                  color: const Color(0xFF7B3F3F),
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: _buildCategoryFilters(),
                      ),
                      SliverToBoxAdapter(
                        child: _buildSpecialFilters(),
                      ),
                      SliverToBoxAdapter(
                        child: _buildVegFilter(),
                      ),
                      SliverGrid(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final products = _filteredProducts;
                            if (index >= products.length) {
                              return null;
                            }
                            return _buildProductCard(products[index]);
                          },
                          childCount: _filteredProducts.length,
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
      decoration: const BoxDecoration(
        color: Color(0xFF7B3F3F),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Explore Our Menu',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Explore our delicious offerings and add your favorites to the cart',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: 'Search dishes...',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: theme.colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryFilters() {
    final theme = Theme.of(context);
    final categories = ['All', ..._categories.map((c) => c['name'] ?? '').toList()];
    
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = _selectedCategory == category;
          
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                setState(() => _selectedCategory = category);
              },
              selectedColor: const Color(0xFF7B3F3F),
              labelStyle: TextStyle(
                color: isSelected
                    ? Colors.white
                    : (theme.textTheme.bodyMedium?.color ?? Colors.black87),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSpecialFilters() {
    final theme = Theme.of(context);
    final filters = [
      'All Items',
      'Hot Deals',
      'Featured',
      "Today's Special",
      "Chef's Special",
      'On Offer',
    ];
    
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = _selectedFilter == filter;
          
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (selected) {
                setState(() => _selectedFilter = filter);
              },
              selectedColor: const Color(0xFFB56A5C),
              labelStyle: TextStyle(
                color: isSelected
                    ? Colors.white
                    : (theme.textTheme.bodyMedium?.color ?? Colors.black87),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildVegFilter() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Checkbox(
            value: _vegOnly,
            onChanged: (value) => setState(() => _vegOnly = value ?? false),
            activeColor: Colors.green,
          ),
          const Text('Veg Only'),
          const Spacer(),
          DropdownButton<String>(
            value: 'Default',
            items: const [
              DropdownMenuItem(value: 'Default', child: Text('Default')),
              DropdownMenuItem(value: 'Price: Low to High', child: Text('Price: Low to High')),
              DropdownMenuItem(value: 'Price: High to Low', child: Text('Price: High to Low')),
              DropdownMenuItem(value: 'Rating', child: Text('Rating')),
            ],
            onChanged: (value) {
              // TODO: Implement sorting
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    final products = _filteredProducts;

    if (products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant_menu, size: 80, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            Text(
              'No products found',
              style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return _buildProductCard(products[index]);
      },
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    final theme = Theme.of(context);
    final onSurface = theme.colorScheme.onSurface;
    final mutedText = onSurface.withOpacity(0.72);
    final name = product['name'] ?? '';
    final description = product['description'] ?? '';
    final categoryName = product['category'] is Map 
        ? product['category']['name'] ?? ''
        : '';
    final price = (product['price'] ?? 0).toDouble();
    final finalPrice = (product['finalPrice'] ?? price).toDouble();
    final rating = (product['rating'] ?? 0).toDouble();
    final numReviews = product['numReviews'] ?? 0;
    final image = product['image'] ?? '';
    final isVeg = product['isVeg'] ?? false;
    final isFeatured = product['isFeatured'] ?? false;
    final isHotDeal = product['isHotDeal'] ?? false;
    final isDailySpecial = product['isDailySpecial'] ?? false;
    final isChefSpecial = product['isChefSpecial'] ?? false;
    final hasDiscount = finalPrice < price;
    final discountPercent = hasDiscount 
        ? ((price - finalPrice) / price * 100).round() 
        : 0;

    return Card(
      elevation: 2,
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailPage(product: product),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with badges
            Stack(
              children: [
                Container(
                  height: 110,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    color: theme.colorScheme.surface.withOpacity(0.7),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: image.isNotEmpty
                        ? Image.network(
                            '${AppConstants.imageBaseUrl}$image',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return _buildPlaceholderImage();
                            },
                          )
                        : _buildPlaceholderImage(),
                  ),
                ),
                // Veg/Non-veg indicator
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: isVeg ? Colors.green : Colors.red,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.circle,
                      size: 8,
                      color: isVeg ? Colors.green : Colors.red,
                    ),
                  ),
                ),
                // Discount badge
                if (hasDiscount)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$discountPercent% OFF',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            // Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Name (Always visible)
                    Text(
                      name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: onSurface,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    // Category
                    Text(
                      categoryName,
                      style: TextStyle(
                        fontSize: 10,
                        color: mutedText,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    // Rating and Reviews
                    Row(
                      children: [
                        const Icon(Icons.star, size: 11, color: Color(0xFFFFC107)),
                        const SizedBox(width: 2),
                        Flexible(
                          child: Text(
                            '${rating.toStringAsFixed(1)}',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: onSurface,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Price and Add button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 60,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (hasDiscount)
                                Text(
                                  'Rs ${price.toStringAsFixed(0)}',
                                  style: TextStyle(
                                    fontSize: 9,
                                    decoration: TextDecoration.lineThrough,
                                    color: mutedText,
                                  ),
                                ),
                              Text(
                                'Rs ${finalPrice.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: Color(0xFF7B3F3F),
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailPage(product: product),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: const Color(0xFF7B3F3F),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Icon(Icons.add_shopping_cart, color: Colors.white, size: 15),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(String label, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  Widget _buildPlaceholderImage() {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Container(
      color: Theme.of(context).colorScheme.surface.withOpacity(0.8),
      child: Center(
        child: Icon(
          Icons.restaurant_menu,
          size: 60,
          color: onSurface.withOpacity(0.35),
        ),
      ),
    );
  }
}
