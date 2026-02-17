import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:jsulima/core/models/head_to_head_nba.dart';
import 'package:jsulima/core/services/end_points.dart';

class NbaService {
  Future<HeadToHeadNba> fetchHeadToHead({
    required String homeTeamId,
    required String awayTeamId,
  }) async {
    final url = Uri.parse(
      '${Urls.getHeadToHead}?home_team_id=$homeTeamId&away_team_id=$awayTeamId',
    );

    try {
      final response = await http.get(
        url,
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return HeadToHeadNba.fromJson(jsonData);
      } else {
        throw Exception(
          'Failed to load head-to-head data: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching head-to-head: $e');
    }
  }
}
