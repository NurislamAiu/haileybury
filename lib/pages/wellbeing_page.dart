import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';
import 'chat_page.dart';

const kHTNavy = Color(0xFF002147);
const kHTBurgundy = Color(0xFF8B2246);
const kHTLightBlue = Color(0xFF4A90E2);
const kSoftGrey = Color(0xFFF5F7F9);

class WellbeingPage extends StatefulWidget {
  const WellbeingPage({super.key});

  @override
  State<WellbeingPage> createState() => _WellbeingPageState();
}

class _WellbeingPageState extends State<WellbeingPage> {
  final _messageController = TextEditingController();
  bool _isAnonymous = false;

  void _sendMessage() {
    if (_messageController.text.isNotEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 28),
              SizedBox(width: 12),
              Text('Message Sent', style: TextStyle(color: kHTNavy)),
            ],
          ),
          content: const Text(
            'Thank you for reaching out. A counselor or trusted teacher will review this shortly. You are not alone.',
            style: TextStyle(fontSize: 15),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _messageController.clear();
                  _isAnonymous = false;
                });
              },
              child: const Text('OK', style: TextStyle(color: kHTBurgundy, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSoftGrey,
      drawer: const CustomDrawer(user: 'Timur'),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: kHTNavy),
        title: const Text(
          'Well-being & Support',
          style: TextStyle(color: kHTNavy, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [kHTLightBlue, Color(0xFF2C3E50)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: kHTLightBlue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.favorite, color: Colors.redAccent, size: 40),
                  SizedBox(height: 16),
                  Text(
                    'We are here for you.',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Whether you are feeling stressed, anxious, or just need someone to talk to. This is a safe space to share your thoughts or report concerns.',
                    style: TextStyle(fontSize: 15, color: Colors.white70, height: 1.4),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),

            const Text(
              'How can we help today?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kHTNavy),
            ),
            const SizedBox(height: 16),

            // Text Input Area
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
              ),
              child: TextField(
                controller: _messageController,
                maxLines: 6,
                decoration: InputDecoration(
                  hintText: 'Type your message here...\n(e.g. I am feeling overwhelmed with exams... or I saw something concerning...)',
                  hintStyle: TextStyle(color: Colors.grey[400], height: 1.5),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(20),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Anonymous Toggle
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black.withOpacity(0.05)),
              ),
              child: SwitchListTile(
                value: _isAnonymous,
                onChanged: (val) => setState(() => _isAnonymous = val),
                activeColor: kHTBurgundy,
                contentPadding: EdgeInsets.zero,
                title: const Text('Send Anonymously', style: TextStyle(fontWeight: FontWeight.w600, color: kHTNavy)),
                subtitle: const Text('Your name will be hidden from the recipient.', style: TextStyle(fontSize: 12)),
              ),
            ),

            const SizedBox(height: 24),

            // Send Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _sendMessage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: kHTBurgundy,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text(
                  'Send Message securely',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Quick contacts
            const Text(
              'Quick Contacts',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kHTNavy),
            ),
            const SizedBox(height: 12),
            _ContactCard(name: 'School Counselor', role: 'Mental Health Support', icon: Icons.psychology),
            _ContactCard(name: 'Mr. David Smith', role: 'Form Tutor', icon: Icons.person),
          ],
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final String name;
  final String role;
  final IconData icon;

  const _ContactCard({required this.name, required this.role, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: kHTLightBlue.withOpacity(0.1),
          child: Icon(icon, color: kHTLightBlue),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, color: kHTNavy)),
        subtitle: Text(role, style: TextStyle(color: kHTNavy.withOpacity(0.6), fontSize: 12)),
        trailing: const Icon(Icons.message_outlined, color: kHTBurgundy, size: 20),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatPage(contactName: name, role: role),
            ),
          );
        },
      ),
    );
  }
}
