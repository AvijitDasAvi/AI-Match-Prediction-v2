import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:jsulima/core/services/end_points.dart';

class UFCService {
  Future<Map<String, dynamic>> getUFCPrediction({
    required String date,
    required String localTeamId,
    required String awayTeamId,
    required String weightClass,
  }) async {
    final url = Uri.parse(Urls.getUfcPrediction);

    final body = {
      "date": date,
      "localteam": localTeamId,
      "awayteam": awayTeamId,
      "weight_class": weightClass,
    };

    try {
      if (kDebugMode) {
        print('→ Sending POST to: $url');
      }
      if (kDebugMode) {
        print('→ Request body: ${jsonEncode(body)}');
      }

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (kDebugMode) {
        print('→ Status code: ${response.statusCode}');
      }
      if (kDebugMode) {
        print('→ Response body: ${response.body}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception(
          'Failed to load prediction: ${response.statusCode}\n'
          'Response: ${response.body}',
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('→ Network error: $e');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUFCStats({
    required String localId,
    required String awayId,
  }) async {
    final url = Uri.parse(
      '${Urls.getUfcStats}?local_id=$localId&away_id=$awayId',
    );

    try {
      if (kDebugMode) {
        print('→ Sending GET to: $url');
      }

      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );

      if (kDebugMode) {
        print('→ Status code: ${response.statusCode}');
      }
      if (kDebugMode) {
        print('→ Response body: ${response.body}');
      }

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception(
          'Failed to load stats: ${response.statusCode}\n'
          'Response: ${response.body}',
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('→ Network error: $e');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUFCHeadToHead({
    required String localTeamId,
    required String awayTeamId,
  }) async {
    final url = Uri.parse(
      '${Urls.getUfcHeadToHead}?local_team_id=$localTeamId&away_team_id=$awayTeamId',
    );

    try {
      if (kDebugMode) print('→ Sending GET to: $url');

      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );

      if (kDebugMode) {
        print('→ Status code: ${response.statusCode}');
        print('→ Response body: ${response.body}');
      }

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception(
          'Failed to load head to head: ${response.statusCode}\nResponse: ${response.body}',
        );
      }
    } catch (e) {
      if (kDebugMode) print('→ Network error: $e');
      rethrow;
    }
  }
}
