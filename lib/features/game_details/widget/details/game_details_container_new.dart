import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jsulima/features/game_details/controller/game_details_controller.dart';
import 'package:jsulima/features/game_details/widget/details/ai_confidence_row.dart';
import 'package:jsulima/features/game_details/widget/nba/tab_content_nba.dart';
import 'package:jsulima/features/game_details/widget/ufc/tab_content_ufc.dart';
import 'package:jsulima/features/game_details/widget/game_details_top_container_new.dart';
import 'package:jsulima/features/games/controller/game_controller.dart';

class GameDetailsContainerNew extends StatelessWidget {
  final String team1Name;
  final String team2Name;
  final String team1Image;
  final String team2Image;
  final String team1Id;
  final String team2Id;
  final String? matchId;
  final String matchTime;
  final String matchDate;
  final double team1Percentage;
  final double team2Percentage;
  final String venue;
  final String aiConfidence;
  final String? type;

  const GameDetailsContainerNew({
    super.key,
    required this.team1Percentage,
    required this.team2Percentage,
    required this.team1Name,
    required this.team2Name,
    required this.team1Image,
    required this.team2Image,
    required this.matchTime,
    required this.venue,
    required this.aiConfidence,
    required this.matchDate,
    required this.team1Id,
    required this.team2Id,
    this.type,
    this.matchId,
  });

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final GameDetailsController gameDetailsController = Get.put(
      GameDetailsController(),
    );
    final GameController buttonController = Get.find<GameController>();

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GameDetailsTopContainerNew(
            team1Image: team1Image,
            team2Image: team2Image,
            team1Name: team1Name,
            team2Name: team2Name,
            team1Per: team1Percentage,
            team2Per: team2Percentage,
            matchTime: matchTime,
            matchDate: matchDate,
          ),
          AIConfidenceRow(venue: venue, aiConfidence: aiConfidence),
          SizedBox(height: 20),
          Obx(() {
            if (buttonController.selectedButton.value == 2) {
              return TabNavigationUfc(
                team1Id: team1Id,
                team2Id: team2Id,
                type: type,
                date: matchDate,
              );
            } else if (buttonController.selectedButton.value == 3) {
              return TabNavigationNba(
                matchId: matchId,
                team1Id: team1Id,
                team2Id: team2Id,
                date: matchDate,
                team1Name: team1Name,
                team2Name: team2Name,
                team1LogoUrl: team1Image,
                team2LogoUrl: team2Image,
                team1WinProbability: team1Percentage,
                team2WinProbability: team2Percentage,
                aiConfidence: aiConfidence,
                venue: venue,
              );
            } else {
              return const SizedBox.shrink();
            }
          }),

          SizedBox(height: 50),
        ],
      ),
    );
  }
}
