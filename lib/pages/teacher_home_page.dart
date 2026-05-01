import 'package:flutter/material.dart';
import '../widgets/teacher_drawer.dart';
import 'settings_page.dart';

const kNavy = Color(0xFF002147);
const kBurgundy = Color(0xFF8B2246);
const kSoftGrey = Color(0xFFF5F7F9);

const _upcomingLessons = [
  {'class': 'Year 10 Mathematics', 'room': 'Room 204', 'time': '08:30', 'topic': 'Algebra Basics'},
  {'class': 'Year 11 Mathematics', 'room': 'Room 204', 'time': '09:30', 'topic': 'Quadratic Equations'},
  {'class': 'Further Maths (Y12)', 'room': 'Room 210', 'time': '11:00', 'topic': 'Calculus & Limits'},
  {'class': 'Form Time',           'room': 'Room 204', 'time': '14:00', 'topic': 'PSHE / Well-being'},
];

const _teacherClasses = [
  {'name': 'Year 10 Mathematics', 'students': '24', 'pending': '15 to grade'},
  {'name': 'Year 11 Mathematics', 'students': '22', 'pending': 'All graded'},
  {'name': 'Further Maths (Y12)', 'students': '12', 'pending': '3 to grade'},
];

class TeacherHomePage extends StatelessWidget {
  const TeacherHomePage({super.key});

  final user = 'Mr. David Smith';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kNavy, // Teachers have a Navy theme
      drawer: TeacherDrawer(user: user),
      appBar: AppBar(
        backgroundColor: kNavy,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Teacher Dashboard',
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
            color: kSoftGrey,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                
                // Profile & Status Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: kNavy.withOpacity(0.1), width: 0.5),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: kNavy.withOpacity(0.1),
                        child: const Icon(Icons.person, color: kNavy, size: 30),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user,
                                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: kNavy)),
                            const SizedBox(height: 3),
                            Text('Head of Mathematics · Haileybury Astana',
                                style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                
                // Stat tiles for teacher
                Row(
                  children: const [
                    _TeacherStatTile(label: 'Classes Today', value: '4', icon: Icons.class_),
                    SizedBox(width: 10),
                    _TeacherStatTile(label: 'To Grade', value: '18', icon: Icons.fact_check, isAlert: true),
                    SizedBox(width: 10),
                    _TeacherStatTile(label: 'Meetings', value: '1', icon: Icons.group),
                  ],
                ),
                
                const SizedBox(height: 24),

                // My Classes (Horizontal Scroll)
                const Text('MY CLASSES',
                    style: TextStyle(
                      fontSize: 11,
                      color: kNavy,
                      letterSpacing: 0.8,
                      fontWeight: FontWeight.bold,
                    )),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  child: Row(
                    children: _teacherClasses.map((c) => _TeacherClassCard(classInfo: c)).toList(),
                  ),
                ),

                const SizedBox(height: 24),
                
                // Schedule
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('TODAY\'S SCHEDULE',
                        style: TextStyle(
                          fontSize: 11,
                          color: kNavy,
                          letterSpacing: 0.8,
                          fontWeight: FontWeight.bold,
                        )),
                    Text('View Calendar',
                        style: TextStyle(
                          fontSize: 11,
                          color: kBurgundy,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Timeline
                ..._upcomingLessons.asMap().entries.map((e) =>
                    _ScheduleTile(lesson: e.value, isCurrent: e.key == 0)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TeacherClassCard extends StatelessWidget {
  final Map<String, String> classInfo;
  
  const _TeacherClassCard({required this.classInfo});

  @override
  Widget build(BuildContext context) {
    bool hasPending = classInfo['pending']!.contains('grade') && !classInfo['pending']!.contains('All');
    
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kNavy.withOpacity(0.1), width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: kNavy.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.library_books, color: kNavy, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            classInfo['name']!,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: kNavy),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text('${classInfo['students']} students', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(
                hasPending ? Icons.warning_amber_rounded : Icons.check_circle_outline,
                size: 14,
                color: hasPending ? kBurgundy : Colors.green,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  classInfo['pending']!,
                  style: TextStyle(
                    fontSize: 11,
                    color: hasPending ? kBurgundy : Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScheduleTile extends StatelessWidget {
  final Map<String, String> lesson;
  final bool isCurrent;

  const _ScheduleTile({required this.lesson, required this.isCurrent});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCurrent ? kNavy : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCurrent ? kNavy : Colors.grey.withOpacity(0.15),
          width: 0.5,
        ),
        boxShadow: isCurrent ? [
          BoxShadow(
            color: kNavy.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ] : null,
      ),
      child: Row(
        children: [
          Column(
            children: [
              Text(
                lesson['time']!,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isCurrent ? Colors.white : kNavy,
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Container(
            width: 2,
            height: 40,
            decoration: BoxDecoration(
              color: isCurrent ? Colors.white30 : kNavy.withOpacity(0.1),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson['class']!,
                  style: TextStyle(
                    fontSize: 15, 
                    fontWeight: FontWeight.w600,
                    color: isCurrent ? Colors.white : kNavy,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, 
                      size: 14, 
                      color: isCurrent ? Colors.white70 : Colors.grey[600],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      lesson['room']!,
                      style: TextStyle(
                        fontSize: 12, 
                        color: isCurrent ? Colors.white70 : Colors.grey[600],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(Icons.menu_book, 
                      size: 14, 
                      color: isCurrent ? Colors.white70 : Colors.grey[600],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      lesson['topic']!,
                      style: TextStyle(
                        fontSize: 12, 
                        color: isCurrent ? Colors.white70 : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TeacherStatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final bool isAlert;

  const _TeacherStatTile({
    required this.label, 
    required this.value, 
    required this.icon,
    this.isAlert = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isAlert ? kBurgundy.withOpacity(0.3) : kNavy.withOpacity(0.1), width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, size: 20, color: isAlert ? kBurgundy : kNavy),
                if (isAlert) 
                  Container(
                    width: 8, height: 8,
                    decoration: const BoxDecoration(color: kBurgundy, shape: BoxShape.circle),
                  )
              ],
            ),
            const SizedBox(height: 12),
            Text(value,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isAlert ? kBurgundy : kNavy)),
            const SizedBox(height: 2),
            Text(label.toUpperCase(),
                style: TextStyle(
                    fontSize: 10, color: Colors.grey[600], letterSpacing: 0.5, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
