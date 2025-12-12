import 'package:flutter/material.dart';

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isLogout;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    // Default trailing is chevron right arrow
    final effectiveTrailing =
        trailing ??
        (isLogout
            ? null
            : Icon(
                Icons.chevron_right,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ));

    return ListTile(
      onTap: onTap,
      leading: Icon(
        icon,
        color: isLogout
            ? Colors.red
            : Theme.of(context).textTheme.bodyMedium?.color,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: isLogout
              ? Colors.red
              : Theme.of(context).textTheme.bodyMedium?.color,
        ),
      ),
      trailing: effectiveTrailing,
      contentPadding: EdgeInsets.zero,
    );
  }
}
