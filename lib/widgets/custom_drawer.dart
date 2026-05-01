import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/classes_page.dart';
import '../pages/assignments_page.dart';
import '../pages/progress_page.dart';
import '../pages/live_quiz_page.dart';
import '../pages/wellbeing_page.dart';
import '../pages/ai_assistant_page.dart';
import 'custom_list_tile.dart';

final kBurgundy = Color(0xFF8B2246);

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({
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
            decoration: BoxDecoration(color: kBurgundy),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    user,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Icon(Icons.person),
                ),
              ],
            ),
          ),
          CustomListTile(
            icon: Icons.home,
            text: 'Home',
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
            },
          ),
          CustomListTile(
            icon: Icons.school,
            text: 'Classes',
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ClassesPage()),
              );
            },
          ),
          CustomListTile(
            icon: Icons.bar_chart, 
            text: 'Progress',
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ProgressPage()),
              );
            },
          ),

          CustomListTile(
            icon: Icons.home_work, 
            text: 'Assignments',
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const AssignmentsPage()),
              );
            },
          ),

          CustomListTile(
            icon: Icons.flash_on, 
            text: 'Live Quiz',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const QuizEntryPage()),
              );
            },
          ),
          CustomListTile(
            icon: Icons.favorite_outline, 
            text: 'Well-being',
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const WellbeingPage()),
              );
            },
          ),
          CustomListTile(
            icon: Icons.auto_awesome, 
            text: 'AI Assistant',
            onTap: () {
              Navigator.pop(context);
              Navigator.push( // Not pushReplacement to keep drawer stack
                context,
                MaterialPageRoute(builder: (context) => const AIAssistantPage()),
              );
            },
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Image.asset('assets/logo.png', width: 150),
          ),
        ],
      ),
    );
  }
}