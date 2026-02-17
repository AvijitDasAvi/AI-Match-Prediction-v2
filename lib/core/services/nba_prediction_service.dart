import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:jsulima/core/services/end_points.dart';

class NbaPredictionService {
  static const String baseUrl = Urls.getNbaPrediction;

  Future<Map<String, dynamic>> getNbaPrediction({
    required String matchDate,
    required String homeTeamId,
    required String awayTeamId,
  }) async {
    try {
      final uri = Uri.parse(
        '$baseUrl?match_date=$matchDate&home_team_id=$homeTeamId&away_team_id=$awayTeamId',
      );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to load prediction: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching NBA prediction: $e');
    }
  }
}
