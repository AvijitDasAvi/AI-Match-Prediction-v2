import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:jsulima/core/models/match_model_nba.dart';
import 'package:jsulima/core/services/end_points.dart';

class NbaMatchService {
  final String nbaApiUrl = Urls.getNbaMatch;

  static List<Map<String, dynamic>> _cachedNbaGames = [];

  String formatMatchTime(String? timeStr) {
    if (timeStr == null || timeStr.isEmpty || timeStr == '00:00') return 'TBA';

    final cleaned = timeStr.trim().toUpperCase();
    if (cleaned.endsWith(' AM') || cleaned.endsWith(' PM')) {
      return cleaned;
    }
    return 'TBA';
  }

  Future<List<Map<String, dynamic>>> fetchNbaGames() async {
    if (_cachedNbaGames.isNotEmpty) {
      if (kDebugMode) {
        print("Loaded ${_cachedNbaGames.length} NBA games from cache");
      }
      return _cachedNbaGames;
    }

    try {
      if (kDebugMode) print("Fetching NBA games from API...");

      final response = await http.get(Uri.parse(nbaApiUrl));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final schedule = NbaScheduleResponse.fromJson(jsonData);

        if (schedule.status != 'success') {
          throw Exception('Invalid response status');
        }

        final games =
            schedule.matches.map((match) {
              return {
                    'matchId': match.matchId,
                    'team1Name': match.homeTeam.name,
                    'team2Name': match.awayTeam.name,
                    'team1Id': match.homeTeam.id,
                    'team2Id': match.awayTeam.id,
                    'team1Image': match.homeTeam.imageUrl,
                    'team2Image': match.awayTeam.imageUrl,
                    'type': match.type,
                    'eventName': 'NBA - ${match.type}',
                    'matchTime': formatMatchTime(match.time),
                    'matchDate': match.date,
                    'venue': match.venueName,
                    'homeWinProbability': match.homeWinProbability,
                    'awayWinProbability': match.awayWinProbability,
                    'confidence': match.confidence,
                  }
                  as Map<String, dynamic>;
            }).toList();

        _cachedNbaGames = List.from(games);
        if (kDebugMode) print("Cached ${games.length} NBA games");
        return games;
      } else {
        throw Exception('Failed to load NBA schedule: ${response.statusCode}');
      }
    } catch (e) {
      if (kDebugMode) print('Error fetching NBA games: $e');

      _cachedNbaGames = [];
      return [];
    }
  }

  void clearCache() {
    _cachedNbaGames.clear();
  }
}
