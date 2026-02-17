import 'package:get/get.dart';

class GamesSearchController extends GetxController {
  var searchQuery = ''.obs;

  var filteredNflGames = <Map<String, dynamic>>[].obs;
  var filteredMlbGames = <Map<String, dynamic>>[].obs;
  var filteredUfaGames = <Map<String, dynamic>>[].obs;
  var filteredNbaGames = <Map<String, dynamic>>[].obs;

  var allNflGames = <Map<String, dynamic>>[].obs;
  var allMlbGames = <Map<String, dynamic>>[].obs;
  var allUfaGames = <Map<String, dynamic>>[].obs;
  var allNbaGames = <Map<String, dynamic>>[].obs;

  void updateSearchQuery(String query) {
    searchQuery.value = query.trim().toLowerCase();
    filterGames();
  }

  void filterGames() {
    final query = searchQuery.value;

    if (query.isEmpty) {
      filteredNflGames.assignAll(allNflGames);
      filteredMlbGames.assignAll(allMlbGames);
      filteredUfaGames.assignAll(allUfaGames);
      filteredNbaGames.assignAll(allNbaGames);
    } else {
      bool contains(Map<String, dynamic> game, String key) {
        final value = game[key] as String?;
        return value?.toLowerCase().contains(query) ?? false;
      }

      filteredNflGames.assignAll(
        allNflGames
            .where((g) => contains(g, 'team1Name') || contains(g, 'team2Name'))
            .toList(),
      );
      filteredMlbGames.assignAll(
        allMlbGames
            .where((g) => contains(g, 'team1Name') || contains(g, 'team2Name'))
            .toList(),
      );

      filteredUfaGames.assignAll(
        allUfaGames
            .where((g) => contains(g, 'team1Name') || contains(g, 'team2Name'))
            .toList(),
      );

      filteredNbaGames.assignAll(
        allNbaGames.where((game) {
          final team1Name = (game['team1Name'] as String?)?.toLowerCase() ?? '';
          final team2Name = (game['team2Name'] as String?)?.toLowerCase() ?? '';
          return team1Name.contains(searchQuery.value) ||
              team2Name.contains(searchQuery.value);
        }).toList(),
      );
    }
  }

  void updateGameLists(
    List<Map<String, dynamic>> nflGames,
    List<Map<String, dynamic>> mlbGames,
  ) {
    allNflGames.assignAll(nflGames);
    allMlbGames.assignAll(mlbGames);
    filterGames();
  }

  void updateUfaList(List<Map<String, dynamic>> ufaGames) {
    allUfaGames.assignAll(ufaGames);
    filterGames();
  }

  void updateNbaList(List<Map<String, dynamic>> nbaGames) {
    allNbaGames.assignAll(nbaGames);
    filterGames();
  }

  void clearSearch() {
    searchQuery.value = '';
    filterGames();
  }

  void clearAll() {
    searchQuery.value = '';
    allNflGames.clear();
    allMlbGames.clear();
    allUfaGames.clear();
    allNbaGames.clear();
    filteredNflGames.clear();
    filteredMlbGames.clear();
    filteredUfaGames.clear();
    filteredNbaGames.clear();
  }
}
