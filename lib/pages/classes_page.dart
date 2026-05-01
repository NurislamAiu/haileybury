import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';
import 'class_detail_page.dart';

const kBurgundy = Color(0xFF8B2246);
const kNavy = Color(0xFF002147);
const kLightGrey = Color(0xFFF8F9FA);

const _classes = [
  {
    'name': 'Mathematics',
    'description': 'Advanced Algebra & Calculus',
    'teacher': 'Mr. David Smith',
    'assignments': '4',
    'color': kBurgundy,
  },
  {
    'name': 'Physics',
    'description': 'Mechanics and Thermodynamics',
    'teacher': 'Mrs. Emily Brown',
    'assignments': '2',
    'color': kNavy,
  },
  {
    'name': 'English Literature',
    'description': 'Classical Poetry & Prose',
    'teacher': 'Ms. Sarah Jenkins',
    'assignments': '1',
    'color': kBurgundy,
  },
  {
    'name': 'Computer Science',
    'description': 'Data Structures & Algorithms',
    'teacher': 'Mr. James Wilson',
    'assignments': '5',
    'color': kNavy,
  },
];

class ClassesPage extends StatelessWidget {
  const ClassesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBurgundy,
      drawer: const CustomDrawer(user: 'Timur'),
      appBar: AppBar(
        backgroundColor: kBurgundy,
        elevation: 0,
        title: const Text('Classes', 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white70),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: kLightGrey,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          itemCount: _classes.length,
          itemBuilder: (context, index) {
            return _ClassCard(classData: _classes[index]);
          },
        ),
      ),
    );
  }
}

class _ClassCard extends StatelessWidget {
  const _ClassCard({required this.classData});
  final Map<String, dynamic> classData;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ClassDetailPage(classData: classData),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        height: 165,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Top Header Part
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: classData['color'] as Color,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      classData['color'] as Color,
                      (classData['color'] as Color).withOpacity(0.85),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          classData['name']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          classData['description']!,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 13,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: Colors.white24,
                              child: const Icon(Icons.person, size: 14, color: Colors.white),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              classData['teacher']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Positioned(
                      top: 0,
                      right: 0,
                      child: Icon(Icons.more_horiz, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom Assignments Part
            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    Icon(Icons.assignment_outlined, size: 16, color: kNavy.withOpacity(0.6)),
                    const SizedBox(width: 10),
                    Text(
                      '${classData['assignments']} assignments due',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[800],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey[400]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
