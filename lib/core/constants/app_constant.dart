class AppConstant {
  static const String _apiKey = '';
  static const String _apiDevURL = '';
  static const String _apiProdURL = '';
  static const String _apiVersion = '';
  static const String _apiEnvironment = 'development';

  static String get apiKey => _apiKey;
  static String get apiBaseURL =>
      _apiEnvironment == 'development' ? _apiDevURL : _apiProdURL;
  static String get apiVersion => _apiVersion;
  static String get apiEnvironment => _apiEnvironment;
}
