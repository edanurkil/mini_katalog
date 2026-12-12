import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// "< Back" butonlu ortak üst çubuk. Navigator.pop ile bir önceki sayfaya döner.
class BackAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BackAppBar({super.key, this.title, this.actions});

  final String? title;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      scrolledUnderElevation: 0,
      leadingWidth: 100,
      leading: TextButton.icon(
        onPressed: () => Navigator.pop(context), // Sayfadan geri çık
        icon: const Icon(Icons.chevron_left),
        label: const Text('Back'),
        style: TextButton.styleFrom(foregroundColor: AppTheme.primary),
      ),
      title: title == null
          ? null
          : Text(title!, style: const TextStyle(fontWeight: FontWeight.w600)),
      centerTitle: true,
      actions: actions,
    );
  }
}
