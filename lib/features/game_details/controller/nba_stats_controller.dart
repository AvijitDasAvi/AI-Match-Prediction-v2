import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:jsulima/core/models/core_stats.dart';
import 'package:jsulima/core/services/end_points.dart';

class NbaStatsController extends GetxController {
  final String homeTeamId;
  final String awayTeamId;
  final String matchDate;
  final String homeTeamName;
  final String awayTeamName;

  NbaStatsController({
    required this.homeTeamId,
    required this.awayTeamId,
    required this.matchDate,
    required this.homeTeamName,
    required this.awayTeamName,
  });

  final RxBool isLoading = true.obs;
  final Rx<CoreStats?> coreHome = Rx<CoreStats?>(null);
  final Rx<CoreStats?> coreAway = Rx<CoreStats?>(null);
  final Rx<Efficiency?> efficiencyHome = Rx<Efficiency?>(null);
  final Rx<Efficiency?> efficiencyAway = Rx<Efficiency?>(null);
  final Rx<LineupBench?> lineupBench = Rx<LineupBench?>(null);
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchStats();
  }

  Future<void> fetchStats() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final url = Uri.parse(
        '${Urls.getNbaStats}'
        '?match_date=$matchDate&'
        'home_team_id=$homeTeamId&'
        'away_team_id=$awayTeamId',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;

        coreHome.value = CoreStats.fromJson(jsonData['core_home']);
        coreAway.value = CoreStats.fromJson(jsonData['core_away']);
        efficiencyHome.value = Efficiency.fromJson(jsonData['efficiency_home']);
        efficiencyAway.value = Efficiency.fromJson(jsonData['efficiency_away']);
        lineupBench.value = LineupBench.fromJson(jsonData['lineup_bench']);
      } else {
        errorMessage.value = 'Failed to load stats: ${response.statusCode}';
      }
    } catch (e) {
      errorMessage.value = 'Error fetching stats: $e';
    } finally {
      isLoading.value = false;
    }
  }
}
