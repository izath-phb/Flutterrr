import 'package:flutter/material.dart';
import '../data/user_state.dart';

class RecommendationMakananScreen extends StatefulWidget {
  const RecommendationMakananScreen({super.key});

  @override
  State<RecommendationMakananScreen> createState() =>
      _RecommendationMakananScreenState();
}

class _RecommendationMakananScreenState
    extends State<RecommendationMakananScreen> {
  String selectedCategory = 'Semua';

  final List<String> categories = ['Semua', 'Makanan', 'Minuman'];

  late final List<FoodItem> allItems;

  @override
  void initState() {
    super.initState();
    allItems = _generateFoodAndDrink();
  }

  // ================= DATA MAKANAN & MINUMAN =================
  List<FoodItem> _generateFoodAndDrink() {
    return [
      // ===== MAKANAN =====
      FoodItem(
        name: 'Nasi Merah + Ayam Panggang',
        category: 'Makanan',
        description: 'Sumber karbohidrat dan protein seimbang',
        icon: Icons.rice_bowl,
      ),
      FoodItem(
        name: 'Ikan Kukus + Sayur',
        category: 'Makanan',
        description: 'Rendah lemak dan tinggi omega-3',
        icon: Icons.set_meal,
      ),
      FoodItem(
        name: 'Salad Sayur',
        category: 'Makanan',
        description: 'Kaya serat dan vitamin',
        icon: Icons.eco,
      ),
      FoodItem(
        name: 'Oatmeal',
        category: 'Makanan',
        description: 'Baik untuk sarapan dan pencernaan',
        icon: Icons.breakfast_dining,
      ),

      // ===== MINUMAN =====
      FoodItem(
        name: 'Air Putih',
        category: 'Minuman',
        description: 'Menjaga hidrasi tubuh',
        icon: Icons.water_drop,
      ),
      FoodItem(
        name: 'Air Lemon',
        category: 'Minuman',
        description: 'Membantu metabolisme',
        icon: Icons.local_drink,
      ),
      FoodItem(
        name: 'Teh Hijau',
        category: 'Minuman',
        description: 'Mengandung antioksidan',
        icon: Icons.emoji_food_beverage,
      ),
      FoodItem(
        name: 'Smoothie Buah',
        category: 'Minuman',
        description: 'Vitamin alami dari buah',
        icon: Icons.blender,
      ),
    ];
  }

  // ================= FILTER =================
  List<FoodItem> get filteredItems {
    if (selectedCategory == 'Semua') return allItems;
    return allItems.where((item) => item.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekomendasi Makanan & Minuman'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildCategoryChips(),
          const SizedBox(height: 8),
          Expanded(child: _buildList()),
        ],
      ),
    );
  }

  // ================= CATEGORY =================
  Widget _buildCategoryChips() {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (_) {
                setState(() => selectedCategory = category);
              },
            ),
          );
        },
      ),
    );
  }

  // ================= LIST =================
  Widget _buildList() {
    if (filteredItems.isEmpty) {
      return const Center(child: Text('Data tidak tersedia'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: filteredItems.length,
      itemBuilder: (context, index) {
        final item = filteredItems[index];

        return Card(
          elevation: 2,
          child: ListTile(
            leading: Icon(item.icon, size: 36, color: Colors.green),
            title: Text(
              item.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(item.description),
            trailing: const Icon(Icons.add_circle_outline),
            onTap: () {
              UserState.lastActivity = item.name;
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('${item.name} disimpan')));
            },
          ),
        );
      },
    );
  }
}

// ================= MODEL =================
class FoodItem {
  final String name;
  final String category;
  final String description;
  final IconData icon;

  FoodItem({
    required this.name,
    required this.category,
    required this.description,
    required this.icon,
  });
}
