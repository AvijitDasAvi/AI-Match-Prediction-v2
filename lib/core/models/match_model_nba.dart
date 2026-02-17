class NbaScheduleResponse {
  final String status;
  final int totalUpcoming;
  final List<NbaMatch> matches;

  NbaScheduleResponse({
    required this.status,
    required this.totalUpcoming,
    required this.matches,
  });

  factory NbaScheduleResponse.fromJson(Map<String, dynamic> json) {
    return NbaScheduleResponse(
      status: json['status'] ?? '',
      totalUpcoming: json['total_upcoming'] ?? 0,
      matches:
          (json['matches'] as List<dynamic>?)
              ?.map((e) => NbaMatch.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class NbaMatch {
  final String matchId;
  final String date;
  final String time;
  final String type;
  final String venueName;
  final NbaTeam homeTeam;
  final NbaTeam awayTeam;
  final double homeWinProbability;
  final double awayWinProbability;
  final double confidence;

  NbaMatch({
    required this.matchId,
    required this.date,
    required this.time,
    required this.type,
    required this.venueName,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeWinProbability,
    required this.awayWinProbability,
    required this.confidence,
  });

  factory NbaMatch.fromJson(Map<String, dynamic> json) {
    return NbaMatch(
      matchId: json['match_id']?.toString() ?? '',
      date: json['formatted_date'] ?? '',
      time: json['time'] ?? '',
      type: json['type'] ?? 'Regular Season',
      venueName: json['venue_name'] ?? 'Unknown Venue',
      homeTeam: NbaTeam.fromJson(json['hometeam'] ?? {}),
      awayTeam: NbaTeam.fromJson(json['awayteam'] ?? {}),
      homeWinProbability:
          (json['home_win_probability'] as num?)?.toDouble() ?? 0.0,
      awayWinProbability:
          (json['away_win_probability'] as num?)?.toDouble() ?? 0.0,
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class NbaTeam {
  final String id;
  final String name;
  final String imageUrl;

  NbaTeam({required this.id, required this.name, required this.imageUrl});

  factory NbaTeam.fromJson(Map<String, dynamic> json) {
    return NbaTeam(
      id:
          json['hometeam_id']?.toString() ??
          json['awayteam_id']?.toString() ??
          '',
      name: json['hometeam_name'] ?? json['awayteam_name'] ?? 'Unknown Team',
      imageUrl: json['image_link'] ?? '',
    );
  }
}
