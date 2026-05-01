import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';
import 'settings_page.dart';
import 'chat_page.dart';
import 'class_detail_page.dart';

const kBurgundy = Color(0xFF8B2246);
const kNavy = Color(0xFF002147);

const _lessons = [
  {'subject': 'Mathematics', 'room': 'Room 204', 'time': '08:30'},
  {'subject': 'English Literature',     'room': 'Room 112', 'time': '09:30'},
  {'subject': 'Physics',     'room': 'Lab 3',    'time': '10:30'},
  {'subject': 'Computer Science','room': 'Tech Room','time': '14:00'},
];

const _teachers = [
  {'name': 'Ms. Sarah Jenkins', 'role': 'English Literature'},
  {'name': 'Mr. David Smith',   'role': 'Mathematics'},
  {'name': 'Mrs. Emily Brown',  'role': 'Physics'},
  {'name': 'Mr. James Wilson',  'role': 'Computer Science'},
];

final _classes = [
  {
    'name': 'Mathematics',
    'teacher': 'Mr. David Smith',
    'description': 'Year 10',
    'color': kBurgundy,
  },
  {
    'name': 'English Literature',
    'teacher': 'Ms. Sarah Jenkins',
    'description': 'Year 10',
    'color': kBurgundy,
  },
  {
    'name': 'Physics',
    'teacher': 'Mrs. Emily Brown',
    'description': 'Year 10',
    'color': kNavy,
  },
  {
    'name': 'Computer Science',
    'teacher': 'Mr. James Wilson',
    'description': 'Year 10',
    'color': kNavy,
  },
];


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final user = 'Timur';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBurgundy,
      drawer: CustomDrawer(user: user),
      appBar: AppBar(
        backgroundColor: kBurgundy,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome back',
                style: TextStyle(fontSize: 12, color: Colors.white60, letterSpacing: 0.6)),
            Text(user,
                style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w500)),
          ],
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white70),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.white70),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: SizedBox.expand(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                // profile card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDF5F7),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: kBurgundy.withOpacity(0.12), width: 0.5),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: kBurgundy.withOpacity(0.1),
                        backgroundImage: const AssetImage('assets/profile.png'),
                        onBackgroundImageError: (_, __) {},
                        child: Icon(Icons.person_outline, color: kBurgundy, size: 30),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(user,
                              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
                          const SizedBox(height: 3),
                          Text('Year 10 · Haileybury Astana',
                              style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // stat tiles
                Row(
                  children: [
                    _StatTile(label: 'Merits', value: '20'),
                    const SizedBox(width: 10),
                    _StatTile(label: 'To do', value: '20'),
                    const SizedBox(width: 10),
                    _StatTile(label: 'Streak', value: '20d'),
                  ],
                ),
                const SizedBox(height: 24),

                // teachers section
                Text('TEACHERS',
                    style: TextStyle(
                      fontSize: 11,
                      color: kBurgundy,
                      letterSpacing: 0.8,
                      fontWeight: FontWeight.w500,
                    )),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  child: Row(
                    children: _teachers.map((t) => _TeacherTile(teacher: t)).toList(),
                  ),
                ),

                const SizedBox(height: 24),
                // timetable header
                Text('TODAY\'S TIMETABLE',
                    style: TextStyle(
                      fontSize: 11,
                      color: kBurgundy,
                      letterSpacing: 0.8,
                      fontWeight: FontWeight.w500,
                    )),
                const SizedBox(height: 12),
                // lessons
                ..._lessons.asMap().entries.map((e) =>
                    _LessonTile(lesson: e.value, isCurrent: e.key == 0)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LessonTile extends StatelessWidget {
  const _LessonTile({required this.lesson, required this.isCurrent});
  final Map<String, String> lesson;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final subject = lesson['subject'];
        if (subject == null) return;
        
        final classData = _classes.firstWhere(
          (c) => c['name'] == subject,
          orElse: () => {}, 
        );

        if (classData.isNotEmpty) {
           Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ClassDetailPage(classData: classData),
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isCurrent ? kBurgundy.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isCurrent ? kBurgundy.withOpacity(0.15) : Colors.grey.withOpacity(0.15),
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 3,
              height: 40,
              decoration: BoxDecoration(
                color: isCurrent ? kBurgundy : Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(lesson['subject']!,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 3),
                  Text(lesson['room']!,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                ],
              ),
            ),
            Text(lesson['time']!,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isCurrent ? FontWeight.w500 : FontWeight.normal,
                  color: isCurrent ? kBurgundy : Colors.grey[500],
                )),
          ],
        ),
      ),
    );
  }
}

class _TeacherTile extends StatelessWidget {
  const _TeacherTile({required this.teacher});
  final Map<String, String> teacher;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatPage(
              contactName: teacher['name']!,
              role: teacher['role']!,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFDF5F7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kBurgundy.withOpacity(0.1), width: 0.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: kBurgundy.withOpacity(0.1),
              child: Icon(Icons.person_outline, color: kBurgundy, size: 20),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  teacher['name']!,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  teacher['role']!,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFDF5F7),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: kBurgundy.withOpacity(0.12), width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label.toUpperCase(),
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFF9B4060), letterSpacing: 0.8)),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}