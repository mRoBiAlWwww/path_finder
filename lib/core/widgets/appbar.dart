import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';

class Appbar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final bool hideBack;
  final bool action;
  final Widget? logo;

  const Appbar({
    super.key,
    this.title,
    this.action = true,
    this.hideBack = false,
    this.logo,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(25)),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white2, // putih bersih
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha((0.4 * 255).toInt()),
              offset: Offset(0, -5),
              blurRadius: 25,
              spreadRadius: 1,
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            height: preferredSize.height,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Leading / Back
                // if (!hideBack)
                //   IconButton(
                //     icon: const Icon(Icons.arrow_back, color: Colors.black),
                //     onPressed: () => Navigator.of(context).pop(),
                //   )
                // else
                //   const SizedBox(width: 48), // space placeholder
                // Title / Logo
                Expanded(
                  child: title != null
                      ? title!
                      : Padding(
                          padding: const EdgeInsets.only(left: 40),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [logo!],
                          ),
                        ),
                ),

                // Actions
                if (action)
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.notification_add_outlined,
                        color: AppColors.primary,
                        size: 28,
                      ),
                    ),
                  )
                else
                  const SizedBox(width: 48), // placeholder
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}

// class Appbar extends StatelessWidget implements PreferredSizeWidget {
//   final String title;
//   // final Widget? action;
//   final bool hideBack;
//   final bool action;
//   // final String? imageUrl;
//   final Widget? logo;
//   const Appbar({
//     super.key,
//     this.title = "",
//     this.action = true,
//     // this.action,
//     this.hideBack = false,
//     this.logo,
//     // this.imageUrl,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: const BorderRadius.vertical(bottom: Radius.circular(25)),
//       child: AppBar(
//         toolbarHeight: 300,
//         backgroundColor: AppColors.white2, // putih bersih
//         elevation: 4,
//         title: title != ""
//             ? Text(title, style: const TextStyle(color: Colors.black))
//             : Row(
//                 mainAxisSize:
//                     MainAxisSize.min, // supaya row tidak memenuhi seluruh lebar
//                 children: [
//                   SizedBox(width: 10), // geser sedikit ke kanan
//                   logo!,
//                 ],
//               ),

//         actions: action == false
//             ? null
//             : [
//                 Padding(
//                   padding: const EdgeInsets.only(right: 15, bottom: 10),
//                   child: IconButton(
//                     onPressed: () {},
//                     icon: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.notification_add_outlined,
//                           color: AppColors.primary,
//                           size: 30,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//         // leading: logo != ""
//         //     ? null
//         //     : Container(
//         //         width: 60, // lebar
//         //         height: 60, // tinggi
//         //         child: IconButton(
//         //           icon: Icon(Icons.menu),
//         //           iconSize: 32,
//         //           onPressed: () {},
//         //         ),
//         //       ),
//         // Padding(
//         //     padding: const EdgeInsets.only(left: 40),
//         //     child: Container(color: Colors.green, child: logo),
//         //   ),
//       ),
//     );
//   }

//   @override
//   Size get preferredSize => Size.fromHeight(70);
