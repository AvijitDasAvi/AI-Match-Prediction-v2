class CoreStats {
  final double seasonWinPct;
  final double ppg;
  final double oppPpg;
  final double netRating;
  final double fgPct;
  final double threePtPct;
  final double ftPct;
  final double efgPct;

  CoreStats({
    required this.seasonWinPct,
    required this.ppg,
    required this.oppPpg,
    required this.netRating,
    required this.fgPct,
    required this.threePtPct,
    required this.ftPct,
    required this.efgPct,
  });

  factory CoreStats.fromJson(Map<String, dynamic> json) {
    return CoreStats(
      seasonWinPct: (json['season_win_pct'] as num).toDouble(),
      ppg: (json['ppg'] as num).toDouble(),
      oppPpg: (json['opp_ppg'] as num).toDouble(),
      netRating: (json['net_rating'] as num).toDouble(),
      fgPct: (json['fg_pct'] as num).toDouble(),
      threePtPct: (json['three_pt_pct'] as num).toDouble(),
      ftPct: (json['ft_pct'] as num).toDouble(),
      efgPct: (json['efg_pct'] as num).toDouble(),
    );
  }
}

class Efficiency {
  final double ortg;
  final double drtg;
  final double pace;
  final double tovPct;
  final double orbPct;
  final double drbPct;
  final double recentOrtg5;
  final double recentDrtg5;
  final double recentNet5;

  Efficiency({
    required this.ortg,
    required this.drtg,
    required this.pace,
    required this.tovPct,
    required this.orbPct,
    required this.drbPct,
    required this.recentOrtg5,
    required this.recentDrtg5,
    required this.recentNet5,
  });

  factory Efficiency.fromJson(Map<String, dynamic> json) {
    return Efficiency(
      ortg: (json['ortg'] as num).toDouble(),
      drtg: (json['drtg'] as num).toDouble(),
      pace: (json['pace'] as num).toDouble(),
      tovPct: (json['tov_pct'] as num).toDouble(),
      orbPct: (json['orb_pct'] as num).toDouble(),
      drbPct: (json['drb_pct'] as num).toDouble(),
      recentOrtg5: (json['recent_ortg_5'] as num).toDouble(),
      recentDrtg5: (json['recent_drtg_5'] as num).toDouble(),
      recentNet5: (json['recent_net_5'] as num).toDouble(),
    );
  }
}

class LineupBench {
  final double homeBenchPpg;
  final double awayBenchPpg;
  final double homeRotationSize;
  final double awayRotationSize;
  final double homeTop5MinutesAvg;
  final double awayTop5MinutesAvg;

  LineupBench({
    required this.homeBenchPpg,
    required this.awayBenchPpg,
    required this.homeRotationSize,
    required this.awayRotationSize,
    required this.homeTop5MinutesAvg,
    required this.awayTop5MinutesAvg,
  });

  factory LineupBench.fromJson(Map<String, dynamic> json) {
    return LineupBench(
      homeBenchPpg: (json['home_bench_ppg'] as num).toDouble(),
      awayBenchPpg: (json['away_bench_ppg'] as num).toDouble(),
      homeRotationSize: (json['home_rotation_size'] as num).toDouble(),
      awayRotationSize: (json['away_rotation_size'] as num).toDouble(),
      homeTop5MinutesAvg: (json['home_top5_minutes_avg'] as num).toDouble(),
      awayTop5MinutesAvg: (json['away_top5_minutes_avg'] as num).toDouble(),
    );
  }
}
