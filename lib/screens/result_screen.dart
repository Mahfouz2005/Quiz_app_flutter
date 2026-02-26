/*
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_application_1/models/question.dart';
import 'package:flutter_application_1/screens/HomeScreen.dart';
import 'package:flutter_application_1/screens/quiz_screen.dart';

class ResultScreen extends StatefulWidget {
  final String firstName;
  final String lastName;
  final int score;
  final int totalQuestions;
  final String domain;
  final List<Question> questions;
  final Map<int, int?> selectedAnswers;

  const ResultScreen({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.score,
    required this.totalQuestions,
    required this.domain,
    required this.questions,
    required this.selectedAnswers,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with TickerProviderStateMixin {
  late AnimationController _scoreController;
  late Animation<double> _scoreAnimation;
  late double _percentage;
  late String _evaluationMessage;
  late Color _evaluationColor;
  late IconData _evaluationIcon;
  late int _correctAnswers;

  @override
  void initState() {
    super.initState();

    // Calculer le nombre de bonnes réponses
    _correctAnswers = _getCorrectAnswers();

    // Calculer le pourcentage directement à partir des bonnes réponses
    _percentage = (_correctAnswers / widget.totalQuestions) * 100;

    _scoreController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _scoreAnimation = Tween<double>(begin: 0, end: _percentage).animate(
      CurvedAnimation(parent: _scoreController, curve: Curves.easeOutBack),
    );

    _scoreController.forward();

    // Déterminer le message d'évaluation selon le pourcentage
    if (_percentage >= 80) {
      _evaluationMessage = "Excellent ! 🎉";
      _evaluationColor = Colors.green;
      _evaluationIcon = Icons.emoji_events;
    } else if (_percentage >= 50) {
      _evaluationMessage = "Bien ! 👏";
      _evaluationColor = Colors.blue;
      _evaluationIcon = Icons.thumb_up;
    } else {
      _evaluationMessage = "Insuffisant 💪";
      _evaluationColor = Colors.orange;
      _evaluationIcon = Icons.trending_up;
    }
  }

  @override
  void dispose() {
    _scoreController.dispose();
    super.dispose();
  }

  int _getCorrectAnswers() {
    int correct = 0;
    widget.selectedAnswers.forEach((index, selected) {
      if (selected != null &&
          selected == widget.questions[index].correctOptionIndex) {
        correct++;
      }
    });
    return correct;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [const Color(0xFF667eea), const Color(0xFF764ba2)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Bouton retour à l'accueil
                  FadeInDown(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.home, color: Colors.white),
                          ),
                          onPressed: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomeScreen(
                                  firstName: widget.firstName,
                                  lastName: widget.lastName,
                                ),
                              ),
                              (route) => false,
                            );
                          },
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                _evaluationIcon,
                                color: _evaluationColor,
                                size: 16,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _evaluationMessage,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Animation du score
                  ZoomIn(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 220,
                          height: 220,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.2),
                                Colors.white.withOpacity(0.1),
                              ],
                            ),
                          ),
                        ),
                        AnimatedBuilder(
                          animation: _scoreAnimation,
                          builder: (context, child) {
                            return Container(
                              width: 200,
                              height: 200,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: SweepGradient(
                                  startAngle: 0,
                                  endAngle: _scoreAnimation.value * 0.036,
                                  colors: [
                                    Colors.amber,
                                    Colors.orange,
                                    _evaluationColor,
                                  ],
                                ),
                              ),
                              child: Center(
                                child: Container(
                                  width: 160,
                                  height: 160,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          '${_percentage.toStringAsFixed(1)}%',
                                          style: const TextStyle(
                                            fontSize: 36,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF667eea),
                                          ),
                                        ),
                                        Text(
                                          '$_correctAnswers/${widget.totalQuestions} bonnes',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Message d'évaluation
                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: _evaluationColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: _evaluationColor, width: 2),
                      ),
                      child: Text(
                        _evaluationMessage,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: _evaluationColor,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Statistiques détaillées
                  FadeInUp(
                    delay: const Duration(milliseconds: 300),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatColumn(
                                'Questions',
                                '${widget.totalQuestions}',
                                Icons.help_outline,
                                Colors.blue,
                              ),
                              _buildStatColumn(
                                'Réussies',
                                '$_correctAnswers',
                                Icons.check_circle_outline,
                                Colors.green,
                              ),
                              _buildStatColumn(
                                'Taux',
                                '${_percentage.toStringAsFixed(1)}%',
                                Icons.trending_up,
                                Colors.orange,
                              ),
                            ],
                          ),
                          const Divider(height: 30),

                          // Détail par difficulté
                          const Text(
                            'Performance par difficulté',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildDifficultyStats(),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Boutons d'action
                  FadeInUp(
                    delay: const Duration(milliseconds: 500),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => QuizScreen(
                                    firstName: widget.firstName,
                                    lastName: widget.lastName,
                                    domain: widget.domain,
                                    questionCount: widget.totalQuestions,
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: const Color(0xFF667eea),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.refresh),
                                SizedBox(width: 8),
                                Text('Rejouer'),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(
                                    firstName: widget.firstName,
                                    lastName: widget.lastName,
                                  ),
                                ),
                                (route) => false,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF667eea),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.home),
                                SizedBox(width: 8),
                                Text('Accueil'),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Résumé des réponses
                  FadeInUp(
                    delay: const Duration(milliseconds: 700),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Résumé des réponses',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                          const SizedBox(height: 16),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: widget.questions.length,
                            itemBuilder: (context, index) {
                              Question q = widget.questions[index];
                              int? selected = widget.selectedAnswers[index];
                              bool isCorrect = selected == q.correctOptionIndex;

                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: isCorrect
                                      ? Colors.green.shade50
                                      : Colors.red.shade50,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isCorrect
                                        ? Colors.green.shade200
                                        : Colors.red.shade200,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 30,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: isCorrect
                                            ? Colors.green
                                            : Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Icon(
                                          isCorrect ? Icons.check : Icons.close,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Question ${index + 1}',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: isCorrect
                                                  ? Colors.green.shade700
                                                  : Colors.red.shade700,
                                            ),
                                          ),
                                          Text(
                                            q.text,
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          if (!isCorrect && selected != null)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 4,
                                              ),
                                              child: Text(
                                                'Ta réponse: ${q.options[selected]}',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.red.shade600,
                                                  fontStyle: FontStyle.italic,
                                                ),
                                              ),
                                            ),
                                          if (!isCorrect)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 2,
                                              ),
                                              child: Text(
                                                'Bonne réponse: ${q.options[q.correctOptionIndex]}',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.green.shade600,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatColumn(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildDifficultyStats() {
    Map<int, List<Question>> questionsByDifficulty = {};
    for (var q in widget.questions) {
      questionsByDifficulty.putIfAbsent(q.difficulty, () => []).add(q);
    }

    return Column(
      children: [
        for (int diff = 1; diff <= 3; diff++)
          if (questionsByDifficulty.containsKey(diff))
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(diff),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _getDifficultyText(diff),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: _getDifficultySuccessRate(diff) / 100,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _getDifficultyColor(diff),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${_getDifficultySuccessRate(diff).toStringAsFixed(1)}%',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }

  double _getDifficultySuccessRate(int difficulty) {
    var questionsOfDifficulty = widget.questions
        .where((q) => q.difficulty == difficulty)
        .toList();

    if (questionsOfDifficulty.isEmpty) return 0;

    int correct = 0;
    for (var q in questionsOfDifficulty) {
      int index = widget.questions.indexOf(q);
      int? selected = widget.selectedAnswers[index];
      if (selected != null && selected == q.correctOptionIndex) {
        correct++;
      }
    }

    return (correct / questionsOfDifficulty.length) * 100;
  }

  Color _getDifficultyColor(int difficulty) {
    switch (difficulty) {
      case 1:
        return Colors.green;
      case 2:
        return Colors.orange;
      case 3:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getDifficultyText(int difficulty) {
    switch (difficulty) {
      case 1:
        return 'Facile';
      case 2:
        return 'Moyen';
      case 3:
        return 'Difficile';
      default:
        return 'Normal';
    }
  }
}
*/
// lib/screens/result_screen.dart
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_application_1/models/question.dart';
import 'package:flutter_application_1/screens/HomeScreen.dart';
import 'package:flutter_application_1/services/auth_services.dart';
import 'package:flutter_application_1/screens/quiz_screen.dart';

