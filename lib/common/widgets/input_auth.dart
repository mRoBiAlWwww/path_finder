import 'package:flutter/material.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';

class InputAuthButton extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final Icon? icon;
  final bool obscureText;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Color? textColor;
  final Color? bgColor;
  final Color? borderColor;

  const InputAuthButton({
    this.controller,
    this.hintText,
    this.icon,
    this.obscureText = false,
    this.suffixIcon,
    this.onChanged,
    this.onSubmitted,
    this.textColor,
    this.bgColor,
    this.borderColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        hintText: hintText ?? "",
        filled: true,
        fillColor: bgColor ?? Color(0xFFD9D9D9),
        hintStyle: TextStyle(color: textColor ?? AppColors.grayText),
        // ignore: unnecessary_null_comparison
        prefixIcon: icon != null
            ? Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: icon,
              )
            : null,
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 32,
        ),
        // border default
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: borderColor != null
              ? BorderSide(color: borderColor!, width: 2)
              : BorderSide.none,
        ),

        // border ketika enabled
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: borderColor != null
              ? BorderSide(color: borderColor!, width: 2)
              : BorderSide.none,
        ),

        // border ketika fokus
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: borderColor != null
              ? BorderSide(color: borderColor!, width: 2)
              : BorderSide.none,
        ),
      ),
    );
  }
}
