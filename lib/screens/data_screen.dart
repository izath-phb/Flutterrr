import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../data/user_state.dart';
import '../models/bmi_record.dart';
import '../widgets/floating_chatbot.dart';

class DataScreen extends StatefulWidget {
  const DataScreen({super.key});

  @override
  State<DataScreen> createState() => _DataScreenState();
}

class _DataScreenState extends State<DataScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              color: const Color(0xFF1A1A1A),
              width: double.infinity,
              child: const Text(
                'Data Kesehatan Pengguna',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            TabBar(
              controller: _tabController,
              indicatorColor: const Color(0xFF00BFA5),
              labelColor: const Color(0xFF00BFA5),
              unselectedLabelColor: Colors.grey,
              tabs: const [
                Tab(icon: Icon(Icons.show_chart), text: 'Grafik BMI'),
                Tab(icon: Icon(Icons.list), text: 'Riwayat'),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  Center(child: Text('Grafik BMI')),
                  Center(child: Text('Riwayat BMI')),
                ],
              ),
            ),
          ],
        ),

        // ================= FLOATING CHATBOT =================
        FloatingChatbot(
          onTap: () {
            Navigator.pushNamed(context, '/chatbot');
          },
        ),
      ],
    );
  }
}
