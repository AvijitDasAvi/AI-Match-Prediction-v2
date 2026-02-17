class HeadToHeadNba {
  final int wins;
  final int losses;
  final int draws;
  final int totalMatches;
  final List<MatchHistory> matches;

  HeadToHeadNba({
    required this.wins,
    required this.losses,
    required this.draws,
    required this.totalMatches,
    required this.matches,
  });

  factory HeadToHeadNba.fromJson(Map<String, dynamic> json) {
    return HeadToHeadNba(
      wins: json['wins'] as int,
      losses: json['losses'] as int,
      draws: json['draws'] as int,
      totalMatches: json['total_matches'] as int,
      matches:
          (json['matches'] as List<dynamic>)
              .map((e) => MatchHistory.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }
}

class MatchHistory {
  final String date;
  final String homeTeam;
  final String awayTeam;
  final String? homeTeamId;
  final String? awayTeamId;
  final int homeScore;
  final int awayScore;

  MatchHistory({
    required this.date,
    required this.homeTeam,
    required this.awayTeam,
    this.homeTeamId,
    this.awayTeamId,
    required this.homeScore,
    required this.awayScore,
  });

  factory MatchHistory.fromJson(Map<String, dynamic> json) {
    return MatchHistory(
      date: json['date'] as String,
      homeTeam: json['home_team'] as String,
      awayTeam: json['away_team'] as String,
      homeTeamId: json['home_team_id']?.toString(),
      awayTeamId: json['away_team_id']?.toString(),
      homeScore: json['home_score'] as int,
      awayScore: json['away_score'] as int,
    );
  }

  String get winner {
    if (homeScore > awayScore) return homeTeam;
    if (awayScore > homeScore) return awayTeam;
    return "Draw";
  }

  String get score => "$homeScore - $awayScore";
}
