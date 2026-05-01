import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';
import 'assignment_detail_page.dart';

const kBurgundy = Color(0xFF8B2246);
const kNavy = Color(0xFF002147);
const kSoftGrey = Color(0xFFF5F7F9);

class AssignmentsPage extends StatelessWidget {
  const AssignmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: kSoftGrey,
        drawer: const CustomDrawer(user: 'Timur'),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: kNavy),
          title: const Text(
            'Assignments',
            style: TextStyle(
              color: kNavy,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
            ),
          ),
          bottom: TabBar(
            labelColor: kBurgundy,
            unselectedLabelColor: kNavy.withOpacity(0.5),
            indicatorColor: kBurgundy,
            indicatorWeight: 3,
            labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            tabs: const [
              Tab(text: 'To do'),
              Tab(text: 'Missing'),
              Tab(text: 'Done'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _ToDoTab(),
            _MissingTab(),
            _DoneTab(),
          ],
        ),
      ),
    );
  }
}

class _ToDoTab extends StatelessWidget {
  const _ToDoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _SectionHeader(title: 'This week'),
        _AssignmentCard(
          className: 'Mathematics',
          title: 'Quadratic Equations Quiz',
          dueDate: 'Due Tomorrow, 23:59',
          classColor: kBurgundy,
        ),
        _AssignmentCard(
          className: 'English Literature',
          title: 'Analysis of "The Road Not Taken"',
          dueDate: 'Due Tomorrow, 15:00',
          classColor: kBurgundy,
        ),
        _AssignmentCard(
          className: 'Physics',
          title: 'First Law of Thermo Quiz',
          dueDate: 'Due Friday, 09:00',
          classColor: kNavy,
        ),
        const SizedBox(height: 24),
        _SectionHeader(title: 'Next week'),
        _AssignmentCard(
          className: 'Computer Science',
          title: 'Sorting Algorithms - Big O',
          dueDate: 'Due Nov 2, 23:59',
          classColor: kNavy,
        ),
        _AssignmentCard(
          className: 'Physics',
          title: 'Heat Transfer Lab Report',
          dueDate: 'Due Nov 4, 08:30',
          classColor: kNavy,
        ),
      ],
    );
  }
}

class _MissingTab extends StatelessWidget {
  const _MissingTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _SectionHeader(title: 'Earlier this month', isMissing: true),
        _AssignmentCard(
          className: 'Mathematics',
          title: 'Functions Worksheet',
          dueDate: 'Due Oct 15',
          classColor: kBurgundy,
          isMissing: true,
        ),
      ],
    );
  }
}

class _DoneTab extends StatelessWidget {
  const _DoneTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _SectionHeader(title: 'This week'),
        _AssignmentCard(
          className: 'Computer Science',
          title: 'Recursion Exercises',
          dueDate: 'Turned in',
          classColor: kNavy,
          isDone: true,
        ),
        const SizedBox(height: 24),
        _SectionHeader(title: 'Last week'),
        _AssignmentCard(
          className: 'English Literature',
          title: 'Sonnet Structure Essay',
          dueDate: 'Graded: 95/100',
          classColor: kBurgundy,
          isDone: true,
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final bool isMissing;

  const _SectionHeader({required this.title, this.isMissing = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: isMissing ? Colors.red[700] : kNavy,
        ),
      ),
    );
  }
}

class _AssignmentCard extends StatelessWidget {
  final String className;
  final String title;
  final String dueDate;
  final Color classColor;
  final bool isMissing;
  final bool isDone;

  const _AssignmentCard({
    required this.className,
    required this.title,
    required this.dueDate,
    required this.classColor,
    this.isMissing = false,
    this.isDone = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: isDone ? Colors.green.withOpacity(0.1) : classColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            isDone ? Icons.check_circle : Icons.assignment,
            color: isDone ? Colors.green : classColor,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              className,
              style: TextStyle(
                fontSize: 12,
                color: kNavy.withOpacity(0.6),
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: kNavy,
                fontSize: 15,
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(
            dueDate,
            style: TextStyle(
              color: isMissing 
                  ? Colors.red[700] 
                  : (isDone ? Colors.green[700] : kBurgundy),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AssignmentDetailPage(
                title: title,
                subject: className,
                dueDate: dueDate,
                isMissing: isMissing,
              ),
            ),
          );
        },
      ),
    );
  }
}
