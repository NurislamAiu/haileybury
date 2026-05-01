import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';

const kBurgundy = Color(0xFF8B2246);
const kNavy = Color(0xFF002147);
const kSoftGrey = Color(0xFFF5F7F9);

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSoftGrey,
      drawer: const CustomDrawer(user: 'Timur'),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: kNavy),
        title: const Text(
          'Progress & Reports',
          style: TextStyle(
            color: kNavy,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Overview Section
          const Text(
            'Term 1 Overview',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kNavy),
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(
                child: _SummaryCard(
                  title: 'Attendance',
                  value: '98%',
                  icon: Icons.calendar_today,
                  iconColor: Colors.blueAccent,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _SummaryCard(
                  title: 'Merits',
                  value: '20',
                  icon: Icons.star_border,
                  iconColor: Colors.amber,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _SummaryCard(
                  title: 'Avg Grade',
                  value: 'A-',
                  icon: Icons.analytics_outlined,
                  iconColor: kBurgundy,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 32),

          // Grades Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Current Grades',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kNavy),
              ),
              Text(
                'View Report',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: kBurgundy),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _GradeCard(subject: 'Mathematics', grade: 'A*', percentage: 0.95, color: kBurgundy),
          const _GradeCard(subject: 'Physics', grade: 'A', percentage: 0.88, color: kNavy),
          const _GradeCard(subject: 'Computer Science', grade: 'A*', percentage: 0.98, color: kNavy),
          const _GradeCard(subject: 'English Literature', grade: 'B+', percentage: 0.78, color: kBurgundy),

          const SizedBox(height: 32),

          // Behaviour Section
          const Text(
            'Recent Behaviour',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kNavy),
          ),
          const SizedBox(height: 16),
          const _MeritTile(
            title: 'Excellent participation in Physics',
            date: 'Oct 24',
            points: '+2',
            isMerit: true,
          ),
          const _MeritTile(
            title: 'Late to Mathematics',
            date: 'Oct 20',
            points: '-1',
            isMerit: false,
          ),
          const _MeritTile(
            title: 'Great homework submission',
            date: 'Oct 15',
            points: '+1',
            isMerit: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kNavy),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(fontSize: 12, color: kNavy.withOpacity(0.6), fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class _GradeCard extends StatelessWidget {
  final String subject;
  final String grade;
  final double percentage;
  final Color color;

  const _GradeCard({
    required this.subject,
    required this.grade,
    required this.percentage,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                subject,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: kNavy),
              ),
              Text(
                grade,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage,
              backgroundColor: color.withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '${(percentage * 100).toInt()}%',
                style: TextStyle(fontSize: 12, color: kNavy.withOpacity(0.5)),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class _MeritTile extends StatelessWidget {
  final String title;
  final String date;
  final String points;
  final bool isMerit;

  const _MeritTile({
    required this.title,
    required this.date,
    required this.points,
    required this.isMerit,
  });

  @override
  Widget build(BuildContext context) {
    final color = isMerit ? Colors.green : Colors.red;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(
            isMerit ? Icons.thumb_up_alt_outlined : Icons.warning_amber_rounded,
            color: color,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: kNavy),
        ),
        subtitle: Text(
          date,
          style: TextStyle(fontSize: 12, color: kNavy.withOpacity(0.5)),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            points,
            style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 13),
          ),
        ),
      ),
    );
  }
}
