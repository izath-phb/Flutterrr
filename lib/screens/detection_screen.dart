import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'detection_result_screen.dart';
import 'detection_makanan_screen.dart';
import '../widgets/floating_chatbot.dart';

class DetectionScreen extends StatefulWidget {
  final bool isFoodDetectionMode;

  const DetectionScreen({super.key, this.isFoodDetectionMode = false});

  @override
  State<DetectionScreen> createState() => _DetectionScreenState();
}

class _DetectionScreenState extends State<DetectionScreen> {
  // ================= BIODATA =================
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  String _gender = 'Pria';
  final List<String> _genders = ['Pria', 'Wanita'];

  // ================= MAKANAN =================
  final _foodNameController = TextEditingController();
  final _portionController = TextEditingController();

  // ================= STATE =================
  File? _image;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _foodNameController.dispose();
    _portionController.dispose();
    super.dispose();
  }

  // ================= IMAGE PICKER =================
  Future<void> _pickImage(ImageSource source, bool isFood) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() => _image = File(pickedFile.path));

      if (isFood) {
        _simulateFoodAIResult();
      }
    }
  }

  // ================= BMI =================
  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Kurus';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obesitas';
  }

  void _calculateBMI() {
    if (_nameController.text.isEmpty ||
        _ageController.text.isEmpty ||
        _heightController.text.isEmpty ||
        _weightController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Lengkapi semua data BMI')));
      return;
    }

    final height = double.tryParse(_heightController.text);
    final weight = double.tryParse(_weightController.text);

    if (height == null || weight == null || height <= 0 || weight <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tinggi atau berat tidak valid')),
      );
      return;
    }

    final bmi = weight / ((height / 100) * (height / 100));

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            DetectionResultScreen(bmi: bmi, kategori: _getBMICategory(bmi)),
      ),
    );
  }

  // ================= MAKANAN =================
  void _analyzeFoodManual() {
    if (_foodNameController.text.isEmpty || _portionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi nama makanan dan porsi')),
      );
      return;
    }

    final portion = double.tryParse(_portionController.text);
    if (portion == null || portion <= 0) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetectionMakananScreen(
          foodName: _foodNameController.text,
          portion: portion,
          calories: portion * 2.5,
        ),
      ),
    );
  }

  void _simulateFoodAIResult() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const DetectionMakananScreen(
          foodName: 'Nasi Ayam',
          portion: 150,
          calories: 450,
        ),
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          // ================= MAIN CONTENT =================
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF0D7377), Color(0xFF212121)],
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 140),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: screenHeight),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: _buildContent(),
                  ),
                ),
              ),
            ),
          ),

          // ================= FLOATING CHATBOT =================
          FloatingChatbot(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Chatbot dibuka 🤖')),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Smart Health Sense',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),

        _buildDetectionCard(
          title: 'Deteksi BMI',
          subtitle: 'Foto tubuh untuk estimasi BMI',
          icon: Icons.person,
          onTap: () => _pickImage(ImageSource.camera, false),
          onLongPress: () => _pickImage(ImageSource.gallery, false),
        ),
        const SizedBox(height: 16),

        _buildDetectionCard(
          title: 'Deteksi Kalori Makanan',
          subtitle: 'Foto makanan untuk estimasi kalori',
          icon: Icons.fastfood,
          onTap: () => _pickImage(ImageSource.camera, true),
          onLongPress: () => _pickImage(ImageSource.gallery, true),
        ),

        if (_image != null) ...[
          const SizedBox(height: 20),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(_image!, height: 200),
            ),
          ),
        ],

        const SizedBox(height: 30),

        _buildTextField(_nameController, 'Nama Lengkap', Icons.person),
        _buildTextField(_ageController, 'Usia', Icons.cake, isNumber: true),
        _buildTextField(
          _heightController,
          'Tinggi (cm)',
          Icons.height,
          isNumber: true,
        ),
        _buildTextField(
          _weightController,
          'Berat (kg)',
          Icons.monitor_weight,
          isNumber: true,
        ),

        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _calculateBMI,
            child: const Text('Hitung BMI'),
          ),
        ),

        const SizedBox(height: 30),
        const Divider(color: Colors.grey),

        _buildTextField(_foodNameController, 'Nama Makanan', Icons.fastfood),
        _buildTextField(
          _portionController,
          'Porsi (gram)',
          Icons.scale,
          isNumber: true,
        ),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.restaurant),
            label: const Text('Analisis Kalori'),
            onPressed: _analyzeFoodManual,
          ),
        ),
      ],
    );
  }

  // ================= COMPONENT =================
  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: const Color(0xFF00BFA5)),
        ),
      ),
    );
  }

  Widget _buildDetectionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
    required VoidCallback onLongPress,
  }) {
    return Card(
      color: Colors.grey[900],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, size: 40, color: const Color(0xFF00BFA5)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.camera_alt, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
