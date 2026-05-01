import 'package:flutter/material.dart';

const kHTNavy = Color(0xFF002147);
const kHTBurgundy = Color(0xFF8B2246);
const kSoftGrey = Color(0xFFF5F7F9);

class AssignmentDetailPage extends StatelessWidget {
  final String title;
  final String subject;
  final String dueDate;
  final bool isMissing;

  const AssignmentDetailPage({
    super.key,
    required this.title,
    required this.subject,
    required this.dueDate,
    this.isMissing = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSoftGrey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: kHTNavy),
        title: Text(subject, style: const TextStyle(color: kHTNavy, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: kHTNavy,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.calendar_today, color: Colors.grey[600], size: 16),
                const SizedBox(width: 8),
                Text(
                  'Due: $dueDate',
                  style: TextStyle(
                    fontSize: 15,
                    color: isMissing ? Colors.red.shade700 : Colors.grey[700],
                    fontWeight: isMissing ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 24),
            
            // Instructions Section
            const Text(
              'Instructions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kHTNavy,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Please read Chapter 5 of the textbook "Introduction to Modern Physics" and answer the review questions at the end of the chapter (questions 1-10). \n\nYour submission should be in a PDF format. Ensure your name and student ID are clearly written at the top of the first page. \n\nGood luck!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
            
            const SizedBox(height: 32),

            // Attachments Section
            const Text(
              'Attachments',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kHTNavy,
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf, color: kHTBurgundy, size: 32),
              title: const Text('Chapter 5 - Textbook.pdf', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text('PDF Document'),
              onTap: () {},
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: Colors.grey[300]!),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SizedBox(
          height: 56,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.cloud_upload_outlined, color: Colors.white),
            label: const Text(
              'Submit Assignment',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: kHTBurgundy,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
      ),
    );
  }
}
