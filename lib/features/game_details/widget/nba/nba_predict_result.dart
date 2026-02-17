import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jsulima/core/utils/constants/icon_path.dart';
import 'package:jsulima/features/game_details/controller/nba_controller.dart';

class NbaPredictResult extends StatelessWidget {
  final String matchDate;
  final String homeTeamId;
  final String awayTeamId;
  final String homeTeamName;
  final String awayTeamName;

  const NbaPredictResult({
    super.key,
    required this.matchDate,
    required this.homeTeamId,
    required this.awayTeamId,
    required this.homeTeamName,
    required this.awayTeamName,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NbaController(), tag: '$homeTeamId-$awayTeamId');

    // Fetch data only once when widget is created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchPrediction(
        matchDate: matchDate,
        homeTeamId: homeTeamId,
        awayTeamId: awayTeamId,
      );
    });

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.amber),
          );
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Text(
              controller.errorMessage.value,
              style: const TextStyle(color: Colors.red, fontSize: 18),
            ),
          );
        }

        final winner = controller.predictedWinner.value;
        final isHomeWinner = winner == homeTeamName;
        final isAwayWinner = winner == awayTeamName;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              const Text(
                "Match Prediction Result",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 20),

              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF161B22),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        // ignore: deprecated_member_use
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: _buildTeamWidget(
                      teamName: isHomeWinner ? homeTeamName : awayTeamName,
                      isWinner: true,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 28,
                  horizontal: 32,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D1117),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    // ignore: deprecated_member_use
                    color: Colors.amber.shade700.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  children: [
                    const Text(
                      "Predicted Final Score",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 28),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                homeTeamName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white70,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '${controller.homeScore.value}',
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w900,
                                  color:
                                      isHomeWinner ? Colors.green : Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Column(
                          children: [
                            const Text(
                              "VS",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white54,
                              ),
                            ),
                            const SizedBox(height: 16),
                            if (isHomeWinner || isAwayWinner)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  // ignore: deprecated_member_use
                                  color: Colors.green.shade700.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.green.shade400,
                                    width: 2,
                                  ),
                                ),
                                child: const Text(
                                  "WIN",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ),
                          ],
                        ),

                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                awayTeamName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '${controller.awayScore.value}',
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w900,
                                  color:
                                      isAwayWinner ? Colors.green : Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildTeamWidget({required String teamName, required bool isWinner}) {
    return Column(
      children: [
        Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors:
                  isWinner
                      ? [Colors.green.shade400, Colors.green.shade600]
                      : [Colors.grey.shade700, Colors.grey.shade900],
            ),
            border: Border.all(
              color: isWinner ? Colors.amber.shade400 : Colors.grey,
              width: 4,
            ),
            boxShadow: [
              BoxShadow(
                color:
                    isWinner
                        // ignore: deprecated_member_use
                        ? Colors.amber.withOpacity(0.5)
                        // ignore: deprecated_member_use
                        : Colors.black.withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: isWinner ? 5 : 2,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Image.asset(
              IconPath.winLogo,
              // use your placeholder
              fit: BoxFit.contain,
              errorBuilder:
                  (context, error, stackTrace) =>
                      const Icon(Icons.error, color: Colors.red, size: 50),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          teamName,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: isWinner ? Colors.amber.shade400 : Colors.white70,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        if (isWinner)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.amber.shade600,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Text(
              "WINNER",
              style: TextStyle(
                color: Colors.black87,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
      ],
    );
  }
}
