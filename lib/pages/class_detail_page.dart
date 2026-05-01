import 'package:flutter/material.dart';

const kBurgundy = Color(0xFF8B2246);
const kNavy = Color(0xFF002147);
const kSoftGrey = Color(0xFFF5F7F9);
const kTextDark = Color(0xFF2D3436);

// Mock data for assignments split by teacher/class
final Map<String, List<Map<String, dynamic>>> _teacherWork = {
  'Mr. David Smith': [
    {
      'topic': 'Algebra & functions',
      'items': [
        {'title': 'Quadratic Equations Quiz', 'due': 'Due tomorrow', 'type': 'assignment'},
        {'title': 'Polynomials Worksheet', 'due': 'Due Fri', 'type': 'assignment'},
      ]
    },
    {
      'topic': 'Calculus',
      'items': [
        {'title': 'Introduction to Derivatives', 'due': 'Material', 'type': 'material'},
        {'title': 'Chain Rule Practice', 'due': 'Due Oct 30', 'type': 'assignment'},
      ]
    }
  ],
  'Mrs. Emily Brown': [
    {
      'topic': 'Thermodynamics',
      'items': [
        {'title': 'First Law of Thermo Quiz', 'due': 'Due in 2 days', 'type': 'assignment'},
        {'title': 'Heat Transfer Lab Report', 'due': 'Due Monday', 'type': 'assignment'},
      ]
    },
    {
      'topic': 'Mechanics',
      'items': [
        {'title': 'Vector Analysis Video', 'due': 'Material', 'type': 'material'},
      ]
    }
  ],
  'Ms. Sarah Jenkins': [
    {
      'topic': 'Poetry',
      'items': [
        {'title': 'Analysis of "The Road Not Taken"', 'due': 'Due tomorrow', 'type': 'assignment'},
        {'title': 'Sonnet Structure Guide', 'due': 'Material', 'type': 'material'},
      ]
    }
  ],
  'Mr. James Wilson': [
    {
      'topic': 'Algorithms',
      'items': [
        {'title': 'Sorting Algorithms - Big O', 'due': 'Due Fri', 'type': 'assignment'},
        {'title': 'Recursion Exercises', 'due': 'Due Nov 2', 'type': 'assignment'},
      ]
    },
    {
      'topic': 'Data Structures',
      'items': [
        {'title': 'Linked Lists Implementation', 'due': 'Material', 'type': 'material'},
      ]
    }
  ],
};

class ClassDetailPage extends StatefulWidget {
  final Map<String, dynamic> classData;

  const ClassDetailPage({super.key, required this.classData});

  @override
  State<ClassDetailPage> createState() => _ClassDetailPageState();
}

class _ClassDetailPageState extends State<ClassDetailPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final classColor = widget.classData['color'] as Color;
    final teacherName = widget.classData['teacher'] as String;

    return Scaffold(
      backgroundColor: kSoftGrey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: kNavy),
        title: Text(
          widget.classData['name'],
          style: const TextStyle(
            color: kNavy,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.5,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: kBurgundy,
          unselectedLabelColor: kNavy.withOpacity(0.5),
          indicatorColor: kBurgundy,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          tabs: const [
            Tab(text: 'Stream'),
            Tab(text: 'Classwork'),
            Tab(text: 'People'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _StreamTab(classData: widget.classData, classColor: classColor),
          _ClassworkTab(teacherName: teacherName),
          _PeopleTab(classData: widget.classData),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: kBurgundy,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _StreamTab extends StatelessWidget {
  final Map<String, dynamic> classData;
  final Color classColor;
  const _StreamTab({required this.classData, required this.classColor});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          height: 140,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [classColor, classColor.withOpacity(0.8)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(classData['name'], style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              Text(classData['description'], style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _StreamItem(author: classData['teacher'], date: 'Yesterday', content: 'New materials for this week have been posted.'),
      ],
    );
  }
}

class _ClassworkTab extends StatelessWidget {
  final String teacherName;
  const _ClassworkTab({required this.teacherName});

  @override
  Widget build(BuildContext context) {
    // Fallback if teacher not found in mock data
    final topics = _teacherWork[teacherName] ?? [
      {
        'topic': 'General',
        'items': [
          {'title': 'Course Overview', 'due': 'Material', 'type': 'material'},
        ]
      }
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: topics.length,
      itemBuilder: (context, index) {
        final section = topics[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionHeader(title: section['topic']),
            ... (section['items'] as List).map((item) => _WorkItem(
              title: item['title'],
              subtitle: item['due'],
              icon: item['type'] == 'assignment' ? Icons.assignment : Icons.book,
              color: item['type'] == 'assignment' ? kBurgundy : kNavy,
            )),
            const SizedBox(height: 24),
          ],
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kNavy)),
          Container(margin: const EdgeInsets.only(top: 4), height: 2, width: 40, color: kBurgundy),
        ],
      ),
    );
  }
}

class _WorkItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _WorkItem({required this.title, required this.subtitle, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.black.withOpacity(0.05)),
      ),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color, size: 20)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: kNavy, fontSize: 15)),
        subtitle: Text(subtitle, style: TextStyle(color: kNavy.withOpacity(0.5), fontSize: 12)),
        trailing: const Icon(Icons.chevron_right, size: 18, color: Colors.grey),
      ),
    );
  }
}

class _StreamItem extends StatelessWidget {
  final String author;
  final String date;
  final String content;

  const _StreamItem({required this.author, required this.date, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(backgroundColor: kNavy.withOpacity(0.1), child: const Icon(Icons.person, color: kNavy, size: 18)),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(author, style: const TextStyle(fontWeight: FontWeight.bold, color: kNavy)),
                  Text(date, style: TextStyle(fontSize: 12, color: kNavy.withOpacity(0.5))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(content, style: const TextStyle(color: kTextDark, fontSize: 14)),
        ],
      ),
    );
  }
}

class _PeopleTab extends StatelessWidget {
  final Map<String, dynamic> classData;
  const _PeopleTab({required this.classData});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text('Teachers', style: TextStyle(fontSize: 20, color: kNavy, fontWeight: FontWeight.bold)),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const CircleAvatar(backgroundColor: kBurgundy, child: Icon(Icons.person, color: Colors.white)),
          title: Text(classData['teacher'], style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 24),
        const Text('Classmates', style: TextStyle(fontSize: 20, color: kNavy, fontWeight: FontWeight.bold)),
        ...List.generate(5, (i) => ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(backgroundColor: kNavy.withOpacity(0.1), child: const Icon(Icons.person_outline, color: kNavy)),
          title: Text('Student ${i + 1}'),
        )),
      ],
    );
  }
}
