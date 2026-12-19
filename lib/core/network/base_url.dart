import 'package:fintrack/core/flavor/flavor_config.dart';

class BaseUrl {
  static String get basePathUrl => FlavorConfig.instance.baseUrl;

  // // RazorPay Configuration
  // static const String razorpayBaseUrl = "https://api.razorpay.com/v1/";
  // static const String razorpayKey = "rzp_test_A9ubMHAbJUiG5R";
  // static const String razorpaySecretKey = "p60b8s13tl9GJwfFWACVGOXT";
}

//const stagingUrl = 'https://denco.developer.zyromate.com/api/';
const mainUrl = "https://denco.zyromate.com/api/";
const stagingUrl = "https://staging-denco.zyromate.com/api/";
const developerUrl = "https://denco.developer.zyromate.com/api/";
const testerUrl = "https://testing-demo.zyromate.com/api/";
