import 'package:flutter/material.dart';

class OverviewNba extends StatelessWidget {
  final String team1Image;
  final String team2Image;
  final String team1Name;
  final String team2Name;
  final double team1Probability;
  final double team2Probability;
  final String aiConfidence;
  final String venue;
  final String date;
  const OverviewNba({
    super.key,
    required this.team1Image,
    required this.team2Image,
    required this.team1Name,
    required this.team2Name,
    required this.team1Probability,
    required this.team2Probability,
    required this.aiConfidence,
    required this.venue,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "GAME OVERVIEW",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(date, style: TextStyle(fontSize: 16, color: Colors.grey[400])),
            const SizedBox(height: 32),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      _buildTeamLogoPlaceholder(Colors.redAccent, team1Image),
                      const SizedBox(height: 12),
                      Text(
                        team1Name,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "VS",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ),

                Expanded(
                  child: Column(
                    children: [
                      _buildTeamLogoPlaceholder(
                        const Color(0xFF1E90FF),
                        team2Image,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        team2Name,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.location_on, color: Colors.grey, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    venue,
                    style: TextStyle(fontSize: 16, color: Colors.grey[300]),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey[800]!, width: 1),
              ),
              child: Column(
                children: [
                  const Text(
                    "WIN PROBABILITY",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 28),

                  _buildProbabilityBar(
                    label: team1Name,
                    percentage: team1Probability,
                    color: Colors.redAccent,
                  ),

                  const SizedBox(height: 28),

                  _buildProbabilityBar(
                    label: team2Name,
                    percentage: team2Probability,
                    color: const Color(0xFF1E90FF),
                  ),

                  const SizedBox(height: 32),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "AI Confidence: ",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      Text(
                        " $aiConfidence%",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            Text(
              "Predictions powered by advanced AI model",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamLogoPlaceholder(Color color, String initials) {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: color.withOpacity(0.25),
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 3),
      ),
      child: Center(child: Image.network(initials, height: 40, width: 40)),
    );
  }

  Widget _buildProbabilityBar({
    required String label,
    required double percentage,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
            Text(
              "${percentage.toStringAsFixed(1)}%",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: LinearProgressIndicator(
            value: percentage / 100,
            minHeight: 14,
            backgroundColor: Colors.grey[800],
            color: color,
          ),
        ),
      ],
    );
  }
}
