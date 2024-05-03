abstract class BaseConfig {
  String get apiUrl;
  String get imageUrl;
  String get baseUrl;
  String get socketUrl;
  String get alterEgoSocketUrl;
}

class DevConfig implements BaseConfig {
  @override
  String get baseUrl => "http://192.168.5.251/";

  @override
  String get imageUrl => "http://192.168.5.251/hero-self/public/";

  @override
  String get apiUrl => "http://192.168.5.251/hero-self/api/";

  @override
  String get socketUrl => "ws://192.168.5.251:8092/normal";
  @override
  String get alterEgoSocketUrl => "ws://192.168.5.251:8092/alter-ego";
}

class ProductionConfig implements BaseConfig {
  @override
  String get baseUrl => "https://hero-self.gologonow.tech/api/";

  @override
  String get imageUrl => "https://hero-self.gologonow.tech/public/";

  @override
  String get apiUrl => "https://hero-self.gologonow.tech/api/";

  @override
  String get socketUrl => "ws://hero-self.gologonow.tech:8092/normal";
  @override
  String get alterEgoSocketUrl => "ws://hero-self.gologonow.tech:8092/alter-ego";
}
//flutter run --dart-define=ENVIRONMENT=dev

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