class ResultScreen extends StatefulWidget {
  final String firstName;
  final String lastName;
  final String? userEmail;
  final int score;
  final int totalQuestions;
  final String domain;
  final List<Question> questions;
  final Map<int, int?> selectedAnswers;

  const ResultScreen({
    super.key,
    required this.firstName,
    required this.lastName,
    this.userEmail,
    required this.score,
    required this.totalQuestions,
    required this.domain,
    required this.questions,
    required this.selectedAnswers,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with TickerProviderStateMixin {
  late AnimationController _scoreController;
  late Animation<double> _scoreAnimation;
  late double _percentage;
  late String _evaluationMessage;
  late Color _evaluationColor;
  late IconData _evaluationIcon;
  late int _correctAnswers;

  // Statistiques utilisateur
  Map<String, dynamic>? _userStats;
  bool _isLoadingStats = true;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();

    _correctAnswers = _getCorrectAnswers();
    _percentage = (_correctAnswers / widget.totalQuestions) * 100;

    _scoreController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _scoreAnimation = Tween<double>(begin: 0, end: _percentage).animate(
      CurvedAnimation(parent: _scoreController, curve: Curves.easeOutBack),
    );

    _scoreController.forward();
    _loadUserStats();

    // Déterminer le message d'évaluation
    if (_percentage >= 80) {
      _evaluationMessage = "Excellent ! 🎉";
      _evaluationColor = Colors.green;
      _evaluationIcon = Icons.emoji_events;
    } else if (_percentage >= 50) {
      _evaluationMessage = "Bien ! 👏";
      _evaluationColor = Colors.blue;
      _evaluationIcon = Icons.thumb_up;
    } else {
      _evaluationMessage = "Insuffisant 💪";
      _evaluationColor = Colors.orange;
      _evaluationIcon = Icons.trending_up;
    }
  }

  Future<void> _loadUserStats() async {
    final stats = await _authService.getUtilisateurInfos();
    if (mounted) {
      setState(() {
        _userStats = stats;
        _isLoadingStats = false;
      });
    }
  }

  int _getCorrectAnswers() {
    int correct = 0;
    widget.selectedAnswers.forEach((index, selected) {
      if (selected != null &&
          selected == widget.questions[index].correctOptionIndex) {
        correct++;
      }
    });
    return correct;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [const Color(0xFF667eea), const Color(0xFF764ba2)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // En-tête avec profil utilisateur
                  FadeInDown(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          // Avatar
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Colors.amber, Colors.orange],
                              ),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Center(
                              child: Text(
                                widget.firstName.isNotEmpty
                                    ? widget.firstName[0].toUpperCase()
                                    : '?',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Infos utilisateur
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${widget.firstName} ${widget.lastName}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (widget.userEmail != null)
                                  Text(
                                    widget.userEmail!,
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 12,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          // Badge de niveau
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.stars,
                                  color: Colors.amber,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Niveau ${_getUserLevel()}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Carte de score avec animation
                  ZoomIn(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Animation circulaire
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 180,
                                height: 180,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.grey.shade100,
                                ),
                              ),
                              AnimatedBuilder(
                                animation: _scoreAnimation,
                                builder: (context, child) {
                                  return Container(
                                    width: 160,
                                    height: 160,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: SweepGradient(
                                        startAngle: 0,
                                        endAngle: _scoreAnimation.value * 0.036,
                                        colors: [
                                          Colors.amber,
                                          Colors.orange,
                                          _evaluationColor,
                                        ],
                                      ),
                                    ),
                                    child: Center(
                                      child: Container(
                                        width: 130,
                                        height: 130,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white,
                                        ),
                                        child: Center(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                '${_percentage.toStringAsFixed(1)}%',
                                                style: const TextStyle(
                                                  fontSize: 28,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFF667eea),
                                                ),
                                              ),
                                              Text(
                                                '${_correctAnswers}/${widget.totalQuestions}',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.grey.shade600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // Message d'évaluation
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: _evaluationColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: _evaluationColor),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _evaluationIcon,
                                  color: _evaluationColor,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _evaluationMessage,
                                  style: TextStyle(
                                    color: _evaluationColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Statistiques du quiz
                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatItem(
                                'Domaine',
                                widget.domain,
                                Icons.category,
                                Colors.blue,
                              ),
                              _buildStatItem(
                                'Questions',
                                '${widget.totalQuestions}',
                                Icons.help_outline,
                                Colors.purple,
                              ),
                              _buildStatItem(
                                'Réussies',
                                '$_correctAnswers',
                                Icons.check_circle,
                                Colors.green,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Statistiques du profil (si chargées)
                  if (!_isLoadingStats && _userStats != null)
                    FadeInUp(
                      delay: const Duration(milliseconds: 300),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Statistiques du compte',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF333333),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildProfileStat(
                                  'Quiz',
                                  '${_userStats!['totalQuiz'] ?? 0}',
                                  Icons.quiz,
                                  Colors.orange,
                                ),
                                _buildProfileStat(
                                  'Points',
                                  '${_userStats!['totalPoints'] ?? 0}',
                                  Icons.emoji_events,
                                  Colors.amber,
                                ),
                                _buildProfileStat(
                                  'Meilleur',
                                  '${_userStats!['meilleurScore'] ?? 0}%',
                                  Icons.trending_up,
                                  Colors.green,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // Boutons d'action
                  FadeInUp(
                    delay: const Duration(milliseconds: 400),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => QuizScreen(
                                    firstName: widget.firstName,
                                    lastName: widget.lastName,
                                    email: widget.userEmail ?? '', // AJOUT
                                    domain: widget.domain,
                                    questionCount: widget.totalQuestions,
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: const Color(0xFF667eea),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.refresh),
                                SizedBox(width: 8),
                                Text('Rejouer'),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(
                                    firstName: widget.firstName,
                                    lastName: widget.lastName,
                                  ),
                                ),
                                (route) => false,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF667eea),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.home),
                                SizedBox(width: 8),
                                Text('Accueil'),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildProfileStat(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF333333),
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  int _getUserLevel() {
    int totalPoints = _userStats?['totalPoints'] ?? 0;
    if (totalPoints < 100) return 1;
    if (totalPoints < 500) return 2;
    if (totalPoints < 1000) return 3;
    if (totalPoints < 2000) return 4;
    return 5;
  }
}
