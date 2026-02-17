import 'package:get/get.dart';
import 'package:jsulima/core/services/ufc_service.dart';

class PredictionController extends GetxController {
  final UFCService _service = UFCService();

  final RxBool isLoading = false.obs;
  final RxMap<String, dynamic> predictionData = <String, dynamic>{}.obs;
  final RxString errorMessage = ''.obs;

  final RxBool isLoadingStats = false.obs;
  final RxMap<String, dynamic> statsData = <String, dynamic>{}.obs;
  final RxString statsError = ''.obs;

  final RxBool isLoadingH2H = false.obs;
  final RxMap<String, dynamic> h2hData = RxMap<String, dynamic>();
  final RxString h2hError = ''.obs;

  Future<void> fetchPrediction({
    required String date,
    required String localTeamId,
    required String awayTeamId,
    required String weightClass,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      predictionData.clear();

      final data = await _service.getUFCPrediction(
        date: date,
        localTeamId: localTeamId,
        awayTeamId: awayTeamId,
        weightClass: weightClass,
      );

      predictionData.value = data;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchStats({
    required String localId,
    required String awayId,
  }) async {
    try {
      isLoadingStats.value = true;
      statsError.value = '';
      statsData.clear();

      final data = await _service.getUFCStats(localId: localId, awayId: awayId);

      statsData.value = (data['data'] as Map<String, dynamic>?) ?? {};
    } catch (e) {
      statsError.value = e.toString();
    } finally {
      isLoadingStats.value = false;
    }
  }

  Future<void> fetchHeadToHead({
    required String localTeamId,
    required String awayTeamId,
  }) async {
    try {
      isLoadingH2H.value = true;
      h2hError.value = '';
      h2hData.clear();

      final data = await _service.getUFCHeadToHead(
        localTeamId: localTeamId,
        awayTeamId: awayTeamId,
      );

      h2hData.value = data;
    } catch (e) {
      h2hError.value = e.toString();
    } finally {
      isLoadingH2H.value = false;
    }
  }

  String get localFighterName =>
      predictionData['match']?['localteam']?['name'] ?? 'Unknown';
  String get awayFighterName =>
      predictionData['match']?['awayteam']?['name'] ?? 'Unknown';

  String get localWinProb =>
      predictionData['match']?['localteam']?['win_probability'] ?? '0%';
  String get awayWinProb =>
      predictionData['match']?['awayteam']?['win_probability'] ?? '0%';

  bool get hasPrediction => predictionData.isNotEmpty;

  bool get hasStats => statsData.isNotEmpty;
  bool get hasHeadToHead => h2hData.isNotEmpty;
}
