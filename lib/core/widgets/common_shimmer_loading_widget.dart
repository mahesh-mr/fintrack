// import 'package:fintrack/core/utils/mesurements.dart';
// import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
// import 'package:flutter/material.dart';
// import 'package:shimmer/shimmer.dart';

// class CommonShimmerLoadingWidget extends StatelessWidget {
//   final int? count;
//   const CommonShimmerLoadingWidget({super.key, this.count = 7});

//   @override
//   Widget build(BuildContext context) {
//     return MediaQuery.removePadding(
//       removeTop: true,
//       context: context,
//       child: ListView.separated(
//         physics: const NeverScrollableScrollPhysics(),
//         shrinkWrap: true,
//         itemBuilder: (context, index) {
//           return Padding(
//             padding: EdgeInsets.symmetric(horizontal: 8.rw(context)),
//             child: SizedBox(
//               // height: 100.rh(context),
//               width: 250.rw(context),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   CustomShimmer(height: 63.rh(context), width: 63.rh(context)),
//                   SizedBox(width: 0.rw(context)),
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       CustomShimmer(
//                         height: 15.rh(context),
//                         width: 250.rw(context),
//                       ),
//                       SizedBox(height: 5.rh(context)),
//                       CustomShimmer(
//                         height: 15.rh(context),
//                         width: 250.rw(context),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//         separatorBuilder: (context, index) => SizedBox(height: 10.rh(context)),
//         itemCount: count!,
//       ),
//     );
//   }
// }

// class CustomShimmer extends StatelessWidget {
//   final double? height;
//   final double? width;
//   final double? borderRadius;
//   final EdgeInsetsGeometry? margin;
//   const CustomShimmer({
//     super.key,
//     this.height,
//     this.width,
//     this.borderRadius,
//     this.margin,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Shimmer.fromColors(
//       baseColor: context.shimmerBaseColor,
//       highlightColor: context.shimmerHighlightColor,
//       child: Container(
//         width: width,
//         margin: margin,
//         height: height ?? 10.rh(context),
//         decoration: BoxDecoration(
//           color: context.shimmerBaseColor,
//           borderRadius: BorderRadius.circular(borderRadius ?? 10.rw(context)),
//         ),
//       ),
//     );
//   }
// }
