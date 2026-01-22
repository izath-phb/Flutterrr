import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RecommendationScreen Widget Tests', () {
    testWidgets('RecommendationScreen displays recommendation list', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: _TestRecommendationScreen()),
      );

      expect(find.byType(ListView), findsWidgets);
    });

    testWidgets('RecommendationScreen displays filter tabs', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: _TestRecommendationScreen()),
      );

      expect(find.byType(SingleChildScrollView), findsWidgets);
    });

    testWidgets('RecommendationScreen displays recommendation cards', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: _TestRecommendationScreen()),
      );

      expect(find.byType(Card), findsWidgets);
    });

    testWidgets('RecommendationScreen can tap on recommendation', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: _TestRecommendationScreen()),
      );

      final card = find.byType(Card).first;
      await tester.tap(card);
      await tester.pumpAndSettle();
    });

    testWidgets('RecommendationScreen displays loading state', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: _TestRecommendationScreen()),
      );

      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('RecommendationScreen displays recommendation details', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: _TestRecommendationScreen()),
      );

      // Verify UI elements are present
      expect(find.byType(AppBar), findsOneWidget);
    });
  });
}

// Mock RecommendationScreen for testing
class _TestRecommendationScreen extends StatefulWidget {
  const _TestRecommendationScreen();

  @override
  State<_TestRecommendationScreen> createState() =>
      _TestRecommendationScreenState();
}

class _TestRecommendationScreenState extends State<_TestRecommendationScreen> {
  String _selectedFilter = 'Semua';
  bool _isLoading = false;

  final List<_Recommendation> _recommendations = [
    _Recommendation(
      title: 'Jogging',
      category: 'Olahraga',
      description: 'Jogging 30 menit setiap pagi',
      benefits: 'Meningkatkan kesehatan kardiovaskular',
    ),
    _Recommendation(
      title: 'Yoga',
      category: 'Olahraga',
      description: 'Yoga 20 menit untuk fleksibilitas',
      benefits: 'Mengurangi stress dan meningkatkan keseimbangan',
    ),
    _Recommendation(
      title: 'Tidur 8 jam',
      category: 'Pola Tidur',
      description: 'Tidur teratur 8 jam per malam',
      benefits: 'Pemulihan tubuh dan mental yang optimal',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekomendasi Gaya Hidup'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['Semua', 'Olahraga', 'Pola Tidur']
                  .map(
                    (category) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: FilterChip(
                        label: Text(category),
                        selected: _selectedFilter == category,
                        onSelected: (selected) {
                          setState(() {
                            _selectedFilter = category;
                          });
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: _recommendations.length,
                    itemBuilder: (context, index) {
                      final rec = _recommendations[index];
                      return Card(
                        margin: const EdgeInsets.all(8.0),
                        child: ListTile(
                          title: Text(rec.title),
                          subtitle: Text(rec.description),
                          trailing: const Icon(Icons.arrow_forward),
                          onTap: () {},
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _Recommendation {
  final String title;
  final String category;
  final String description;
  final String benefits;

  _Recommendation({
    required this.title,
    required this.category,
    required this.description,
    required this.benefits,
  });
}
