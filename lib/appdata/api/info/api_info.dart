class ApiInfo {
  static const API_HEADERS = {
    "Content-Type": "application/json",
    "Accept": "application/json",
  };

  static const AUTH_API_HEADERS = {"Content-Type": "application/json"};

  static const BASEURL = "https://parksy-backend.onrender.com";

  static const LOGIN_URL = "$BASEURL/api/auth/login";
  static const REGISTER_URL = "$BASEURL/api/auth/register";
  static const VERIFY_EMAIL = "$BASEURL/api/auth/verify";
  static const RESET_PASSWORD = "$BASEURL/api/auth/reset-password";
  static const FORGOT_PASSWORD = "$BASEURL/api/auth/forgot-password";
  static const RESEND_VERIFICATION = "$BASEURL/api/auth/resend-verification";
  static const RESET_PASS_TOKEN_VALIDATION =
      "$BASEURL/api/auth/validate-reset-token";

  static const Duration API_RETRY_DURATION = Duration(minutes: 2);
}
