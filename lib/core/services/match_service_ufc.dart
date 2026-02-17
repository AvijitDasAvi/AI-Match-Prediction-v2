import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:jsulima/core/models/match_model_ufc.dart';
import 'package:jsulima/core/services/end_points.dart';
import 'package:jsulima/core/utils/constants/image_path.dart';
import 'dart:developer' as developer;

class MatchServiceUfc {
  final String ufcApiUrl = Urls.getUfcMatch;

  static List<Map<String, dynamic>> _cachedUfcGames = [];

  String formatMatchTime(String? timeStr) {
    if (timeStr == null || timeStr.isEmpty || timeStr == '00:00') return 'TBA';
    try {
      final parts = timeStr.split(':');
      final hour = int.parse(parts[0]);
      final minute = parts[1];
      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return '$displayHour:$minute $period';
    } catch (e) {
      return 'TBA';
    }
  }

  Future<List<Map<String, dynamic>>> fetchUFAGames() async {
    if (_cachedUfcGames.isNotEmpty) {
      if (kDebugMode) {
        print("Loaded ${_cachedUfcGames.length} UFC fights from cache");
      }
      return _cachedUfcGames;
    }

    try {
      if (kDebugMode) print("Fetching UFC fights from API...");

      final response = await http.get(Uri.parse(ufcApiUrl));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        if (jsonData['status'] != 'success' || jsonData['matches'] == null) {
          throw Exception('Invalid response format');
        }

        final List<dynamic> matchesJson = jsonData['matches'];
        final List<MatchModelUfc> matches =
            matchesJson
                .map(
                  (json) =>
                      MatchModelUfc.fromJson(json as Map<String, dynamic>),
                )
                .toList();

        final games =
            matches.map((match) {
              final fighter1 = match.localteam.name;
              final fighter2 = match.awayteam.name;
              final fighter1Id = match.localteam.id;
              final fighter2Id = match.awayteam.id;

              int homePct = match.homeWinProbability.round();
              int awayPct = match.awayWinProbability.round();

              int sum = homePct + awayPct;
              if (sum != 100) {
                if (match.homeWinProbability > match.awayWinProbability) {
                  homePct -= (sum - 100);
                } else {
                  awayPct -= (sum - 100);
                }
                homePct = homePct.clamp(0, 100);
                awayPct = awayPct.clamp(0, 100);
              }

              return {
                    'team1Name': fighter1,
                    'team2Name': fighter2,
                    'team1Id': fighter1Id,
                    'team2Id': fighter2Id,
                    'team1Image':
                        match.localteam.imageLink.isNotEmpty
                            ? match.localteam.imageLink
                            : ImagePath.allenFryeJr,
                    'team2Image':
                        match.awayteam.imageLink.isNotEmpty
                            ? match.awayteam.imageLink
                            : ImagePath.allenFryeJr,
                    'type': match.type.isNotEmpty ? match.type : 'UFC',
                    'eventName':
                        match.eventName.isNotEmpty
                            ? match.eventName
                            : 'UFC Fight Night',
                    'matchTime': formatMatchTime(match.time),
                    'matchDate':
                        match.eventDate.isNotEmpty ? match.eventDate : 'TBA',
                    'venue': 'UFC APEX, Las Vegas',
                    'isMain': match.isMain,

                    'homeWinProbability': homePct,
                    'awayWinProbability': awayPct,
                    'confidence': match.confidence,

                    'homeWinProbabilityRaw': match.homeWinProbability,
                    'awayWinProbabilityRaw': match.awayWinProbability,
                  }
                  as Map<String, dynamic>;
            }).toList();

        _cachedUfcGames = List.from(games);

        if (kDebugMode) print("Cached ${games.length} UFC fights");
        return games;
      } else {
        throw Exception('Failed to load UFC schedule: ${response.statusCode}');
      }
    } catch (e, stack) {
      developer.log(
        'Error fetching UFC games: $e',
        stackTrace: stack,
        name: 'MatchServiceUfa',
      );

      final mockGames = [
        {
          'team1Name': 'Brandon Royval',
          'team2Name': 'Manel Kape',
          'team1Image': ImagePath.arizonaDiamondbacks,
          'team2Image': ImagePath.athletics,
          'type': 'Flyweight',
          'eventName': 'UFC Fight Night: Royval vs. Kape',
          'matchTime': '5:00 PM',
          'matchDate': '14/12',
          'venue': 'UFC APEX, Las Vegas',
          'isMain': true,

          'homeWinProbability': 58,
          'awayWinProbability': 42,
          'confidence': 52.5,
        },
      ];
      _cachedUfcGames = mockGames;
      return mockGames;
    }
  }

  void clearCache() {
    _cachedUfcGames.clear();
  }
}
