import 'package:get/get.dart';
import 'package:jsulima/core/models/head_to_head_nba.dart';
import 'package:jsulima/core/services/nba_prediction_service.dart';
import 'package:jsulima/core/services/nba_service.dart';

class NbaController extends GetxController {
  final NbaService _service = NbaService();

  final RxBool isLoading = false.obs;
  final Rx<HeadToHeadNba?> headToHeadData = Rx<HeadToHeadNba?>(null);
  final RxString errorMessage = ''.obs;

  final isLoadingPre = true.obs;
  final predictedWinner = ''.obs;
  final homeScore = 0.obs;
  final awayScore = 0.obs;
  final errorMessagePre = ''.obs;

  Future<void> loadHeadToHead({
    required String homeTeamId,
    required String awayTeamId,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      headToHeadData.value = null;

      final response = await _service.fetchHeadToHead(
        homeTeamId: homeTeamId,
        awayTeamId: awayTeamId,
      );

      headToHeadData.value = response;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  final service = NbaPredictionService();

  Future<void> fetchPrediction({
    required String matchDate,
    required String homeTeamId,
    required String awayTeamId,
  }) async {
    try {
      isLoadingPre(true);
      errorMessagePre('');

      final data = await service.getNbaPrediction(
        matchDate: matchDate,
        homeTeamId: homeTeamId,
        awayTeamId: awayTeamId,
      );

      final prediction = data['prediction'] as Map<String, dynamic>;

      predictedWinner.value = prediction['predicted_winner'] as String;
      homeScore.value = prediction['predicted_score']['home'] as int;
      awayScore.value = prediction['predicted_score']['away'] as int;
    } catch (e) {
      errorMessagePre.value = e.toString();
    } finally {
      isLoadingPre(false);
    }
  }

  int get winsHome => headToHeadData.value?.wins ?? 0;
  int get winsAway => headToHeadData.value?.losses ?? 0;
  int get draws => headToHeadData.value?.draws ?? 0;
  int get totalGames => headToHeadData.value?.totalMatches ?? 0;
  List<MatchHistory> get matches => headToHeadData.value?.matches ?? [];
}
