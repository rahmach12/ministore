import 'package:flutter/material.dart';
import 'package:ministore/services/api_service.dart';

class CategoriesDrawer extends StatelessWidget {
  final Function(String) onCategorySelected;

  const CategoriesDrawer({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Color(0xFFDF9780),
            ),
            child: Center(
              child: Text(
                'Categories',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
          ),
          FutureBuilder<List<String>>(
            future: ApiService().fetchCategories(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return const Center(child: Text('Error loading categories'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('No categories found'));
              } else {
                return Expanded(
                  child: ListView.builder(
                    itemCount: snapshot.data!.length + 1, // +1 for "All"
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return ListTile(
                          title: const Text('All Products'),
                          onTap: () {
                            onCategorySelected('');
                            Navigator.pop(context);
                          },
                        );
                      }
                      final category = snapshot.data![index - 1];
                      return ListTile(
                        title: Text(category.toUpperCase()),
                        onTap: () {
                          onCategorySelected(category);
                          Navigator.pop(context); // Close drawer
                        },
                      );
                    },
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
