
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

// void showCustomModal(
//   BuildContext context, {
//   required String title,
//   required String message,
//   Color? titleColor,
//   String? image,
//   bool? status,
//   String buttonText = "Continue",
//   bool forceSingleMode = true,
//   VoidCallback? onClose,
// }) async {
//   if (!context.mounted) return;
//
//   HapticFeedback.mediumImpact();
//
//   var response = await showModalBottomSheet(
//     context: context,
//     isDismissible: onClose == null,
//     showDragHandle: false,
//     builder: (BuildContext ctx) {
//       return Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             if (image != null) SvgPicture.asset(image, height: 80),
//             if (status == true) SvgPicture.asset(AppImages.success, height: 80),
//             if (status == false) SvgPicture.asset(AppImages.error, height: 80),
//             if (status != null) const SizedBox(height: 6),
//             Text(
//               title,
//               style: AppTextStyles.bold.copyWith(
//                 fontSize: FontSizes.h5(context),
//                 color:
//                     titleColor ??
//                     (status == true
//                         ? AppColors.success
//                         : status == false
//                         ? AppColors.error
//                         : AppColors.dark),
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 20),
//             Text(
//               message,
//               style: AppTextStyles.regular.copyWith(
//                 fontSize: FontSizes.h6(context),
//                 color: AppColors.dark,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 40),
//             if (onClose == null)
//               PrimaryButton(
//                 text: buttonText,
//                 onPressed: () => Navigator.pop(ctx, true),
//               ),
//             if (onClose != null && !forceSingleMode)
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 spacing: 10,
//                 children: [
//                   Expanded(
//                     child: SecondaryButton(
//                       onPressed: () => Navigator.pop(ctx, true),
//                       text: "Cancel",
//                     ),
//                   ),
//                   Expanded(
//                     child: PrimaryButton(
//                       onPressed: () {
//                         Navigator.pop(ctx, true);
//                         onClose();
//                       },
//                       text: buttonText,
//                     ),
//                   ),
//                 ],
//               ),
//             if (onClose != null && forceSingleMode)
//               PrimaryButton(
//                 text: buttonText,
//                 onPressed: () {
//                   Navigator.pop(ctx, true);
//                   onClose();
//                 },
//               ),
//           ],
//         ),
//       );
//     },
//   );
//
//   if (response == null && onClose != null) {
//     onClose();
//   }
// }
//
// void showCustomSnackBar(
//   BuildContext context, {
//   required String message,
//   VoidCallback? onClose,
// }) async {
//   if (!context.mounted) return;
//   HapticFeedback.mediumImpact();
//
//   // ScaffoldMessenger.of(context)
//   //   ..hideCurrentSnackBar()
//   //   ..showSnackBar(
//   //     SnackBar(
//   //       behavior: SnackBarBehavior.floating,
//   //       dismissDirection: DismissDirection.up,
//   //       elevation: 0,
//   //       backgroundColor: AppColors.primary,
//   //       content: Text(
//   //         message,
//   //         style: AppTextStyles.regular.copyWith(
//   //           fontSize: FontSizes.h6(context),
//   //           color: Colors.white,
//   //         ),
//   //       ),
//   //       action: onClose != null
//   //           ? SnackBarAction(
//   //               label: "Close",
//   //               textColor: AppColors.primary,
//   //               onPressed: () => onClose(),
//   //             )
//   //           : null,
//   //     ),
//   //     snackBarAnimationStyle: AnimationStyle(
//   //       curve: Curves.easeInOut,
//   //       reverseCurve: Curves.easeInOut,
//   //       duration: const Duration(milliseconds: 500),
//   //     ),
//   //   );
//   showTopSnackBar(
//     Overlay.of(context),
//     CustomSnackBar.success(
//       message: message,
//       backgroundColor: AppColors.primary,
//       icon: const SizedBox(),
//       messagePadding: EdgeInsets.zero,
//       height: kMinInteractiveDimension,
//
//       textStyle: AppTextStyles.regular.copyWith(
//         fontSize: FontSizes.h6(context),
//         color: Colors.white,
//       ),
//       textAlign: TextAlign.start,
//     ),
//     padding: Paddings.hLg(context),
//   );
//
//   if (onClose != null) {
//     onClose();
//   }
// }
