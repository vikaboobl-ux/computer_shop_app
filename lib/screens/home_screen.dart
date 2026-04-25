import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../controllers/cart_controller.dart';
import '../controllers/favorites_controller.dart';
import 'product_detail_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(bool) onThemeChanged;
  final bool isDarkTheme;

  const HomeScreen({
    super.key,
    required this.onThemeChanged,
    required this.isDarkTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late List<Product> allProducts;
  List<Product> filteredProducts = [];
  String selectedCategory = 'Все';
  
  List<String> categories = ['Все', 'Ноутбуки', 'Мониторы', 'Периферия', 'Комплектующие'];
  late TabController _tabController;
  
  Map<String, int> categoryCounts = {};

  @override
  void initState() {
    super.initState();
    allProducts = Product.getSampleProducts();
    _calculateCategoryCounts();
    filterProducts('Все');
    
    _tabController = TabController(
      length: categories.length, 
      vsync: this,
      initialIndex: 0,
    );
    
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        filterProducts(categories[_tabController.index]);
      }
    });
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  
  void _calculateCategoryCounts() {
    for (var category in categories) {
      categoryCounts[category] = 0;
    }
    for (var product in allProducts) {
      categoryCounts[product.category] = (categoryCounts[product.category] ?? 0) + 1;
    }
    categoryCounts['Все'] = allProducts.length;
  }
  
  void filterProducts(String category) {
    setState(() {
      selectedCategory = category;
      if (category == 'Все') {
        filteredProducts = List.from(allProducts);
      } else {
        filteredProducts = allProducts
            .where((product) => product.category == category)
            .toList();
      }
    });
  }
  
  IconData _getCategoryIcon(String category) {
    switch(category) {
      case 'Ноутбуки': return Icons.laptop;
      case 'Мониторы': return Icons.monitor;
      case 'Периферия': return Icons.keyboard;
      case 'Комплектующие': return Icons.memory;
      default: return Icons.category;
    }
  }
  
  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CartScreen(),
      ),
    );
  }
  
  void _openProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileScreen(
          onThemeChanged: widget.onThemeChanged,
          isDarkTheme: widget.isDarkTheme,
        ),
      ),
    );
  }
  
  void _addToCart(BuildContext context, Product product) {
    final cart = Provider.of<CartController>(context, listen: false);
    cart.addToCart(product);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} добавлен в корзину'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Корзина',
          textColor: widget.isDarkTheme ? Colors.black : Colors.white,
          onPressed: () => _openCart(context),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartController>(context);
    
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Godzilla Power',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          backgroundColor: widget.isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
          foregroundColor: Colors.white,
          elevation: 2,
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => _showSearchDialog(context),
            ),
            IconButton(
              icon: const Icon(Icons.person_outline),
              onPressed: () => _openProfile(context),
              tooltip: 'Профиль',
            ),
            Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () => _openCart(context),
                  tooltip: 'Корзина',
                ),
                if (cart.totalQuantity > 0)
                  Positioned(
                    right: 4,
                    top: 4,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Text(
                        cart.totalQuantity.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          bottom: TabBar(
            controller: _tabController,
            isScrollable: true,
            indicatorColor: widget.isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
            indicatorWeight: 3,
            indicatorSize: TabBarIndicatorSize.label,
            // Цвета для активной и неактивной вкладки
            labelColor: widget.isDarkTheme ? Colors.white : const Color(0xFF1A3C34), // тёмно-зелёный
            unselectedLabelColor: widget.isDarkTheme ? Colors.white70 : Colors.black54, // чётко видимый
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 13,
            ),
            tabs: categories.map((category) {
              return Tab(
                text: category,
                icon: Icon(_getCategoryIcon(category), size: 18),
              );
            }).toList(),
          ),
        ),
        body: filteredProducts.isEmpty
            ? _buildEmptyState()
            : ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: ProductCard(
                      product: filteredProducts[index],
                      isDarkTheme: widget.isDarkTheme,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailScreen(
                              product: filteredProducts[index],
                            ),
                          ),
                        );
                      },
                      onAddToCart: () => _addToCart(context, filteredProducts[index]),
                    ),
                  );
                },
              ),
      ),
    );
  }
  
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            _getCategoryIcon(selectedCategory),
            size: 80,
            color: widget.isDarkTheme ? Colors.grey[600] : Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'В категории "$selectedCategory"',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: widget.isDarkTheme ? Colors.white70 : Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'нет доступных товаров',
            style: TextStyle(
              color: widget.isDarkTheme ? Colors.grey[600] : Colors.grey[500],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              _tabController.animateTo(0);
              filterProducts('Все');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
              foregroundColor: widget.isDarkTheme ? Colors.black : Colors.white,
            ),
            child: const Text('Все товары'),
          ),
        ],
      ),
    );
  }
  
  void _showSearchDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: widget.isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
        title: Text(
          'Поиск товаров',
          style: TextStyle(color: widget.isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)),
        ),
        content: TextField(
          style: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black),
          decoration: InputDecoration(
            hintText: 'Введите название...',
            hintStyle: TextStyle(color: widget.isDarkTheme ? Colors.white54 : Colors.black54),
            border: const OutlineInputBorder(),
            prefixIcon: Icon(Icons.search, color: widget.isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)),
          ),
          onSubmitted: (query) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Поиск: $query')),
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Отмена',
              style: TextStyle(color: widget.isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)),
            ),
          ),
        ],
      ),
    );
  }
}