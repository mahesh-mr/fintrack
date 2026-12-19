import 'dart:io';

class FlavorConfig {
  final Flavor flavor;
  final String baseUrl;

  static late FlavorConfig _instance;

  factory FlavorConfig({required Flavor flavor, required String baseUrl}) {
    _instance = FlavorConfig._internal(flavor, baseUrl);
    return _instance;
  }

  FlavorConfig._internal(this.flavor, this.baseUrl);

  static FlavorConfig get instance => _instance;

  bool get isStaging => flavor == Flavor.staging;

 String get apkDownloadUrl => isStaging
    ? 'https://staging-denco.zyromate.com/downloads/Denco.apk'
    : 'https://play.google.com/store/apps/details?id=com.zyromate.denco_mobile&pcampaignid=web_share';

String get iosDownloadUrl => 'https://apps.apple.com/in/app/denco/id6819282982';

/// Picks the right update URL for the current platform.
String get updateUrl => Platform.isIOS ? iosDownloadUrl : apkDownloadUrl;

  /// Firestore collection for employee route segments.
  /// Production: `employee` | Staging: `staging_employee` | Tester: `testing_employee` | Developer: `developer_employee`
  String get employeeCollection {
    switch (flavor) {
      case Flavor.staging:
        return 'staging_employee';
      case Flavor.demo:
        return 'testing_employee';
      case Flavor.developer:
        return 'developer_employee';
      case Flavor.production:
        return 'employee';
    }
  }

  /// Firestore collection for processed executive route data.
  /// Production: `executive_route_data` | Staging: `staging_executive_route_data` | Tester: `testing_executive_route_data` | Developer: `developper_executive_route_data`
  String get executiveRouteCollection {
    switch (flavor) {
      case Flavor.staging:
        return 'staging_executive_route_data';
      case Flavor.demo:
        return 'testing_executive_route_data';
      case Flavor.developer:
        return 'developper_executive_route_data';
      case Flavor.production:
        return 'executive_route_data';
    }
  }
}

enum Flavor { staging, production, developer, demo }
