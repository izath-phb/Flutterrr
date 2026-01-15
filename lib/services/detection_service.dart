import 'dart:io';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path/path.dart' as path;

class DetectionService {
  static const String baseUrl =
      "https://backend-leapcell-izathbsl2700-7il5gh7b.leapcell.dev/api";

  static Future<Map<String, dynamic>> uploadBodyImage(File image) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("access_token");

    if (token == null) {
      throw Exception("Token tidak ditemukan");
    }

    final dio = Dio();

    final formData = FormData.fromMap({
      "image": await MultipartFile.fromFile(
        image.path,
        filename: path.basename(image.path),
      ),
    });

    try {
      final response = await dio.post(
        "$baseUrl/detection/upload",
        data: formData,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Content-Type": "multipart/form-data",
          },
        ),
      );

      return response.data;
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data["message"] ?? "Upload gagal");
      } else {
        throw Exception("Tidak bisa terhubung ke server");
      }
    }
  }
}
