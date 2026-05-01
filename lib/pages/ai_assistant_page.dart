import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:async';
import '../widgets/custom_drawer.dart';

const kHTNavy = Color(0xFF002147);
const kHTBurgundy = Color(0xFF8B2246);
const kSoftGrey = Color(0xFFF5F7F9);

class AIAssistantPage extends StatefulWidget {
  const AIAssistantPage({super.key});

  @override
  State<AIAssistantPage> createState() => _AIAssistantPageState();
}

class _AIAssistantPageState extends State<AIAssistantPage> {
  final _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];
  final ScrollController _scrollController = ScrollController();

  final Map<String, String> _mockResponses = {
    'Explain photosynthesis':
        'Photosynthesis is the process used by plants, algae, and certain bacteria to harness energy from sunlight and turn it into chemical energy. In short, they take in carbon dioxide and water, and using sunlight, convert it into glucose (their food) and oxygen (as a byproduct).',
    'Help with Algebra':
        'Of course! A great first step in algebra is to remember the order of operations (PEMDAS/BODMAS): Parentheses, Exponents, Multiplication/Division, and Addition/Subtraction. When solving for a variable like \'x\', your goal is to isolate it by performing the opposite operation on both sides of the equation.',
    'Summarize Hamlet Act 1':
        'In Act 1 of Hamlet, the ghost of the late King of Denmark appears to guards at Elsinore castle. Hamlet is introduced, mourning his father and upset about his mother, Gertrude, marrying his uncle, Claudius. The ghost reveals to Hamlet that he was murdered by Claudius and demands that Hamlet avenge his death, setting the stage for the entire tragedy.',
  };

  @override
  void initState() {
    super.initState();
    _addBotMessage('Hello! I am your personal AI assistant. How can I help you with your assignments today?');
  }

  void _addBotMessage(String text) {
    setState(() {
      _messages.add({'text': text, 'isMe': false, 'key': UniqueKey()});
    });
    _scrollToBottom();
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      _messages.add({'text': text.trim(), 'isMe': true});
    });
    _messageController.clear();
    _scrollToBottom();

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        String reply = _mockResponses[text.trim()] ??
            "That's a great question! I'd recommend checking the resources in your 'Classwork' tab. Breaking the problem down into smaller steps is also a very effective strategy. Good luck!";
        _addBotMessage(reply);
      }
    });
  }

  void _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _messages.add({
          'image': File(pickedFile.path),
          'isMe': true,
        });
      });
      _scrollToBottom();

      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          _addBotMessage("Thanks for the image! Let me analyze this for you...");
        }
      });
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSoftGrey,
      drawer: const CustomDrawer(user: 'Timur'),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: kHTNavy),
        title: const Row(
          children: [
            Icon(Icons.auto_awesome, color: kHTBurgundy),
            SizedBox(width: 12),
            Text(
              'AI Assistant',
              style: TextStyle(color: kHTNavy, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isMe = msg['isMe'] as bool;

                if (isMe) {
                  return _buildUserMessage(msg);
                } else {
                  return _buildBotMessage(msg['text'] as String, index == 0, msg['key']);
                }
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4)),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.attach_file, color: Colors.grey[600]),
                    onPressed: _pickImage,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _sendMessage,
                      decoration: InputDecoration(
                        hintText: 'Ask about your homework...',
                        border: InputBorder.none,
                        fillColor: kSoftGrey,
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _sendMessage(_messageController.text),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: const BoxDecoration(
                        color: kHTBurgundy,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.send, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBotMessage(String text, bool isFirstMessage, Key? key) {
    return Column(
      key: key,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              backgroundColor: kHTBurgundy,
              child: Icon(Icons.auto_awesome, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 4, offset: const Offset(0, 2))],
                ),
                child: TypewriterText(
                  text: text,
                  style: const TextStyle(color: kHTNavy, fontSize: 15, height: 1.4),
                ),
              ),
            ),
          ],
        ),
        if (isFirstMessage) ...[
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _SuggestionChip(text: 'Explain photosynthesis', onTap: () => _sendMessage('Explain photosynthesis')),
                _SuggestionChip(text: 'Help with Algebra', onTap: () => _sendMessage('Help with Algebra')),
                _SuggestionChip(text: 'Summarize Hamlet Act 1', onTap: () => _sendMessage('Summarize Hamlet Act 1')),
              ],
            ),
          )
        ],
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildUserMessage(Map<String, dynamic> msg) {
    final isImage = msg.containsKey('image');
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: isImage ? Colors.transparent : kHTBurgundy,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: isImage
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.file(
                      msg['image'] as File,
                      fit: BoxFit.cover,
                      width: MediaQuery.of(context).size.width * 0.6,
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Text(
                      msg['text'] as String,
                      style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.4),
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _SuggestionChip({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black.withOpacity(0.08)),
        ),
        child: Text(
          text,
          style: TextStyle(color: kHTNavy.withOpacity(0.8), fontWeight: FontWeight.w600, fontSize: 13),
        ),
      ),
    );
  }
}

class TypewriterText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration duration;

  const TypewriterText({
    super.key,
    required this.text,
    required this.style,
    this.duration = const Duration(milliseconds: 30),
  });

  @override
  _TypewriterTextState createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText> {
  String _displayedText = "";
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  @override
  void didUpdateWidget(covariant TypewriterText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.text != oldWidget.text) {
      _timer?.cancel();
      _startAnimation();
    }
  }

  void _startAnimation() {
    _displayedText = "";
    if (widget.text.isEmpty) return;

    _timer = Timer.periodic(widget.duration, (Timer timer) {
      if (_displayedText.length < widget.text.length) {
        setState(() {
          _displayedText = widget.text.substring(0, _displayedText.length + 1);
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _displayedText,
      style: widget.style,
    );
  }
}