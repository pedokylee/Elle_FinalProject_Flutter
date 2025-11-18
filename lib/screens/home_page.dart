import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../data/food_data.dart';
import '../widgets/food_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<FoodItem> foodItems = [];
  List<FoodItem> filteredItems = [];
  String selectedCategory = 'All';
  int cartItemCount = 0;

  @override
  void initState() {
    super.initState();
    foodItems = getFoodItems();
    filteredItems = foodItems;
  }

  void filterByCategory(String category) {
    setState(() {
      selectedCategory = category;
      if (category == 'All') {
        filteredItems = foodItems;
      } else {
        filteredItems = foodItems.where((item) => item.category == category).toList();
      }
    });
  }

  void navigateToDetails(FoodItem item) {
    Navigator.pushNamed(
      context,
      '/details',
      arguments: {
        'foodItem': item,
        'onAddToCart': incrementCart,
      },
    );
  }

  void incrementCart() {
    setState(() {
      cartItemCount++;
    });
  }

  void navigateToCheckout() {
    if (cartItemCount > 0) {
      Navigator.pushNamed(
        context,
        '/checkout',
        arguments: {
          'itemCount': cartItemCount,
          'onClearCart': clearCart,
        },
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your cart is empty!'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void clearCart() {
    setState(() {
      cartItemCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;
    final isTablet = screenWidth > 600 && screenWidth <= 800;
    
    // Calculate grid columns based on screen size
    int crossAxisCount = 1;
    if (isDesktop) {
      crossAxisCount = screenWidth > 1400 ? 3 : 2;
    } else if (isTablet) {
      crossAxisCount = 2;
    }

    List<String> categories = ['All', 'Pizza', 'Burgers', 'Salads', 'Asian', 'Mexican', 'Appetizers', 'Desserts'];

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF6B35), Color(0xFFE63946)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        centerTitle: false,
        title: Row(
          children: [
            const Icon(Icons.delivery_dining, size: 28),
            const SizedBox(width: 8),
            const Text(
              'QuickServe',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ],
        ),
        actions: [
          if (isDesktop) ...[
            TextButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/search'),
              icon: const Icon(Icons.search, color: Colors.white),
              label: const Text('Search', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 16),
            TextButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/favorites'),
              icon: const Icon(Icons.favorite_border, color: Colors.white),
              label: const Text('Favorites', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 16),
            TextButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/profile'),
              icon: const Icon(Icons.person_outline, color: Colors.white),
              label: const Text('Profile', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 16),
          ],
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, size: 28),
                onPressed: navigateToCheckout,
                tooltip: 'Cart',
              ),
              if (cartItemCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 20,
                      minHeight: 20,
                    ),
                    child: Text(
                      cartItemCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(isDesktop ? 32 : 20),
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage('assets/images/food_background.jpg'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFFFF6B35).withOpacity(0.9),
                        const Color(0xFFE63946).withOpacity(0.9),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Delicious Food',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: isDesktop ? 36 : 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Order your favorite meals delivered to your doorstep',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.95),
                          fontSize: isDesktop ? 18 : 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Category filter
              Container(
                height: 50,
                margin: EdgeInsets.symmetric(horizontal: isDesktop ? 24 : 16),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = selectedCategory == category;
                    return Container(
                      margin: const EdgeInsets.only(right: 12),
                      child: FilterChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (selected) {
                          filterByCategory(category);
                        },
                        backgroundColor: Colors.white,
                        selectedColor: const Color(0xFFFF6B35),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : const Color(0xFF2D3142),
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        elevation: isSelected ? 3 : 1,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              // Food items list/grid
              Expanded(
                child: filteredItems.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.restaurant_menu, size: 80, color: Colors.grey[400]),
                            const SizedBox(height: 16),
                            Text(
                              'No items in this category',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : isDesktop || isTablet
                        ? GridView.builder(
                            padding: EdgeInsets.symmetric(
                              horizontal: isDesktop ? 24 : 16,
                              vertical: 8,
                            ),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossAxisCount,
                              childAspectRatio: isDesktop ? 2.8 : 1.8,
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 20,
                            ),
                            itemCount: filteredItems.length,
                            itemBuilder: (context, index) {
                              return FoodCard(
                                foodItem: filteredItems[index],
                                onTap: () => navigateToDetails(filteredItems[index]),
                              );
                            },
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.only(
                              left: 16,
                              right: 16,
                              top: 8,
                              bottom: 80,
                            ),
                            itemCount: filteredItems.length,
                            itemBuilder: (context, index) {
                              return FoodCard(
                                foodItem: filteredItems[index],
                                onTap: () => navigateToDetails(filteredItems[index]),
                              );
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: isDesktop ? null : BottomAppBar(
        elevation: 8,
        child: Container(
          height: 20,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: const Icon(Icons.home, size: 28, color: Color(0xFFFF6B35)),
                onPressed: () {},
                tooltip: 'Home',
              ),
              IconButton(
                icon: const Icon(Icons.search, size: 28, color: Colors.grey),
                onPressed: () => Navigator.pushNamed(context, '/search'),
                tooltip: 'Search',
              ),
              IconButton(
                icon: const Icon(Icons.favorite_border, size: 28, color: Colors.grey),
                onPressed: () => Navigator.pushNamed(context, '/favorites'),
                tooltip: 'Favorites',
              ),
              IconButton(
                icon: const Icon(Icons.person_outline, size: 28, color: Colors.grey),
                onPressed: () => Navigator.pushNamed(context, '/profile'),
                tooltip: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}