import 'package:flutter/material.dart';
import '../pages/teacher_home_page.dart';
import '../pages/settings_page.dart';
import 'custom_list_tile.dart';

const kNavy = Color(0xFF002147);

class TeacherDrawer extends StatelessWidget {
  const TeacherDrawer({
    super.key,
    required this.user,
  });

  final String user;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: kNavy),
            child: Row(
              children: [
                Text(
                  user,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: const Icon(Icons.person, color: kNavy),
                ),
              ],
            ),
          ),
          CustomListTile(
            icon: Icons.home,
            text: 'Dashboard',
            onTap: () {
              Navigator.pop(context);
              // Already on dashboard, but we can handle routing if needed
            },
          ),
          CustomListTile(
            icon: Icons.class_,
            text: 'My Classes',
            onTap: () {
              Navigator.pop(context);
              // Placeholder for Teacher Classes
            },
          ),
          CustomListTile(
            icon: Icons.fact_check_outlined, 
            text: 'Grading',
            onTap: () {
              Navigator.pop(context);
            },
          ),
          CustomListTile(
            icon: Icons.calendar_month, 
            text: 'Schedule',
            onTap: () {
              Navigator.pop(context);
            },
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Image.asset('assets/logo.png', width: 150),
          ),
        ],
      ),
    );
  }
}
