import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jsulima/features/game_details/controller/prediction_controller.dart';

class TabNavigationUfc extends StatelessWidget {
  final String team1Id;
  final String team2Id;
  final String? type;
  final String date;

  const TabNavigationUfc({
    super.key,
    required this.team1Id,
    required this.team2Id,
    this.type,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final PredictionController controller = Get.put(
      PredictionController(),
      tag: '$team1Id-$team2Id',
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!controller.hasPrediction) {
        controller.fetchPrediction(
          date: date,
          localTeamId: team1Id,
          awayTeamId: team2Id,
          weightClass: type ?? 'Welterweight',
        );
      }
      if (!controller.hasStats) {
        controller.fetchStats(localId: team1Id, awayId: team2Id);
      }
      if (!controller.hasHeadToHead) {
        controller.fetchHeadToHead(localTeamId: team1Id, awayTeamId: team2Id);
      }
    });

    return DefaultTabController(
      length: 3,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TabBar(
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
            ],
          ),

          const SizedBox(height: 24),

          SizedBox(
            height: 600,
            child: TabBarView(
              children: [
                Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFCA0101),
                      ),
                    );
                  }

                  if (controller.errorMessage.isNotEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 60,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            controller.errorMessage.value,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed:
                                () => controller.fetchPrediction(
                                  date: date,
                                  localTeamId: team1Id,
                                  awayTeamId: team2Id,
                                  weightClass: type ?? 'Welterweight',
                                ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFCA0101),
                            ),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (!controller.hasPrediction) {
                    return const Center(
                      child: Text(
                        'No prediction available',
                        style: TextStyle(fontSize: 18),
                      ),
                    );
                  }

                  return _buildPredictionContent(controller);
                }),

                Obx(() {
                  if (controller.isLoadingStats.value) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFCA0101),
                      ),
                    );
                  }

                  if (controller.statsError.isNotEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 60,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            controller.statsError.value,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed:
                                () => controller.fetchStats(
                                  localId: team1Id,
                                  awayId: team2Id,
                                ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFCA0101),
                            ),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (!controller.hasStats) {
                    return const Center(
                      child: Text(
                        'No stats available',
                        style: TextStyle(fontSize: 18, color: Colors.white70),
                      ),
                    );
                  }

                  return _buildStatsContent(controller);
                }),

                // Head to Head Tab ── NEW IMPLEMENTATION
                Obx(() {
                  if (controller.isLoadingH2H.value) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFCA0101),
                      ),
                    );
                  }

                  if (controller.h2hError.isNotEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 60,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            controller.h2hError.value,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed:
                                () => controller.fetchHeadToHead(
                                  localTeamId: team1Id,
                                  awayTeamId: team2Id,
                                ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFCA0101),
                            ),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (!controller.hasHeadToHead) {
                    return const Center(
                      child: Text(
                        'No head-to-head history available',
                        style: TextStyle(fontSize: 18, color: Colors.white70),
                      ),
                    );
                  }

                  return _buildHeadToHeadContent(controller);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPredictionContent(PredictionController controller) {
    final localName = controller.localFighterName;
    final awayName = controller.awayFighterName;

    final localProbRaw = controller.localWinProb; // e.g. "68%"
    final awayProbRaw = controller.awayWinProb;

    // Parse probabilities to numbers
    final localProb = double.tryParse(localProbRaw.replaceAll('%', '')) ?? 0.0;
    final awayProb = double.tryParse(awayProbRaw.replaceAll('%', '')) ?? 0.0;

    final isLocalFavorite = localProb > awayProb;
    final predictedWinner = isLocalFavorite ? localName : awayName;
    final confidence = (localProb > awayProb ? localProb : awayProb)
        .toStringAsFixed(0);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          // Header
          const Text(
            'FIGHT PREDICTION',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 2.0,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'AI-Powered Analysis • $date',
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 48),

          // Fighters & Probabilities
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Local Fighter (Left)
              Expanded(
                child: Column(
                  children: [
                    Text(
                      localName.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient:
                            isLocalFavorite
                                ? const LinearGradient(
                                  colors: [
                                    Color(0xFFCA0101),
                                    Color(0xFFB00000),
                                  ],
                                )
                                : null,
                        color: !isLocalFavorite ? Colors.grey[800] : null,
                        boxShadow:
                            isLocalFavorite
                                ? [
                                  BoxShadow(
                                    color: const Color(
                                      0xFFCA0101,
                                    ).withOpacity(0.5),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  ),
                                ]
                                : null,
                      ),
                      child: Text(
                        localProbRaw,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w900,
                          color:
                              isLocalFavorite ? Colors.white : Colors.grey[400],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // VS
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFCA0101), width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFCA0101).withOpacity(0.4),
                      blurRadius: 15,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: const Text(
                  'VS',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFCA0101),
                  ),
                ),
              ),

              // Away Fighter (Right)
              Expanded(
                child: Column(
                  children: [
                    Text(
                      awayName.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient:
                            !isLocalFavorite
                                ? const LinearGradient(
                                  colors: [
                                    Color(0xFFCA0101),
                                    Color(0xFFB00000),
                                  ],
                                )
                                : null,
                        color: isLocalFavorite ? Colors.grey[800] : null,
                        boxShadow:
                            !isLocalFavorite
                                ? [
                                  BoxShadow(
                                    color: const Color(
                                      0xFFCA0101,
                                    ).withOpacity(0.5),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  ),
                                ]
                                : null,
                      ),
                      child: Text(
                        awayProbRaw,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w900,
                          color:
                              !isLocalFavorite
                                  ? Colors.white
                                  : Colors.grey[400],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 60),

          // Predicted Winner Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFCA0101), Color(0xFFB00000)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFCA0101).withOpacity(0.5),
                  blurRadius: 25,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              children: [
                const Text(
                  'PREDICTED WINNER',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white70,
                    letterSpacing: 2.0,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  predictedWinner.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  '$confidence% Confidence',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 60),

          // Confidence Progress Bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Prediction Confidence',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 16),
              Stack(
                children: [
                  Container(
                    height: 28,
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor:
                        (localProb > awayProb ? localProb : awayProb) / 100,
                    child: Container(
                      height: 28,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFCA0101), Color(0xFFFF5252)],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isLocalFavorite ? localName : awayName,
                    style: const TextStyle(
                      color: Color(0xFFCA0101),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    '$confidence%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildStatsContent(PredictionController controller) {
    final local =
        controller.statsData['local_fighter'] as Map<String, dynamic>?;
    final away = controller.statsData['away_fighter'] as Map<String, dynamic>?;

    final localName = local?['name'] as String? ?? 'Unknown Fighter';
    final awayName = away?['name'] as String? ?? 'Unknown Fighter';

    int safeInt(dynamic value) =>
        (value is num
            ? value.toInt()
            : int.tryParse(value?.toString() ?? '0') ?? 0);

    final localHead = safeInt(local?['head']);
    final localBody = safeInt(local?['body']);
    final localLeg = safeInt(local?['leg']);

    final awayHead = safeInt(away?['head']);
    final awayBody = safeInt(away?['body']);
    final awayLeg = safeInt(away?['leg']);

    final hasLocalStats =
        local != null && (localHead > 0 || localBody > 0 || localLeg > 0);
    final hasAwayStats =
        away != null && (awayHead > 0 || awayBody > 0 || awayLeg > 0);

    final maxValue =
        [
          localHead,
          localBody,
          localLeg,
          awayHead,
          awayBody,
          awayLeg,
        ].reduce((a, b) => a > b ? a : b).toDouble();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  localName,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color:
                        hasLocalStats
                            ? const Color(0xFFCA0101)
                            : Colors.grey[500],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  awayName,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color:
                        hasAwayStats
                            ? const Color(0xFFCA0101)
                            : Colors.grey[500],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          _buildStatRow(
            'Head',
            localHead,
            awayHead,
            maxValue,
            hasLocalStats,
            hasAwayStats,
          ),
          const SizedBox(height: 28),
          _buildStatRow(
            'Body',
            localBody,
            awayBody,
            maxValue,
            hasLocalStats,
            hasAwayStats,
          ),
          const SizedBox(height: 28),
          _buildStatRow(
            'Leg',
            localLeg,
            awayLeg,
            maxValue,
            hasLocalStats,
            hasAwayStats,
          ),

          const SizedBox(height: 40),

          if (!hasLocalStats || !hasAwayStats)
            Center(
              child: Text(
                'Some fighter stats are not available yet',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatRow(
    String label,
    int localValue,
    int awayValue,
    double maxValue,
    bool hasLocal,
    bool hasAway,
  ) {
    final localPercent = maxValue > 0 ? localValue / maxValue : 0.0;
    final awayPercent = maxValue > 0 ? awayValue / maxValue : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              flex: (localPercent * 100).round(),
              child: Container(
                height: 32,
                decoration: BoxDecoration(
                  color: hasLocal ? const Color(0xFFCA0101) : Colors.grey[700],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: (awayPercent * 100).round(),
              child: Container(
                height: 32,
                decoration: BoxDecoration(
                  color:
                      hasAway
                          // ignore: deprecated_member_use
                          ? const Color(0xFFCA0101).withOpacity(0.65)
                          : Colors.grey[700],
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$localValue',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: hasLocal ? const Color(0xFFCA0101) : Colors.grey[500],
              ),
            ),
            Text(
              '$awayValue',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color:
                    hasAway
                        // ignore: deprecated_member_use
                        ? const Color(0xFFCA0101).withOpacity(0.7)
                        : Colors.grey[500],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeadToHeadContent(PredictionController controller) {
    final wins = controller.h2hData['wins'] as int? ?? 0;
    final losses = controller.h2hData['losses'] as int? ?? 0;
    final draws = controller.h2hData['draws'] as int? ?? 0;
    final matches = controller.h2hData['matches'] as List<dynamic>? ?? [];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Head-to-Head Record',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 32),

          // Record Summary Cards
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildRecordCard('Wins', wins, Colors.green),
              _buildRecordCard('Losses', losses, Colors.red),
              _buildRecordCard('Draws', draws, Colors.grey),
            ],
          ),

          const SizedBox(height: 40),

          if (matches.isEmpty)
            const Center(
              child: Text(
                'No previous matches between these fighters',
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
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: matches.length,
              itemBuilder: (context, index) {
                final match = matches[index];
                final date = match['date'] ?? 'Unknown Date';
                final winner = match['winner'] ?? 'Unknown';
                final method = match['method'] ?? 'Unknown';
                final round = match['round'] ?? '?';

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
                          date,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFCA0101),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Winner: $winner',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Method: $method',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                        Text(
                          'Round: $round',
                          style: const TextStyle(
                            fontSize: 14,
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
  }

  Widget _buildRecordCard(String label, int value, Color color) {
    return Column(
      children: [
        Text(
          '$value',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 16, color: Colors.white70),
        ),
      ],
    );
  }
}
