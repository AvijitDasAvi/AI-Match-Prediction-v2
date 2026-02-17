import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:jsulima/features/games/widget/custom_button_new.dart';

class PredictionContainerNew extends StatelessWidget {
  final String team1Name;
  final String team2Name;
  final String team1Image;
  final String team2Image;
  final String matchTime;
  final String matchDate;
  final String type;
  final double team1Percentage;
  final double team2Percentage;
  final String venue;
  final String aiConfidence;
  final String? matchId;
  final String team1Id;
  final String team2Id;
  final String? eventName;

  const PredictionContainerNew({
    super.key,
    required this.team1Name,
    required this.team2Name,
    required this.team1Image,
    required this.team2Image,
    required this.matchTime,
    required this.matchDate,
    required this.team1Percentage,
    required this.team2Percentage,
    required this.venue,
    required this.aiConfidence,
    required this.type,
    required this.team1Id,
    required this.team2Id,
    this.eventName,
    this.matchId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF393939),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: const Color.fromARGB(255, 255, 0, 0).withOpacity(0.2),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: const Color.fromARGB(255, 255, 0, 0),
                width: 1.5,
              ),
            ),
            child: Text(
              type,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: team1Image,
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                      placeholder:
                          (context, url) => Container(
                            height: 50,
                            width: 50,
                            color: Color(0xFF393939),
                            child: Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                      errorWidget:
                          (context, url, error) => Container(
                            height: 50,
                            width: 50,
                            color: Color(0xFF393939),
                            child: Icon(
                              Icons.sports_mma,
                              color: Colors.white70,
                              size: 30,
                            ),
                          ),
                    ),
                  ),
                  SizedBox(height: 2),
                  SizedBox(
                    width: 83,
                    child: Text(
                      team1Name,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFFEBEBEB), fontSize: 16),
                    ),
                  ),
                ],
              ),
              Spacer(),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'VS',
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    matchDate,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    matchTime,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
              Spacer(),
              Column(
                children: [
                  ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: team2Image,
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                      placeholder:
                          (context, url) => Container(
                            height: 50,
                            width: 50,
                            color: Color(0xFF393939),
                            child: Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                      errorWidget:
                          (context, url, error) => Container(
                            height: 50,
                            width: 50,
                            color: Color(0xFF393939),
                            child: Icon(
                              Icons.sports_mma,
                              color: Colors.white70,
                              size: 30,
                            ),
                          ),
                    ),
                  ),
                  SizedBox(height: 2),
                  SizedBox(
                    width: 83,
                    child: Text(
                      team2Name,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFFEBEBEB), fontSize: 16),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    team1Name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${team1Percentage.toStringAsFixed(0)}%',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      height: 1.5,
                      letterSpacing: 0,
                      color: Color(0xFFC60C30),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 4),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    team2Name,
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${team2Percentage.toStringAsFixed(0)}%',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      height: 1.5,
                      letterSpacing: 0,
                      color: Color(0xFF216AFD),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 12),
          Stack(
            children: [
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: Color(0xFF393939),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    flex: (team1Percentage).toInt(),
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(color: Color(0xFFC60C30)),
                    ),
                  ),
                  SizedBox(width: 3),
                  Expanded(
                    flex: (team2Percentage).toInt(),
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(color: Color(0xFF216AFD)),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          if (eventName != null && eventName!.isNotEmpty)
            Text(
              eventName!,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),

          SizedBox(height: 20),
          CustomButtonNew(
            team1Name: team1Name,
            team2Name: team2Name,
            team1Image: team1Image,
            team2Image: team2Image,
            matchTime: matchTime,
            team1Percentage: team1Percentage,
            team2Percentage: team2Percentage,
            venue: venue,
            aiConfidence: aiConfidence,
            matchDate: matchDate,
            team1Id: team1Id,
            team2Id: team2Id,
            type: type,
            matchId: matchId,
          ),
        ],
      ),
    );
  }
}
