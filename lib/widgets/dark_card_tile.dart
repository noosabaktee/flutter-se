import 'package:flutter/material.dart';

class DarkCardTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String avatarText;
  final Widget? trailing;
  final VoidCallback? onTap;

  const DarkCardTile({
    super.key,
    required this.title,
    this.subtitle,
    required this.avatarText,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF121B2D),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF1E88E5),
          child: Text(
            avatarText,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle!,
                style: const TextStyle(color: Colors.white60),
              ),
        trailing: trailing,
      ),
    );
  }
}
