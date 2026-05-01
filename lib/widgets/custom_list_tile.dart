import 'package:flutter/material.dart';

const kBurgundy = Color(0xFF8B2246);
const kBurgundyLight = Color(0x1A8B2246);

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    required this.icon,
    required this.text,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).dividerColor.withOpacity(0.15),
          width: 0.5,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: kBurgundyLight,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: kBurgundy, size: 18),
        ),
        title: Text(
          text,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: Colors.grey.withOpacity(0.4),
          size: 20,
        ),
        onTap: onTap ?? () => Navigator.pop(context),
      ),
    );
  }
}