import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:flutter/material.dart';

class ContainerFrameWidget extends StatelessWidget {
  const ContainerFrameWidget({
    super.key,
    required this.widget,
    this.padding,
    this.onInternetFromRefresh,
  });

  final Widget widget;
  final double? padding;
  final Future<void> Function()? onInternetFromRefresh;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10.rh(context)),
      padding: EdgeInsets.all(padding ?? 10.rh(context)),
      width: double.infinity,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            offset: const Offset(0, -4),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
        color: context.cardColor,
        borderRadius: BorderRadius.circular(26.rf(context)),
      ),
      child: widget,
    );
  }
}
