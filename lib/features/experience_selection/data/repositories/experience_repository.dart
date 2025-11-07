import 'package:assignment_8club/core/services/api_service.dart';
import 'package:assignment_8club/features/experience_selection/data/model/experience_model.dart';

class ExperienceRepository {
  final ApiService _apiService;

  ExperienceRepository({required ApiService apiService})
    : _apiService = apiService;

  Future<List<Experience>> getExperiences() async {
    try {
      final response = await _apiService.dio.get('/experiences?active=true');
      final List<dynamic> experienceList = response.data['data']['experiences'];
      return experienceList.map((json) => Experience.fromJson(json)).toList();
    } catch (e) {
      // Handle error gracefully
      print('Error fetching experiences: $e');
      rethrow;
    }
  }
}
