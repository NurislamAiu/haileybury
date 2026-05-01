import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import '../widgets/custom_drawer.dart';

const kNavy = Color(0xFF002147);
const kBurgundy = Color(0xFF8B2246);

// Haileybury Astana style colors
const kHTNavy = Color(0xFF002147);      // Deep Navy Blue
const kHTBurgundy = Color(0xFF8B2246);  // Signature Burgundy
const kHTGold = Color(0xFFD4AF37);      // Academic Gold
const kHTLightBlue = Color(0xFF4A90E2); // Accent Blue
const kHTBackground = Color(0xFFF5F7F9); // Soft Grey Background

class QuizEntryPage extends StatefulWidget {
  const QuizEntryPage({super.key});

  @override
  State<QuizEntryPage> createState() => _QuizEntryPageState();
}

class _QuizEntryPageState extends State<QuizEntryPage> {
  final _pinController = TextEditingController();

  void _joinGame() {
    if (_pinController.text.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => QuizLobbyPage(pin: _pinController.text)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kHTNavy,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo or Icon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.flash_on_rounded,
                  size: 60,
                  color: kHTGold,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'LIVE QUIZ',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 6.0,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Join your class session',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.7),
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 48),
              
              // PIN Entry Box
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: _pinController,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 32, 
                        fontWeight: FontWeight.bold, 
                        color: kHTNavy,
                        letterSpacing: 4.0,
                      ),
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: 'PIN',
                        hintStyle: TextStyle(
                          color: Colors.grey[300],
                          letterSpacing: 2.0,
                        ),
                        filled: true,
                        fillColor: kHTBackground,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: kHTBurgundy, width: 3),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 20),
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: _joinGame,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kHTBurgundy,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'ENTER',
                          style: TextStyle(
                            fontSize: 20, 
                            fontWeight: FontWeight.w800, 
                            color: Colors.white,
                            letterSpacing: 2.0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Close button
              TextButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white70),
                label: const Text('Back to Menu', style: TextStyle(color: Colors.white70)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Lobby Page ---
class QuizLobbyPage extends StatefulWidget {
  final String pin;
  const QuizLobbyPage({super.key, required this.pin});

  @override
  State<QuizLobbyPage> createState() => _QuizLobbyPageState();
}

class _QuizLobbyPageState extends State<QuizLobbyPage> {
  final List<String> _players = ['You']; // The user is always first
  final List<String> _bots = ['Alikhan', 'Aruzhan', 'Danial', 'Miras', 'Amina'];
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Simulate other students joining the lobby
    int botIndex = 0;
    _timer = Timer.periodic(const Duration(milliseconds: 800), (timer) {
      if (botIndex < _bots.length) {
        setState(() {
          _players.add(_bots[botIndex]);
        });
        botIndex++;
      } else {
        timer.cancel();
        // Wait 1.5 seconds after everyone joins, then start the game
        Future.delayed(const Duration(milliseconds: 1500), () {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const QuizGamePage()),
            );
          }
        });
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
    return Scaffold(
      backgroundColor: kHTBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text('PIN: ${widget.pin}', style: const TextStyle(color: kHTNavy, fontWeight: FontWeight.bold, fontSize: 24)),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24),
            width: double.infinity,
            color: kHTNavy,
            child: Column(
              children: [
                Text(
                  '${_players.length}',
                  style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const Text(
                  'Players',
                  style: TextStyle(fontSize: 20, color: Colors.white70),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _players.map((name) {
                  return TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.elasticOut,
                    builder: (context, scale, child) {
                      return Transform.scale(
                        scale: scale,
                        child: Chip(
                          backgroundColor: name == 'You' ? kHTBurgundy : Colors.white,
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: name == 'You' ? Colors.white : kHTNavy,
                          ),
                          label: Text(name),
                          elevation: 2,
                          shadowColor: Colors.black12,
                        ),
                      );
                    }
                  );
                }).toList(),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(32.0),
            child: Text(
              'Waiting for host to start...',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: kHTNavy),
            ),
          ),
        ],
      ),
    );
  }
}

// --- The Actual Game Page ---

class Question {
  final String text;
  final List<String> answers;
  final int correctIndex;

  Question(this.text, this.answers, this.correctIndex);
}

class QuizGamePage extends StatefulWidget {
  const QuizGamePage({super.key});

  @override
  State<QuizGamePage> createState() => _QuizGamePageState();
}

