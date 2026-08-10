class ApiEndpoints {
  static const String baseUrl = 'https://codingarabic.online/api';

  // Auth
  static const String register = '/register';
  static const String login = '/login';
  static const String logout = '/logout';
  static const String sendForgetPasswordLink = '/send-forget-password-link';
  static const String checkForgetPasswordCode = '/check-forget-password-code';
  static const String resetPassword = '/reset-password';
  static const String resendVerifyLink = '/resend-verify-link';
  static const String verifyEmail = '/verify-email';
}
