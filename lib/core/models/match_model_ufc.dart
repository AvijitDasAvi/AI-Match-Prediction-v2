class MatchModelUfc {
  final String matchId;
  final String time;
  final String type;
  final bool isMain;
  final Fighter localteam;
  final Fighter awayteam;
  final String eventName;
  final String eventDate;

  final double homeWinProbability;
  final double awayWinProbability;
  final double confidence;

  MatchModelUfc({
    required this.matchId,
    required this.time,
    required this.type,
    required this.isMain,
    required this.localteam,
    required this.awayteam,
    required this.eventName,
    required this.eventDate,
    required this.homeWinProbability,
    required this.awayWinProbability,
    required this.confidence,
  });

  factory MatchModelUfc.fromJson(Map<String, dynamic> json) {
    return MatchModelUfc(
      matchId: json['match_id']?.toString() ?? '',
      time: json['time'] ?? '',
      type: json['type'] ?? 'UFC',
      isMain: json['is_main'] == 'True' || json['is_main'] == true,
      localteam: Fighter.fromJson(json['localteam'] ?? {}),
      awayteam: Fighter.fromJson(json['awayteam'] ?? {}),
      eventName: json['event_name'] ?? 'UFC Event',
      eventDate: json['event_date'] ?? '',
      homeWinProbability:
          (json['home_win_probability'] as num?)?.toDouble() ?? 50.0,
      awayWinProbability:
          (json['away_win_probability'] as num?)?.toDouble() ?? 50.0,
      confidence: (json['confidence'] as num?)?.toDouble() ?? 50.0,
    );
  }
}

class Fighter {
  final String id;
  final String name;
  final String imageLink;

  Fighter({required this.id, required this.name, required this.imageLink});

  factory Fighter.fromJson(Map<String, dynamic> json) {
    return Fighter(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? 'Unknown Fighter',
      imageLink: json['image_link'] ?? '',
    );
  }
}
