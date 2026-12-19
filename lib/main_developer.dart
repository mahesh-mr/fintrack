import 'package:fintrack/core/flavor/flavor_config.dart';
import 'package:fintrack/core/network/base_url.dart';
import 'package:fintrack/main.dart';

void main() async {
  FlavorConfig(flavor: Flavor.developer, baseUrl: developerUrl);
  runMainApp();
}
