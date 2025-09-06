import 'dart:math';

import 'package:dream/editor/core/extensions/build_context.dart';
import 'package:dream/editor/core/ui/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

export 'package:flutter/services.dart' show LengthLimitingTextInputFormatter;

class PhoneNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text == '') {
      return newValue;
    }

    String newText = newValue.text.replaceAll(RegExp(r'\D'), '');

    String formattedText = _groupDigits(newText);

    int selectionIndex =
        formattedText.length - (newValue.text.length - newValue.selection.end);

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: selectionIndex),
    );
  }

  String _groupDigits(String text) {
    if (text.length <= 2) {
      return text;
    }

    String firstGroup = text.substring(0, 2);
    String remainingText = text.substring(2);

    List<String> groups = [];
    for (var i = 0; i < remainingText.length; i += 3) {
      groups.add(remainingText.substring(i, min(i + 3, remainingText.length)));
    }

    return '$firstGroup ${groups.join(' ')}';
  }
}

class DateOfBirthInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String newText = newValue.text.replaceAll('/', '');
    String formattedText = '';

    if (newText.isNotEmpty) {
      formattedText += newText.substring(
        0,
        newText.length > 2 ? 2 : newText.length,
      );
    }
    if (newText.length >= 3) {
      formattedText += '/';
      formattedText += newText.substring(
        2,
        newText.length > 4 ? 4 : newText.length,
      );
    }
    if (newText.length >= 5) {
      formattedText += '/';
      formattedText += newText.substring(
        4,
        newText.length > 8 ? 8 : newText.length,
      );
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

class FourDigitGroupFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String newText = newValue.text.replaceAll(' ', '');

    StringBuffer formattedText = StringBuffer();
    for (int i = 0; i < newText.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formattedText.write(' ');
      }
      formattedText.write(newText[i]);
    }

    return TextEditingValue(
      text: formattedText.toString(),
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

class CommaInputFormatter extends TextInputFormatter {
  final NumberFormat formatter = NumberFormat.decimalPattern();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    final digitsOnly = newValue.text.replaceAll(RegExp(r'[^\d]'), '');

    final formatted = formatter.format(int.parse(digitsOnly));

    final selectionIndex =
        formatted.length - (oldValue.text.length - oldValue.selection.end);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(
        offset: selectionIndex.clamp(0, formatted.length),
      ),
    );
  }
}

class CustomTextField extends StatefulWidget {
  final Widget? prefix;
  final Widget? suffix;
  final double? prefixWidth;
  final double? suffixWidth;
  final String? hint;
  final Color? fillColor;
  final Color? borderColor;
  final EdgeInsets? padding;
  final bool obscure;
  final bool autoValidate;
  final FocusNode? focus;
  final bool autoFocus;
  final Function? onChange;
  final Function? onActionPressed;
  final Function? onValidate;
  final Function? onSave;
  final BorderRadius? radius;
  final TextEditingController controller;
  final TextInputType type;
  final TextInputAction action;
  final TextStyle? hintStyle;
  final bool readOnly;
  final bool disableFocusedBorder;
  final Color? disabledFocusedBorderColor;
  final int maxLines;
  final int? maxCharacters;
  final double? width;
  final List<TextInputFormatter> formatters;
  final String? label;
  final TextStyle? style;
  final FontWeight? hintFontWeight;

  const CustomTextField({
    super.key,
    required this.controller,
    this.formatters = const [],
    this.style,
    this.width,
    this.fillColor,
    this.borderColor,
    this.padding,
    this.hintStyle,
    this.disableFocusedBorder = false,
    this.disabledFocusedBorderColor,
    this.focus,
    this.autoFocus = false,
    this.readOnly = false,
    this.obscure = false,
    this.autoValidate = false,
    this.type = TextInputType.text,
    this.action = TextInputAction.none,
    this.onActionPressed,
    this.onChange,
    this.onValidate,
    this.onSave,
    this.radius,
    this.hint,
    this.prefix,
    this.suffix,
    this.label,
    this.hintFontWeight,
    this.prefixWidth,
    this.suffixWidth,
    this.maxLines = 1,
    this.maxCharacters,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  int count = 0, limit = 0;

  @override
  void initState() {
    super.initState();
    if (widget.maxCharacters != null) {
      limit = widget.maxCharacters!;
    }

    widget.controller.addListener(onType);
  }

  void onType() {
    if (limit != 0) {
      count = widget.controller.text.length;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppDesignSystem.spaceSm,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null)
          Text(widget.label!, style: context.textTheme.labelSmall),
        SizedBox(
          width: widget.width,
          child: TextFormField(
            autovalidateMode: widget.autoValidate
                ? AutovalidateMode.always
                : AutovalidateMode.disabled,
            maxLines: widget.maxLines,
            inputFormatters: [
              ...widget.formatters,
              if (widget.maxCharacters != null)
                LengthLimitingTextInputFormatter(widget.maxCharacters),
            ],
            focusNode: widget.focus,
            autofocus: widget.autoFocus,
            controller: widget.controller,
            obscureText: widget.obscure,
            keyboardType: widget.type,
            textInputAction: widget.action,
            readOnly: widget.readOnly,
            onEditingComplete: () {
              if (widget.onActionPressed != null) {
                widget.onActionPressed!(widget.controller.text);
              }
            },
            decoration: InputDecoration(
              errorMaxLines: 1,
              filled: true,

              prefixIcon: widget.prefix != null
                  ? SizedBox(
                      height: kMinInteractiveDimension,
                      width: widget.prefixWidth ?? kMinInteractiveDimension,
                      child: Center(child: widget.prefix),
                    )
                  : null,
              suffixIcon: widget.suffix != null
                  ? SizedBox(
                      height: kMinInteractiveDimension,
                      width: widget.suffixWidth ?? kMinInteractiveDimension,
                      child: Center(child: widget.suffix),
                    )
                  : null,

              hintText: widget.hint,
            ),
            onChanged: (value) {
              if (widget.onChange == null) return;
              widget.onChange!(value);
            },
            validator: (value) {
              if (widget.onValidate == null) return null;
              return widget.onValidate!(value);
            },
            onSaved: (value) {
              if (widget.onSave == null) return;
              widget.onSave!(value);
            },
          ),
        ),
      ],
    );
  }
}