class _QuizGamePageState extends State<QuizGamePage> {
  final List<Question> _questions = [
    Question('What is the derivative of x²?', ['x', '2x', 'x²', '2'], 1),
    Question('Which of these is NOT a sorting algorithm?', ['Bubble', 'Merge', 'Pancake', 'Quantum'], 3),
    Question('Who wrote "The Road Not Taken"?', ['Robert Frost', 'Walt Whitman', 'Sylvia Plath', 'Edgar Allan Poe'], 0),
  ];

  int _currentIndex = 0;
  int _score = 0;
  int _timeLeft = 15;
  Timer? _timer;
  bool _hasAnswered = false;
  bool _isCorrect = false;
  bool _isFinished = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timeLeft = 15;
    _hasAnswered = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        setState(() => _timeLeft--);
      } else {
        _handleAnswer(-1); // Time's up
      }
    });
  }

  void _handleAnswer(int selectedIndex) {
    if (_hasAnswered) return;

    _timer?.cancel();
    final correct = selectedIndex == _questions[_currentIndex].correctIndex;

    setState(() {
      _hasAnswered = true;
      _isCorrect = correct;
      if (correct) {
        // More points for faster answers
        _score += 1000 + (_timeLeft * 50);
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (_currentIndex < _questions.length - 1) {
        setState(() {
          _currentIndex++;
          _startTimer();
        });
      } else {
        setState(() {
          _isFinished = true;
        });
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
    if (_isFinished) {
      return _buildResultsScreen();
    }

    if (_hasAnswered) {
      return _buildFeedbackScreen();
    }

    return _buildQuestionScreen();
  }

  Widget _buildQuestionScreen() {
    final question = _questions[_currentIndex];
    
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar: Question Counter and Timer
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${_currentIndex + 1} / ${_questions.length}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black54),
                  ),
                  // Pulsing Timer Animation
                  TweenAnimationBuilder<double>(
                    key: ValueKey(_timeLeft), // Re-triggers animation on value change
                    tween: Tween<double>(begin: 1.3, end: 1.0),
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOut,
                    builder: (context, scale, child) {
                      return Transform.scale(
                        scale: scale,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: _timeLeft <= 5 ? kHTBurgundy : kHTNavy,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: (_timeLeft <= 5 ? kHTBurgundy : kHTNavy).withOpacity(0.4),
                                blurRadius: 10,
                                spreadRadius: 2,
                              )
                            ]
                          ),
                          child: Text(
                            '$_timeLeft',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ),
                      );
                    }
                  ),
                ],
              ),
            ),
            
            // Question Box
            Expanded(
              flex: 3,
              child: TweenAnimationBuilder<double>(
                key: ValueKey(_currentIndex),
                tween: Tween<double>(begin: 0.8, end: 1.0),
                duration: const Duration(milliseconds: 500),
                curve: Curves.elasticOut,
                builder: (context, scale, child) {
                  return Transform.scale(
                    scale: scale,
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, 6))],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        question.text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: kHTNavy),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Answers Grid
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _buildAnswerButton(0, question.answers[0], kHTNavy, Icons.school),
                          const SizedBox(width: 12),
                          _buildAnswerButton(1, question.answers[1], kHTBurgundy, Icons.book),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: Row(
                        children: [
                          _buildAnswerButton(2, question.answers[2], kHTGold, Icons.account_balance),
                          const SizedBox(width: 12),
                          _buildAnswerButton(3, question.answers[3], kHTLightBlue, Icons.emoji_events),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswerButton(int index, String text, Color color, IconData icon) {
    return Expanded(
      child: TweenAnimationBuilder<double>(
        key: ValueKey(_currentIndex), // Replay animation when question changes
        tween: Tween<double>(begin: 0.0, end: 1.0),
        duration: Duration(milliseconds: 400 + (index * 150)), // Staggered entrance
        curve: Curves.elasticOut,
        builder: (context, scale, child) {
          return Transform.scale(
            scale: scale,
            child: GestureDetector(
              onTap: () => _handleAnswer(index),
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.5),
                      blurRadius: 8,
                      offset: const Offset(0, 6),
                    )
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 12,
                      top: 12,
                      child: Icon(icon, color: Colors.white, size: 28),
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          text,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeedbackScreen() {
    return Scaffold(
      backgroundColor: _isCorrect ? kHTNavy : kHTBurgundy,
      body: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0.3, end: 1.0),
          duration: const Duration(milliseconds: 600),
          curve: Curves.elasticOut,
          builder: (context, scale, child) {
            return Transform.scale(
              scale: scale,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _isCorrect ? Icons.check_circle_outline : Icons.cancel_outlined,
                    color: _isCorrect ? kHTGold : Colors.white,
                    size: 100,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _isCorrect ? 'Excellent!' : 'Needs Revision',
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  if (_isCorrect)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: kHTGold.withOpacity(0.5)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: kHTGold, size: 32),
                          const SizedBox(width: 8),
                          Text(
                            '+${1000 + (_timeLeft * 50)} points',
                            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          }
        ),
      ),
    );
  }

  Widget _buildResultsScreen() {
    // Generate mock scores for bots to create a leaderboard
    final List<Map<String, dynamic>> leaderboard = [
      {'name': 'Aruzhan', 'score': 4500},
      {'name': 'Danial', 'score': 3100},
      {'name': 'Alikhan', 'score': 2800},
      {'name': 'Miras', 'score': 1500},
      {'name': 'Amina', 'score': 800},
      {'name': 'You', 'score': _score}, // User's actual score
    ];

    // Sort descending by score
    leaderboard.sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));

    // Find user rank
    int userRank = leaderboard.indexWhere((player) => player['name'] == 'You') + 1;
    
    // Determine Merits
    int earnedMerits = 0;
    if (userRank <= 3) {
      earnedMerits = 1;
    }

    return Scaffold(
      backgroundColor: kHTBackground,
      appBar: AppBar(
        backgroundColor: kHTNavy,
        elevation: 0,
        title: const Text('Live Quiz Results', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Winner Podium/Header Area
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: kHTNavy,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Podium Layout
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // 2nd Place
                      if (leaderboard.length >= 2)
                        _buildPodiumStep(leaderboard[1]['name'], leaderboard[1]['score'], 2, 100, Colors.blueGrey[300]!),
                      const SizedBox(width: 16),
                      // 1st Place
                      if (leaderboard.isNotEmpty)
                        _buildPodiumStep(leaderboard[0]['name'], leaderboard[0]['score'], 1, 140, kHTGold),
                      const SizedBox(width: 16),
                      // 3rd Place
                      if (leaderboard.length >= 3)
                        _buildPodiumStep(leaderboard[2]['name'], leaderboard[2]['score'], 3, 80, Colors.deepOrange[300]!),
                    ],
                  ),
                  const SizedBox(height: 32),
                  if (earnedMerits > 0)
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0.0, end: 1.0),
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.elasticOut,
                      builder: (context, scale, child) {
                        return Transform.scale(
                          scale: scale,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 24),
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            decoration: BoxDecoration(
                              color: kHTBurgundy,
                              borderRadius: BorderRadius.circular(50),
                              boxShadow: [
                                BoxShadow(color: kHTBurgundy.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 4)),
                              ]
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star, color: kHTGold),
                                const SizedBox(width: 8),
                                Text(
                                  '+$earnedMerits Merits Earned!',
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    ),
                  if (earnedMerits == 0) const SizedBox(height: 24),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            const Text(
              'Leaderboard',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: kHTNavy),
            ),
            const SizedBox(height: 8),
            
            // Leaderboard List (Rest of the players)
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                itemCount: leaderboard.length,
                itemBuilder: (context, index) {
                  final player = leaderboard[index];
                  final isYou = player['name'] == 'You';
                  
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: isYou ? kHTBurgundy.withOpacity(0.1) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: isYou ? Border.all(color: kHTBurgundy, width: 2) : Border.all(color: Colors.black.withOpacity(0.05)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                      leading: CircleAvatar(
                        backgroundColor: index == 0 ? kHTGold.withOpacity(0.2) 
                                     : index == 1 ? Colors.blueGrey.withOpacity(0.2)
                                     : index == 2 ? Colors.deepOrange.withOpacity(0.2)
                                     : kHTNavy.withOpacity(0.05),
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: index == 0 ? kHTGold 
                                 : index == 1 ? Colors.blueGrey[700]
                                 : index == 2 ? Colors.deepOrange[700]
                                 : kHTNavy,
                          ),
                        ),
                      ),
                      title: Text(
                        player['name'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: isYou ? FontWeight.bold : FontWeight.w600,
                          color: kHTNavy,
                        ),
                      ),
                      trailing: Text(
                        '${player['score']}',
                        style: TextStyle(
                          fontSize: 18, 
                          fontWeight: FontWeight.bold, 
                          color: isYou ? kHTBurgundy : Colors.grey[700]
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Back Button
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Go back to drawer or home
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kHTNavy,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('FINISH', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2.0)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPodiumStep(String name, int score, int rank, double height, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          name,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        Text(
          '$score',
          style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12),
        ),
        const SizedBox(height: 8),
        Container(
          width: 80,
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, -2))
            ]
          ),
          child: Center(
            child: Text(
              '$rank',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w900,
                color: Colors.white30,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
