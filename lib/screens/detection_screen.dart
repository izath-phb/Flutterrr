import 'package:flutter/material.dart';
import 'detection_result_screen.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../services/detection_service.dart';

class DetectionScreen extends StatefulWidget {
  final bool isFoodDetectionMode;

  const DetectionScreen({super.key, this.isFoodDetectionMode = false});

  @override
  State<DetectionScreen> createState() => _DetectionScreenState();
}

class _DetectionScreenState extends State<DetectionScreen> {
  // ================= PERSONAL DATA =================
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  String _gender = 'Pria';
  final List<String> _genders = ['Pria', 'Wanita'];

  // ================= FOOD INPUT =================
  final _foodNameController = TextEditingController();
  final _portionController = TextEditingController();

  // ================= STATE =================
  File? _image;
  bool _isFoodDetection = false;
  double _bmi = 0.0;
  String _category = '';

  @override
  void initState() {
    super.initState();
    if (widget.isFoodDetectionMode) {
      Future.delayed(Duration.zero, () {
        _pickImage(ImageSource.camera, true);
      });
    }
  }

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
      setState(() {
        _image = File(pickedFile.path);
        _isFoodDetection = isFood;
      });

      if (isFood) {
        _simulateAIAnalysis();
      } else {
        await _uploadBodyToBackend();
      }
    }
  }

  // ================= BACKEND BODY DETECTION =================
  Future<void> _uploadBodyToBackend() async {
    if (_image == null) return;

    try {
      final result = await DetectionService.uploadBodyImage(_image!);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DetectionResultScreen(
            bmi: result['bmi'],
            kategori: _normalizeCategory(result['cnn_prediction']),
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Gagal mendeteksi tubuh')));
    }
  }

  // ================= CATEGORY NORMALIZER =================
  String _normalizeCategory(String cat) {
    switch (cat.toLowerCase()) {
      case 'underweight':
        return 'Kurus';
      case 'normal':
        return 'Normal';
      case 'overweight':
        return 'Overweight';
      case 'obese':
        return 'Obesitas';
      default:
        return cat;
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
    if (_nameController.text.isEmpty || _ageController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Mohon isi Nama dan Usia')));
      return;
    }

    double height = double.tryParse(_heightController.text) ?? 0;
    double weight = double.tryParse(_weightController.text) ?? 0;

    if (height <= 0 || weight <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tinggi dan berat tidak valid')),
      );
      return;
    }

    height /= 100;
    _bmi = weight / (height * height);
    _category = _getBMICategory(_bmi);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetectionResultScreen(bmi: _bmi, kategori: _category),
      ),
    );
  }

  // ================= SIMULASI AI (FOOD) =================
  void _simulateAIAnalysis() {
    if (_isFoodDetection) {
      double calories = 350.0;
      String food = 'Nasi Ayam';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Terdeteksi $food dengan ${calories.toStringAsFixed(0)} kcal',
          ),
        ),
      );
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    if (widget.isFoodDetectionMode) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFF00BFA5)),
            SizedBox(height: 20),
            Text(
              'Menganalisis makanan...',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Deteksi Kesehatan',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),

          _buildDetectionCard(
            title: 'Deteksi Bentuk Tubuh (BMI)',
            icon: Icons.person,
            subtitle: 'Foto tubuh untuk estimasi BMI',
            onTap: () => _pickImage(ImageSource.camera, false),
            onLongPress: () => _pickImage(ImageSource.gallery, false),
          ),
          const SizedBox(height: 16),

          _buildDetectionCard(
            title: 'Deteksi Kalori Makanan',
            icon: Icons.fastfood,
            subtitle: 'Foto makanan untuk estimasi kalori',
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

          // ================= BMI INPUT =================
          const Text(
            'Input Data BMI',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          _buildTextField(_nameController, 'Nama Lengkap', Icons.person),
          _buildTextField(_ageController, 'Usia', Icons.cake, isNumber: true),

          DropdownButtonFormField<String>(
            value: _gender,
            items: _genders
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => _gender = v!),
            decoration: const InputDecoration(
              labelText: 'Jenis Kelamin',
              prefixIcon: Icon(Icons.wc, color: Color(0xFF00BFA5)),
            ),
          ),
          const SizedBox(height: 16),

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

          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _calculateBMI,
              child: const Text('Hitung BMI'),
            ),
          ),

          const SizedBox(height: 30),
          const Divider(color: Colors.grey),

          // ================= FOOD MANUAL =================
          const Text(
            'Input Makanan Manual',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          _buildTextField(_foodNameController, 'Nama Makanan', Icons.fastfood),
          _buildTextField(
            _portionController,
            'Porsi (gram)',
            Icons.scale,
            isNumber: true,
          ),

          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.restaurant),
              label: const Text('Analisis Kalori'),
              onPressed: () {
                if (_foodNameController.text.isEmpty ||
                    _portionController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Isi nama makanan dan porsi')),
                  );
                  return;
                }

                double calories = 250.0;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${_foodNameController.text} ≈ ${calories.toStringAsFixed(0)} kcal',
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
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
