import 'package:fintrack/core/constants/assets/const_svg.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:flutter/material.dart';
import 'package:fintrack/core/utils/mesurements.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomCallButtonWidget extends StatelessWidget {
  const CustomCallButtonWidget({super.key, required this.contactNumber});

  final String contactNumber;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _makePhoneCall(contactNumber),
      child: UiUtils.getSvg(
        ConstSvgIcons.call,
        color: context.iconcolor,
        height: 22.rh(context),
        width: 22.rw(context),
      ),
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: contactNumber);
    await launchUrl(launchUri);
  }
}
