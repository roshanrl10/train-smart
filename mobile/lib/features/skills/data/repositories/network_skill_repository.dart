import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/skill.dart';
import '../../domain/repositories/skill_repository.dart';
import '../../../../core/constants/api_constants.dart';

@LazySingleton(as: SkillRepository)
class NetworkSkillRepository implements SkillRepository {
  final Dio _dio = Dio();

  @override
  Future<List<Skill>> getSkills() async {
    try {
      final response = await _dio.get('${ApiConstants.baseUrl}/skills');
      final List<dynamic> data = response.data;
      return data.map((json) => _mapJsonToSkill(json)).toList();
    } catch (e) {
      throw Exception('Failed to load skills: $e');
    }
  }

  @override
  Future<Skill> getSkillById(String id) async {
    try {
      final response = await _dio.get('${ApiConstants.baseUrl}/skills/$id');
      return _mapJsonToSkill(response.data);
    } catch (e) {
      throw Exception('Failed to load skill: $e');
    }
  }

  Skill _mapJsonToSkill(Map<String, dynamic> json) {
    return Skill(
      id: json['skill_id'] ?? json['_id'], // Handle both DB ID or custom ID
      title: json['name'],
      category: json['category'],
      description: json['description'],
      videoUrl: _fixUrl(json['reference_video_url']),
      thumbnailUrl: _fixUrl(json['thumbnail_url']),
      difficulty: json['difficulty'],
      cvTrackingLogic: json['cv_tracking_logic'],
      level: json['level'],
      curriculumStep: json['curriculum_step'],
      prerequisites: json['prerequisites'] != null ? List<String>.from(json['prerequisites']) : [],
      steps: (json['steps'] as List<dynamic>).map((step) => SkillStep(
        stepNumber: step['step_number'],
        description: step['description'],
        imageUrl: _fixUrl(step['image_url']),
        keyLandmark: step['key_landmark'],
      )).toList(),
    );
  }

  String _fixUrl(String? url) {
    if (url == null || url.isEmpty) return '';
    if (url.startsWith('http')) return url;
    // Prepend server URL if it's a relative path
    return '${ApiConstants.serverUrl}$url';
  }
}
