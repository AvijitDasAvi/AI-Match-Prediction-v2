import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jsulima/features/game_details/controller/nba_controller.dart';

class HeadToHeadNBA extends StatelessWidget {
  final String team1Id;
  final String team2Id;

  const HeadToHeadNBA({
    super.key,
    required this.team1Id,
    required this.team2Id,
  });

  @override
  Widget build(BuildContext context) {
    final NbaController controller = Get.put(
      NbaController(),
      tag: '$team1Id-$team2Id',
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.headToHeadData.value == null &&
          !controller.isLoading.value) {
        controller.loadHeadToHead(homeTeamId: team1Id, awayTeamId: team2Id);
      }
    });

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.errorMessage.isNotEmpty) {
        return Center(
          child: Text(
            'Error: ${controller.errorMessage.value}',
            style: const TextStyle(color: Colors.red, fontSize: 16),
          ),
        );
      }

      final data = controller.headToHeadData.value;

      if (data == null) {
        return const SizedBox.shrink();
      }

      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'Head-to-Head Record',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 32),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildRecordCard(
                    'Home Wins',
                    controller.winsHome,
                    Colors.green,
                  ),
                  SizedBox(width: 10),
                  _buildRecordCard(
                    'Away Wins',
                    controller.winsAway,
                    Colors.red,
                  ),
                  SizedBox(width: 10),
                  _buildRecordCard(
                    'Draws',
                    controller.draws,
                    Colors.orangeAccent,
                  ),
                  SizedBox(width: 10),
                  _buildRecordCard(
                    'Total Games',
                    controller.totalGames,
                    Colors.blueGrey,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            if (controller.matches.isEmpty)
              const Center(
                child: Text(
                  'No previous matches between these teams',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
              )
            else ...[
              const Text(
                'Previous Matches',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              ListView.builder(
                padding: const EdgeInsets.only(top: 8),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.matches.length,
                itemBuilder: (context, index) {
                  final match = controller.matches[index];

                  return Card(
                    color: Colors.grey[900],
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            match.date,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFCA0101),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Score: ${match.score}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Winner: ${match.winner}',
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],

            const SizedBox(height: 40),
          ],
        ),
      );
    });
  }

  Widget _buildRecordCard(String title, int value, Color color) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
        // ignore: deprecated_member_use
        border: Border.all(color: color.withOpacity(0.6), width: 1.5),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, color: Colors.white70),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            '$value',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
