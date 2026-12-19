// ignore: must_be_immutable
import 'package:fintrack/core/utils/mesurements.dart';
import 'package:fintrack/core/themes/color/color_theme_genarator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/ui_utils.dart';

class CustomTextFormWidget extends StatelessWidget {
  final String titles;
  final TextInputType textinputType;
  final int? maxline;
  final FormFieldValidator<String>? validator;
  final TextEditingController controller;
  final Function(String)? onChanged;
  final Color? borderColor;
  final String? suffix;
  final String? preffix;
  final VoidCallback? onTap;
  final VoidCallback? suffixOnTap;
  final List<TextInputFormatter>? inputFormatters;
  final Color? textColor;
  final Color? fillColor;
  final bool obscureText;
  final int? maxLength;
  final TextCapitalization? textCapitalization;
  final bool readOnly;
  final bool enableInteractiveSelection;
  final bool preventCopyPaste;
  final int nonPasswordFeild;
  final Color? suffixColor;
  final Color? preffixColor;
  final bool copy;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final int forgotpasswordType;
  final BorderRadius? borderRadius;
  final double? contentPaddingHorizontalValue;
  final double? contentPaddingverticalValue;
  final Color? cursorColor;
  final Color? hintColor;
  final bool isDense;
  final TextAlign? textAlign;
  final double? borderWidth;

  const CustomTextFormWidget({
    super.key,
    required this.controller,
    required this.textinputType,
    required this.validator,
    this.onChanged,
    this.maxline,
    required this.titles,
    this.textColor,
    this.onTap,
    this.suffixOnTap,
    this.inputFormatters,
    this.borderColor,
    this.maxLength,
    this.fillColor,
    this.textCapitalization,
    this.readOnly = false,
    this.obscureText = false,
    this.enableInteractiveSelection = true,
    this.preventCopyPaste = false,
    this.suffix,
    this.nonPasswordFeild = 1,
    this.suffixColor,
    this.copy = true,
    this.textInputAction,
    this.focusNode,
    this.forgotpasswordType = 0,
    this.borderRadius,
    this.preffix,
    this.preffixColor,
    this.contentPaddingHorizontalValue,
    this.contentPaddingverticalValue,
    this.cursorColor,
    this.hintColor,
    this.isDense = false,
    this.textAlign,
    this.borderWidth,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textAlign: textAlign ?? TextAlign.start,
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      cursorColor: cursorColor ?? context.mainColor,
      focusNode: focusNode,
      textInputAction: textInputAction ?? TextInputAction.next,
      textCapitalization: textCapitalization ?? TextCapitalization.none,
      style: TextStyle(
        color: textColor ?? context.textColor,
        fontSize: 12.rf(context),
      ),
      keyboardType: textinputType,
      readOnly: readOnly,
      maxLength: maxLength,
      onChanged: onChanged,
      maxLines: obscureText ? 1 : maxline,
      controller: controller,
      validator: validator,
      obscureText: obscureText,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        errorMaxLines: 2,
        isDense: isDense,
        counterText: "",
        suffixIcon: (suffix != null && suffix!.isNotEmpty)
            ? Padding(
                padding: EdgeInsets.all(10.rh(context)),
                child: GestureDetector(
                  onTap: suffixOnTap,
                  child: SizedBox(
                    height: 20.rh(context),
                    width: 30.rh(context),
                    child: Align(
                      alignment: Alignment.center,
                      child: UiUtils.getSvg(
                        suffix!,
                        color: suffixColor ?? context.textColor,
                        height: 15.rh(context),
                        width: 5.rh(context),
                      ),
                    ),
                  ),
                ),
              )
            : null,
        prefixIcon: (preffix != null && preffix!.isNotEmpty)
            ? Padding(
                padding: EdgeInsets.all(10.rh(context)),
                child: GestureDetector(
                  onTap: onTap,
                  child: SizedBox(
                    height: 20.rh(context),
                    width: 30.rh(context),
                    child: Align(
                      alignment: Alignment.center,
                      child: UiUtils.getSvg(
                        preffix!,
                        color: preffixColor ?? context.textColor,
                        height: 20.rh(context),
                        width: 10.rh(context),
                      ),
                    ),
                  ),
                ),
              )
            : null,
        contentPadding: EdgeInsets.symmetric(
          horizontal: contentPaddingHorizontalValue ?? 10.rh(context),
          vertical: contentPaddingverticalValue ?? 15.5.rh(context),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: forgotpasswordType == 1
              ? borderRadius!
              : BorderRadius.circular(10.rf(context)),
          borderSide: BorderSide(
            color: borderColor ?? context.textColor,
            width: borderWidth ?? 2.rw(context),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: forgotpasswordType == 1
              ? borderRadius!
              : BorderRadius.circular(10.rf(context)),
          borderSide: BorderSide(
            color: borderColor ?? context.textColor,
            width: borderWidth ?? 2.rw(context),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: forgotpasswordType == 1
              ? borderRadius!
              : BorderRadius.circular(10.rf(context)),
          borderSide: BorderSide(color: context.failureColor),
        ),
        hintText: titles,
        hintStyle: TextStyle(color: hintColor ?? context.textColor),
        fillColor: fillColor ?? context.cardColor,
        focusColor: fillColor ?? context.cardColor,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: forgotpasswordType == 1
              ? borderRadius!
              : BorderRadius.circular(10.rf(context)),
        ),
      ),
    );
  }
}
