import 'package:flutter/material.dart';

class BasicAppButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final double? height;
  final Color? color;
  final Color? bgColor;
  final Icon? icon;
  const BasicAppButton({
    required this.onPressed,
    required this.title,
    this.height,
    this.color,
    this.bgColor,
    this.icon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size.fromHeight(height ?? 80),
        backgroundColor:
            bgColor ??
            Theme.of(
              context,
            ).elevatedButtonTheme.style?.backgroundColor?.resolve({}),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) icon!,
          SizedBox(width: 2),
          Text(title, style: TextStyle(color: color ?? Colors.white)),
        ],
      ),
    );
  }
}
