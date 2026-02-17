// widgets/nba_stats.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jsulima/features/game_details/controller/nba_stats_controller.dart';

class NbaStats extends GetView<NbaStatsController> {
  final String homeTeamId;
  final String awayTeamId;
  final String matchDate;
  final String homeTeamName;
  final String awayTeamName;

  const NbaStats({
    super.key,
    required this.homeTeamId,
    required this.awayTeamId,
    required this.matchDate,
    required this.homeTeamName,
    required this.awayTeamName,
  });

  @override
  Widget build(BuildContext context) {
    // Initialize controller if not already present
    Get.lazyPut(
      () => NbaStatsController(
        homeTeamId: homeTeamId,
        awayTeamId: awayTeamId,
        matchDate: matchDate,
        homeTeamName: homeTeamName,
        awayTeamName: awayTeamName,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFCA0101)),
          );
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Text(
              controller.errorMessage.value,
              style: const TextStyle(color: Colors.red, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Center(
                child: Column(
                  children: [
                    const Text(
                      'Team Stats Comparison',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${controller.homeTeamName} (Home) vs ${controller.awayTeamName} (Away)',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Core Stats
              _buildSectionTitle('Core Stats'),
              const SizedBox(height: 16),
              _buildStatsTable(
                headers: const ['Stat', 'Home', 'Away'],
                rows: [
                  _buildTableRow(
                    'Win %',
                    controller.coreHome.value!.seasonWinPct,
                    controller.coreAway.value!.seasonWinPct,
                    isPercentage: true,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'PPG',
                    controller.coreHome.value!.ppg,
                    controller.coreAway.value!.ppg,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'Opp PPG',
                    controller.coreHome.value!.oppPpg,
                    controller.coreAway.value!.oppPpg,
                    higherBetter: false,
                  ),
                  _buildTableRow(
                    'Net Rating',
                    controller.coreHome.value!.netRating,
                    controller.coreAway.value!.netRating,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'FG %',
                    controller.coreHome.value!.fgPct,
                    controller.coreAway.value!.fgPct,
                    isPercentage: true,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    '3PT %',
                    controller.coreHome.value!.threePtPct,
                    controller.coreAway.value!.threePtPct,
                    isPercentage: true,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'FT %',
                    controller.coreHome.value!.ftPct,
                    controller.coreAway.value!.ftPct,
                    isPercentage: true,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'eFG %',
                    controller.coreHome.value!.efgPct * 100,
                    controller.coreAway.value!.efgPct * 100,
                    isPercentage: true,
                    higherBetter: true,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Efficiency Stats
              _buildSectionTitle('Efficiency Stats'),
              const SizedBox(height: 16),
              _buildStatsTable(
                headers: const ['Stat', 'Home', 'Away'],
                rows: [
                  _buildTableRow(
                    'ORTG',
                    controller.efficiencyHome.value!.ortg,
                    controller.efficiencyAway.value!.ortg,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'DRTG',
                    controller.efficiencyHome.value!.drtg,
                    controller.efficiencyAway.value!.drtg,
                    higherBetter: false,
                  ),
                  _buildTableRow(
                    'Pace',
                    controller.efficiencyHome.value!.pace,
                    controller.efficiencyAway.value!.pace,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'TOV %',
                    controller.efficiencyHome.value!.tovPct,
                    controller.efficiencyAway.value!.tovPct,
                    isPercentage: true,
                    higherBetter: false,
                  ),
                  _buildTableRow(
                    'ORB %',
                    controller.efficiencyHome.value!.orbPct * 100,
                    controller.efficiencyAway.value!.orbPct * 100,
                    isPercentage: true,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'DRB %',
                    controller.efficiencyHome.value!.drbPct * 100,
                    controller.efficiencyAway.value!.drbPct * 100,
                    isPercentage: true,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'Recent ORTG (5)',
                    controller.efficiencyHome.value!.recentOrtg5,
                    controller.efficiencyAway.value!.recentOrtg5,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'Recent DRTG (5)',
                    controller.efficiencyHome.value!.recentDrtg5,
                    controller.efficiencyAway.value!.recentDrtg5,
                    higherBetter: false,
                  ),
                  _buildTableRow(
                    'Recent Net (5)',
                    controller.efficiencyHome.value!.recentNet5,
                    controller.efficiencyAway.value!.recentNet5,
                    higherBetter: true,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Lineup & Bench
              _buildSectionTitle('Lineup & Bench Stats'),
              const SizedBox(height: 16),
              _buildStatsTable(
                headers: const ['Stat', 'Home', 'Away'],
                rows: [
                  _buildTableRow(
                    'Bench PPG',
                    controller.lineupBench.value!.homeBenchPpg,
                    controller.lineupBench.value!.awayBenchPpg,
                    higherBetter: true,
                  ),
                  _buildTableRow(
                    'Rotation Size',
                    controller.lineupBench.value!.homeRotationSize,
                    controller.lineupBench.value!.awayRotationSize,
                    higherBetter: false,
                  ),
                  _buildTableRow(
                    'Top 5 Min Avg',
                    controller.lineupBench.value!.homeTop5MinutesAvg,
                    controller.lineupBench.value!.awayTop5MinutesAvg,
                    higherBetter: false,
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildStatsTable({
    required List<String> headers,
    required List<TableRow> rows,
  }) {
    return Table(
      border: TableBorder.all(
        color: Colors.white24,
        width: 1,
        borderRadius: BorderRadius.circular(8),
      ),
      columnWidths: const {
        0: FlexColumnWidth(2.2),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1),
      },
      children: [
        TableRow(
          decoration: const BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
          ),
          children:
              headers
                  .map((header) => _buildTableCell(header, isHeader: true))
                  .toList(),
        ),
        ...rows,
      ],
    );
  }

  TableRow _buildTableRow(
    String stat,
    double homeValue,
    double awayValue, {
    bool isPercentage = false,
    required bool higherBetter,
  }) {
    final String homeFormatted =
        isPercentage
            ? '${homeValue.toStringAsFixed(1)}%'
            : homeValue.toStringAsFixed(2);
    final String awayFormatted =
        isPercentage
            ? '${awayValue.toStringAsFixed(1)}%'
            : awayValue.toStringAsFixed(2);

    final bool homeBetter =
        higherBetter ? (homeValue > awayValue) : (homeValue < awayValue);
    final bool awayBetter =
        higherBetter ? (awayValue > homeValue) : (awayValue < homeValue);

    return TableRow(
      children: [
        _buildTableCell(stat),
        _buildTableCell(homeFormatted, isBetter: homeBetter),
        _buildTableCell(awayFormatted, isBetter: awayBetter),
      ],
    );
  }

  Widget _buildTableCell(
    String text, {
    bool isHeader = false,
    bool isBetter = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: isBetter ? const Color(0xFFCA0101) : Colors.white,
          fontSize: isHeader ? 15 : 14,
          fontWeight: isHeader ? FontWeight.bold : FontWeight.w500,
        ),
      ),
    );
  }
}
