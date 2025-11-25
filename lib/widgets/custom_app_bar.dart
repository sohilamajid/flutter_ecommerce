import 'package:flutter/material.dart';
import 'package:flutter_iti/const.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    required this.isCenter,
    this.color, this.bottom, this.actions,
  });
  final String? title;
  final bool isCenter;
  final Color? color;
  final PreferredSizeWidget? bottom;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // backgroundColor: color ?? Colors.white,
      backgroundColor: color ?? Theme.of(context).colorScheme.surface,
      foregroundColor: Theme.of(context).colorScheme.onSurface,
      centerTitle: isCenter,
      title: Text(
        title ?? "",
        style: TextStyle(
          fontSize: 20.sp,
          color: AppColors.purpleColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      leading: InkWell(
        onTap: () => Navigator.pop(context),
        child: Icon(Icons.arrow_back_ios_new),
      ),
      bottom: bottom,
      actions: actions,
    );
  }

  // @override
  // Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Size get preferredSize {
    final bottomHeight = bottom?.preferredSize.height ?? 0;
    return Size.fromHeight(kToolbarHeight + bottomHeight);
  }
}
