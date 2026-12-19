import 'package:fintrack/core/constants/assets/const_svg.dart';
import 'package:fintrack/core/utils/mesurements.dart';

import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../themes/text/app_text.dart';

class BodyFrameWidget extends StatelessWidget {
  const BodyFrameWidget({
    super.key,
    required this.title,
    required this.widget,

    this.greeting = '',

    this.onBackTap,
    this.titleFontSize,
    this.bottomNavigationBar,
    this.isBottomInstanse = false,
    this.isProfileVisible = true,
  });
  final String title;
  final String greeting;
  final Widget widget;

  final VoidCallback? onBackTap;
  final Widget? bottomNavigationBar;
  final double? titleFontSize;
  final bool? isBottomInstanse;
  final bool? isProfileVisible;

  void _handleBack(BuildContext context) {
    //  context.read<AssignedJobProvider>().closeAllJobHistory();
    if (onBackTap != null) {
      onBackTap!();
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _handleBack(context);
        }
      },
      child: Scaffold(
        bottomNavigationBar: bottomNavigationBar,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          actions: [],
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.rh(context)),
              UiUtils.textWidgetCard(
                context: context,
                title: greeting,
                styleType: TextStyleType.mediumRegular,
                fz: titleFontSize ?? 13.rf(context),
                color: context.subTextmainColor,
              ),
              UiUtils.textWidgetCard(
                context: context,
                title: title,
                styleType: TextStyleType.headline0,
                fz: titleFontSize ?? 20.rf(context),
                color: context.textColor,
              ),
            ],
          ),
        ),

        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.rh(context)),
          child: widget,
        ),
      ),
    );
  }

  // ─── State-aware image builder ───────────────────────────────────────────────

  // static Widget _buildProfileImage(
  //   BuildContext context,
  //   SettingsProfileImageProvider provider,
  // ) {
  //   final response = provider.profileViewImageResponse;

  //   //! LOADING / INITIAL — show shimmer to avoid flash
  //   if (response.status == ApiStatus.initial ||
  //       response.status == ApiStatus.loading) {
  //     return CustomShimmer(
  //       borderRadius: 32.rf(context),
  //       height: 32.rf(context),
  //       width: 32.rf(context),
  //     );
  //   }

  //   //! LOADED — valid network image
  //   if (_hasValidProfilePicture(provider)) {
  //     return UiUtils.getNetworkImage(
  //       provider.profileNetworkImageUrl!,
  //       fit: BoxFit.cover,
  //       width: 32.rf(context),
  //       height: 32.rf(context),
  //     );
  //   }

  //   //! LOADED — no image, show placeholder
  //   return Center(
  //     child: UiUtils.getSvg(
  //       ConstSvgIcons.profile,
  //       width: 32.rf(context),
  //       height: 32.rf(context),
  //       color: context.buttonForegroundColor,
  //     ),
  //   );
  // }

  // static bool _hasValidProfilePicture(SettingsProfileImageProvider provider) {
  //   final picture =
  //       provider.profileViewImageResponse.data?.userProfile?.profilePicture;
  //   return picture != null && picture != 'null' && picture.isNotEmpty;
  // }
}

// Custom clipper for curved bottom
class CurvedBottomClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
