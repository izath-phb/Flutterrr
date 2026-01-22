import '../models/bmi_record.dart';

class UserState {
  // ================= HASIL BMI TERKINI =================
  static double? bmi;
  static String? bmiCategory;

  // ================= RIWAYAT BMI =================
  static final List<BmiRecord> _bmiHistory = [];

  // ================= AKTIVITAS TERAKHIR =================
  static String? lastActivity;
  static DateTime? lastActivityTime;

  // ================= SIMPAN BMI (DARI DETECTION) =================
  static void saveBMI(double value, String category) {
    bmi = value;
    bmiCategory = category;

    // Simpan ke riwayat
    _bmiHistory.insert(
      0,
      BmiRecord(date: DateTime.now(), bmi: value, category: category),
    );

    // Catat aktivitas
    lastActivity = 'Deteksi BMI';
    lastActivityTime = DateTime.now();
  }

  // ================= SIMPAN AKTIVITAS =================
  static void saveActivity(String activity) {
    lastActivity = activity;
    lastActivityTime = DateTime.now();
  }

  // ================= AMBIL RIWAYAT BMI =================
  static List<BmiRecord> get bmiHistory => _bmiHistory;

  // ================= HAPUS RIWAYAT =================
  static void deleteBmiRecord(int index) {
    _bmiHistory.removeAt(index);
  }

  // ================= CEK APAKAH ADA DATA =================
  static bool get hasBmiData => _bmiHistory.isNotEmpty;
}
