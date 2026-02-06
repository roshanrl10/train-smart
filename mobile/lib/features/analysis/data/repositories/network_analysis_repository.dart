import 'dart:io';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_constants.dart';

abstract class AnalysisRepository {
  Future<String> analyzeGameplay(File videoFile, String skillLogicId);
}

@LazySingleton(as: AnalysisRepository)
class NetworkAnalysisRepository implements AnalysisRepository {
  final Dio _dio = Dio();

  @override
  Future<String> analyzeGameplay(File videoFile, String skillLogicId) async {
    try {
      String fileName = videoFile.path.split('/').last;
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(videoFile.path, filename: "upload_${DateTime.now().millisecondsSinceEpoch}.mp4"),
        "skill_logic_id": skillLogicId, // Pass the logic ID (e.g., ankle_angle_check)
      });

      final response = await _dio.post(
        '${ApiConstants.baseUrl}/analyze',
        data: formData,
        options: Options(
          receiveTimeout: const Duration(minutes: 2), // Analysis might take time
          sendTimeout: const Duration(minutes: 2),
        ),
      );

      if (response.statusCode == 200) {
        // Assume API returns { "mistake": "...", "correction": "..." }
        final data = response.data;
        if (data['mistake'] == null) {
          return "Great job! No major mistakes detected. Score: ${data['score']}/10";
        }
        return "Mistake: ${data['mistake']}\nCorrection: ${data['correction']}\nScore: ${data['score']}/10";
      } else {
        throw Exception('Analysis failed with status ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to analyze gameplay: $e');
    }
  }
}
