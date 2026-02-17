import 'package:flutter/material.dart';
import 'package:jsulima/features/game_details/widget/nba/head_to_head_nba.dart';
import 'package:jsulima/features/game_details/widget/nba/nba_predict_result.dart';
import 'package:jsulima/features/game_details/widget/nba/nba_stats.dart';
import 'package:jsulima/features/game_details/widget/nba/overview_nba.dart';

class TabNavigationNba extends StatelessWidget {
  final String team1Id;
  final String team2Id;
  final String team1Name;
  final String team2Name;
  final String team1LogoUrl;
  final String team2LogoUrl;
  final double team1WinProbability;
  final double team2WinProbability;
  final String? matchId;
  final String date;
  final String aiConfidence;
  final String venue;
  const TabNavigationNba({
    super.key,
    required this.team1Id,
    required this.team2Id,
    this.matchId,
    required this.date,
    required this.team1Name,
    required this.team2Name,
    required this.team1LogoUrl,
    required this.team2LogoUrl,
    required this.team1WinProbability,
    required this.team2WinProbability,
    required this.aiConfidence,
    required this.venue,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TabBar(
            isScrollable: true,
            indicatorColor: const Color(0xFFCA0101),
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(width: 6, color: Color(0xFFCA0101)),
              insets: EdgeInsets.only(bottom: 0),
            ),
            labelColor: const Color(0xFFCA0101),
            unselectedLabelColor: const Color(0xFFABABAB),
            labelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
            tabs: const [
              Tab(text: 'Prediction'),
              Tab(text: 'Stats'),
              Tab(text: 'Head To Head'),
              Tab(text: 'Overview'),
            ],
          ),

          const SizedBox(height: 24),
          SizedBox(
            height: 600,
            child: TabBarView(
              children: [
                NbaPredictResult(
                  matchDate: date,
                  homeTeamId: team1Id,
                  awayTeamId: team2Id,
                  homeTeamName: team1Name,
                  awayTeamName: team2Name,
                ),
                NbaStats(
                  homeTeamId: team1Id,
                  awayTeamId: team2Id,
                  matchDate: date,
                  homeTeamName: team1Name,
                  awayTeamName: team2Name,
                ),

                HeadToHeadNBA(team1Id: team1Id, team2Id: team2Id),

                OverviewNba(
                  team1Image: team1LogoUrl,
                  team2Image: team2LogoUrl,
                  team1Name: team1Name,
                  team2Name: team2Name,
                  team1Probability: team1WinProbability,
                  team2Probability: team2WinProbability,
                  aiConfidence: aiConfidence,
                  venue: venue,
                  date: date,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
