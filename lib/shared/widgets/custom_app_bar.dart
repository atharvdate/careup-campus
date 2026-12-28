import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_back_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const CustomAppBar({
    super.key,
    this.showBackButton = false,
    this.onBackPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(106);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 106,
      backgroundColor: AppColors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 0,

      title: Padding(
        padding: EdgeInsets.only(
          left: showBackButton ? 8 : 20,
          right: 20,
          bottom: 16,
        ),
        child: Row(
          children: [
            if (showBackButton) ...[
              AppBackButton(onPressed: onBackPressed, size: 18),
              const SizedBox(width: 8),
            ],

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Good evening, Noura'.toUpperCase(),
                    style: AppTextStyles.greeting,
                  ),
                  const SizedBox(height: 6),
                  Text('Home', style: AppTextStyles.screenTitle),
                ],
              ),
            ),
          ],
        ),
      ),

      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: AppColors.border),
      ),
    );
  }
}
