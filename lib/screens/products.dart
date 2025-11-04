import 'package:flutter/material.dart';
import '../data/products_data.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../services/firestore_service.dart';
import '../auth_service.dart';

class ProductListingPage extends StatefulWidget {
  const ProductListingPage({super.key});

  @override
  _ProductListingPageState createState() => _ProductListingPageState();
}

class _ProductListingPageState extends State<ProductListingPage> {
  final FirestoreService _firestoreService = FirestoreService();
  final TextEditingController _searchController = TextEditingController();
  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  String _selectedCategory = 'All';
  bool _isLoading = true;

  final List<String> _categories = ['All', 'Shoes', 'Clothing', 'Accessories'];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_filterProducts);
    _loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadProducts() async {
    setState(() {
      _isLoading = true;
    });
    List<Product> firestoreProducts = await _firestoreService.fetchProducts();
    setState(() {
      _allProducts = firestoreProducts.isNotEmpty ? firestoreProducts : dummyProducts;
      _filteredProducts = _allProducts;
      _isLoading = false;
    });
  }

  void _filterProducts() {
    setState(() {
      _filteredProducts = _allProducts.where((product) {
        final matchesSearch = product.name.toLowerCase().contains(
          _searchController.text.toLowerCase(),
        );
        final matchesCategory =
            _selectedCategory == 'All' ||
            (_selectedCategory == 'Shoes' &&
                product.category.toLowerCase() == 'shoes') ||
            (_selectedCategory == 'Clothing' &&
                product.category.toLowerCase() == 'clothing') ||
            (_selectedCategory == 'Accessories' &&
                product.category.toLowerCase() == 'accessories');
        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _filterProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 4,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Banner
          Container(
            height: MediaQuery.of(context).size.width < 500 ? 100 : 150,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurpleAccent, Colors.purpleAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Center(
              child: Text(
                'Welcome to Our Store!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          // Search Bar
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey[800] // Dark background for dark mode
                    : Colors.grey[100], // Light background for light mode
                hintStyle: TextStyle(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[400] // Lighter hint text for dark mode
                      : Colors.grey[600], // Regular hint text for light mode
                ),
              ),
              style: TextStyle(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors
                          .white // White text for dark mode
                    : Colors.black, // Black text for light mode
              ),
            ),
          ),

          // Categories
          // Categories
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(
                      category,
                      style: TextStyle(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? (_selectedCategory == category
                                  ? Colors.white
                                  : Colors.grey[400])
                            : (_selectedCategory == category
                                  ? Colors.white
                                  : Colors.deepPurpleAccent),
                      ),
                    ),
                    selected: _selectedCategory == category,
                    onSelected: (selected) {
                      if (selected) _selectCategory(category);
                    },
                    backgroundColor:
                        Theme.of(context).brightness == Brightness.dark
                        ? (_selectedCategory == category
                              ? Colors.deepPurpleAccent
                              : Colors
                                    .grey[800]) // Dark background for unselected
                        : Colors.grey[200], // Light background for unselected
                    selectedColor: Colors
                        .deepPurpleAccent, // Brighter accent color when selected
                    checkmarkColor: Colors.white,
                  ),
                );
              },
            ),
          ),

          // Products Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredProducts.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: MediaQuery.of(context).size.width < 500
                    ? 1.0
                    : 0.75,
              ),
              itemBuilder: (context, index) {
                final product = _filteredProducts[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/productdetail',
                      arguments: product,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
