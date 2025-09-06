import 'package:dream/editor/core/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import 'loader.dart';

class PrimaryButton extends StatelessWidget {
  final bool active;
  final bool loading;
  final String? text;
  final VoidCallback onPressed;
  final Widget? child;
  final double? width;
  final double? height;
  final Color? backgroundColor, textColor;

  const PrimaryButton({
    super.key,
    this.text,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    required this.onPressed,
    this.child,
    this.active = true,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(width ?? double.infinity, height ?? 45),
        minimumSize: Size(width ?? double.infinity, height ?? 45),
      ),
      onPressed: onPressed,
      child: !loading
          ? (child == null
                ? Text(text ?? "", style: context.textTheme.bodyLarge)
                : child!)
          : loader,
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Widget? icon;
  final double? width;
  final double? height;

  const SecondaryButton({
    super.key,
    this.text = "",
    this.icon,
    this.width,
    this.height,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      icon: Icon(IconsaxPlusLinear.arrow_right),
      style: TextButton.styleFrom(
        backgroundColor: null,
        fixedSize: Size(width ?? double.infinity, height ?? 45),
        minimumSize: Size(width ?? double.infinity, height ?? 45),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      onPressed: onPressed,
      label: Text(text, style: context.textTheme.bodyLarge),
    );
  }
}
