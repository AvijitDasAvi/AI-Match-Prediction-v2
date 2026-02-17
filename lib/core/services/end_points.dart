class Urls {
  static const String baseUrl = 'http://172.83.15.114:5050';
  static const String baseUrlAi = 'http://172.83.15.114:8000';
  static const String baseUrlAi2 = 'http://172.83.15.114:8010';

  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register/send-otp';
  static const String otpVerify = '$baseUrl/auth/register/verify-otp';
  static const String confirmPassword = '$baseUrl/auth/reset-password/confirm';
  static const String forgotPassword = '$baseUrl/auth/reset-password/send-otp';
  static const String forgotOtpVerify =
      '$baseUrl/auth/reset-password/verify-otp';
  static const String paymentCheckout = '$baseUrl/payment/checkout';
  static const String getProfileInfo = '$baseUrl/users/profile';
  static const String updateProfileInfo = '$baseUrl/users/update-profile';
  static const String changePassword = '$baseUrl/auth/change-password';
  static const String googleLogin = '$baseUrl/auth/google-login';
  static const String notification = '$baseUrl/notifications';
  static const String deleteAccount = '$baseUrl/users/delete-account';

  //Version 1
  static const String getHeadToHeadPredictionMlb =
      '$baseUrlAi/predict/mlb/head-to-head-win-prediction';
  static const String getLineupMlb = '$baseUrlAi/predict/mlb/lineup';
  static const String getHeadToHeadMlb = '$baseUrlAi/predict/mlb/head_to_head';
  static const String getTopBatterPitcherMlb =
      '$baseUrlAi/predict/mlb/top_batter_pitcher';
  static const String getWinPercentagesMlb =
      '$baseUrlAi/predict/mlb/win-percentages';

  static const String getHeadToHeadPredictionNfl =
      '$baseUrlAi/predict/nfl/head-to-head-win-prediction';
  static const String getLineupNfl = '$baseUrlAi/predict/nfl/lineup';
  static const String getHeadToHeadNfl = '$baseUrlAi/predict/nfl/head_to_head';
  static const String getTopPerformerNfl =
      '$baseUrlAi/predict/nfl/top-performer';
  static const String getWinPercentagesNfl =
      '$baseUrlAi/predict/nfl/win-percentages';

  //Version 2
  static const String getUfcMatch = '$baseUrlAi2/api/v1/api/v1/ufc/schedule/';
  static const String getNbaMatch =
      '$baseUrlAi2/api/v1/api/v1/basketball/schedule/';
  static const String getUfcPrediction =
      '$baseUrlAi2/api/v1/api/v1/ufc/predict/';
  static const String getUfcStats = '$baseUrlAi2/api/v1/api/v1/ufc/stats/';
  static const String getUfcHeadToHead =
      '$baseUrlAi2/api/v1/api/v1/ufc/head_to_head/';
  static const String getNbaPrediction =
      '$baseUrlAi2/api/v1/api/v1/nba/upcoming-games/prediction';
  static const String getHeadToHead =
      '$baseUrlAi2/api/v1/api/v1/nba/head-to-head/';
  static const String getNbaStats =
      '$baseUrlAi2/api/v1/api/v1/nba/upcoming-games/stats';
}
