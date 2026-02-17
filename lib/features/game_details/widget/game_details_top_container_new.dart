import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class GameDetailsTopContainerNew extends StatelessWidget {
  final String team1Image;
  final String team1Name;
  final String team2Image;
  final String team2Name;
  final String matchTime;
  final String matchDate;
  final double team1Per;
  final double team2Per;
  const GameDetailsTopContainerNew({
    super.key,
    required this.team1Image,
    required this.team2Image,
    required this.team1Name,
    required this.team2Name,
    required this.team1Per,
    required this.team2Per,
    required this.matchTime,
    required this.matchDate,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 380,
      width: double.infinity,
      child: Stack(
        children: [
          Image.asset(
            height: 350,
            width: MediaQuery.of(context).size.width,
            "assets/images/playground.png",
            fit: BoxFit.cover,
          ),
          Padding(
            padding: EdgeInsets.only(top: 115, left: 28, right: 28, bottom: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: team1Image,
                            height: 80,
                            width: 80,
                            fit: BoxFit.cover,
                            placeholder:
                                (context, url) => Container(
                                  height: 50,
                                  width: 50,
                                  color: Color(0xFF393939),
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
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
                            style: TextStyle(
                              color: Color(0xFFFFFFFF),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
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
                            height: 80,
                            width: 80,
                            fit: BoxFit.cover,
                            placeholder:
                                (context, url) => Container(
                                  height: 50,
                                  width: 50,
                                  color: Color(0xFF393939),
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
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
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFFFFFFF),
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16),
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
                          "${team1Per.toStringAsFixed(0)}%",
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
                          "${team2Per.toStringAsFixed(0)}%",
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
                Row(
                  children: [
                    Expanded(
                      flex: (team1Per).toInt(),
                      child: Container(
                        height: 5,
                        decoration: BoxDecoration(color: Color(0xFFC60C30)),
                      ),
                    ),
                    SizedBox(width: 3),
                    Expanded(
                      flex: (team2Per).toInt(),
                      child: Container(
                        height: 5,
                        decoration: BoxDecoration(color: Color(0xFF216AFD)),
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
  }
}
