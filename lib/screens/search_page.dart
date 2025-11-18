import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../data/food_data.dart';
import '../widgets/food_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<FoodItem> allItems = [];
  List<FoodItem> searchResults = [];
  TextEditingController searchController = TextEditingController();
  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    allItems = getFoodItems();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void performSearch(String query) {
    setState(() {
      isSearching = query.isNotEmpty;
      if (query.isEmpty) {
        searchResults = [];
      } else {
        searchResults = allItems.where((item) {
          return item.name.toLowerCase().contains(query.toLowerCase()) ||
                 item.description.toLowerCase().contains(query.toLowerCase()) ||
                 item.category.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  void navigateToDetails(FoodItem item) {
    Navigator.pushNamed(
      context,
      '/details',
      arguments: {
        'foodItem': item,
        'onAddToCart': () {},
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;
    final isTablet = screenWidth > 600 && screenWidth <= 800;
    
    int crossAxisCount = 1;
    if (isDesktop) {
      crossAxisCount = screenWidth > 1400 ? 3 : 2;
    } else if (isTablet) {
      crossAxisCount = 2;
    }

    return Scaffold(
      backgroundColor: Colors.transparent, // Allow background wrapper to show through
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
        title: const Text(
          'Search Food',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: !isDesktop,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Column(
            children: [
              // Search bar
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(isDesktop ? 32 : 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF6B35), Color(0xFFE63946)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TextField(
                    controller: searchController,
                    onChanged: performSearch,
                    decoration: InputDecoration(
                      hintText: 'Search for food, category...',
                      prefixIcon: const Icon(Icons.search, color: Color(0xFFFF6B35)),
                      suffixIcon: isSearching
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                searchController.clear();
                                performSearch('');
                              },
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Results
              Expanded(
                child: !isSearching
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search, size: 80, color: Colors.grey[400]),
                            const SizedBox(height: 16),
                            Text(
                              'Search for your favorite food',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : searchResults.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.restaurant_menu, size: 80, color: Colors.grey[400]),
                                const SizedBox(height: 16),
                                Text(
                                  'No results found',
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
                                itemCount: searchResults.length,
                                itemBuilder: (context, index) {
                                  return FoodCard(
                                    foodItem: searchResults[index],
                                    onTap: () => navigateToDetails(searchResults[index]),
                                  );
                                },
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                itemCount: searchResults.length,
                                itemBuilder: (context, index) {
                                  return FoodCard(
                                    foodItem: searchResults[index],
                                    onTap: () => navigateToDetails(searchResults[index]),
                                  );
                                },
                              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}