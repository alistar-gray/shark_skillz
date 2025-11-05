abstract class BaseConfig {
  String get apiUrl;
  String get imageUrl;
  String get baseUrl;
  String get socketUrl;
  String get audioUrl;
}

class DevConfig implements BaseConfig {
  // @override
  // String get baseUrl => "https://sharkskillz-backend.gologonow.app/api/";

  // @override
  // String get imageUrl =>
  //     "https://sharkskillz-backend.gologonow.app/hero-self/public/";

  // @override
  // String get apiUrl =>
  //     "https://sharkskillz-backend.gologonow.app/hero-self/api/";

  // @override
  // String get socketUrl => "https://sharkskillz-backend.gologonow.app:9010";

  // @override
  // String get audioUrl => "https://sharkskillz-backend.gologonow.app/storage/";

  @override
  String get baseUrl => "https://api.sharkskillz.com/api/";

  @override
  String get imageUrl => "https://api.sharkskillz.com/hero-self/public/";

  @override
  String get apiUrl => "https://api.sharkskillz.com/hero-self/api/";

  @override
  String get socketUrl => "https://api.sharkskillz.com:9010";

  @override
  String get audioUrl => "https://api.sharkskillz.com/storage/";
}

class ProductionConfig implements BaseConfig {
  // @override
  // String get baseUrl => "https://sharkskillz-backend.gologonow.app/api/";

  // @override
  // String get imageUrl => "https://sharkskillz-backend.gologonow.app/";

  // @override
  // String get apiUrl => "https://sharkskillz-backend.gologonow.app/api/";

  // @override
  // String get socketUrl => "https://sharkskillz-backend.gologonow.app:9010";

  // @override
  // String get audioUrl => "https://sharkskillz-backend.gologonow.app/storage/";

  @override
  String get baseUrl => "https://api.sharkskillz.com/api/";

  @override
  String get imageUrl => "https://api.sharkskillz.com/public/";

  @override
  String get apiUrl => "https://api.sharkskillz.com/api/";

  @override
  String get socketUrl => "https://api.sharkskillz.com:9010";

  @override
  String get audioUrl => "https://api.sharkskillz.com/storage/";
}

class Environment {
  factory Environment() {
    return _singleton;
  }

  Environment._internal();

  static final Environment _singleton = Environment._internal();

  static const String dev = 'dev';
  static const String production = 'production';

  late BaseConfig config;

  initConfig(String environment) {
    config = _getConfig(environment);
  }

  BaseConfig _getConfig(String environment) {
    switch (environment) {
      case Environment.production:
        return ProductionConfig();
      default:
        return DevConfig();
    }
  }
}
