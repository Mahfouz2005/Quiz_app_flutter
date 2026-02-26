/*
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_application_1/models/question.dart';
import 'package:flutter_application_1/screens/result_screen.dart';
import 'package:flutter_application_1/services/auth_services.dart';

class QuizScreen extends StatefulWidget {
  final String firstName;
  final String lastName;
  final String domain;
  final int questionCount;

  const QuizScreen({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.domain,
    required this.questionCount,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  late List<Question> _questions;
  late int _totalQuestions;
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;
  late AnimationController _timerController;
  late int _remainingSeconds;

  int _currentQuestionIndex = 0;
  int _score = 0;
  Map<int, int?> _selectedAnswers = {};
  Map<int, bool> _isAnswered = {};
  bool _showExplanation = false;
  bool _quizFinished = false;
  late int _pointsPerQuestion;

  @override
  void initState() {
    super.initState();
    _questions = Question.getRandomQuestions(
      widget.domain,
      widget.questionCount,
    );
    _totalQuestions = _questions.length;
    _pointsPerQuestion = (100 / _totalQuestions).round();
    _remainingSeconds = 60; // 60 secondes

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _progressAnimation = Tween<double>(begin: 0, end: 1 / _totalQuestions)
        .animate(
          CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
        );
    _progressController.forward();

    // Chronomètre
    _timerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    );

    _timerController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // Temps écoulé, fin du quiz
        _finishQuiz();
      }
    });

    _timerController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    _timerController.dispose();
    super.dispose();
  }
/*
  void _finishQuiz() {
    if (!_quizFinished && mounted) {
      setState(() {
        _quizFinished = true;
      });

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => ResultScreen(
            firstName: widget.firstName,
            lastName: widget.lastName,
            score: _score,
            totalQuestions: _totalQuestions,
            domain: widget.domain,
            questions: _questions,
            selectedAnswers: _selectedAnswers,
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: animation.drive(CurveTween(curve: Curves.easeInOut)),
                child: child,
              ),
            );
          },
        ),
      );
    }
  }
*/
  // Dans la méthode _finishQuiz() du QuizScreen
void _finishQuiz() {
  if (!_quizFinished && mounted) {
    setState(() {
      _quizFinished = true;
    });

    // Mettre à jour les statistiques avant de quitter
    _authService.mettreAJourStatistiques(_score, _totalQuestions);

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => ResultScreen(
          firstName: widget.firstName,
          lastName: widget.lastName,
          score: _score,
          totalQuestions: _totalQuestions,
          domain: widget.domain,
          questions: _questions,
          selectedAnswers: _selectedAnswers,
          // On passe aussi l'email pour plus d'infos
          userEmail: widget.email, // Ajoutez email dans les paramètres du QuizScreen
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            ),
          );
        },
      ),
    );
  }
}
  void _nextQuestion() {
    if (_currentQuestionIndex < _totalQuestions - 1) {
      setState(() {
        _currentQuestionIndex++;
        _showExplanation = false;
        _progressController.reset();
        _progressAnimation =
            Tween<double>(
              begin: (_currentQuestionIndex) / _totalQuestions,
              end: (_currentQuestionIndex + 1) / _totalQuestions,
            ).animate(
              CurvedAnimation(
                parent: _progressController,
                curve: Curves.easeInOut,
              ),
            );
        _progressController.forward();
      });
    } else {
      _finishQuiz();
    }
  }

  void _checkAnswer(int selectedIndex) {
    if (_isAnswered[_currentQuestionIndex] == true || _quizFinished) return;

    setState(() {
      _selectedAnswers[_currentQuestionIndex] = selectedIndex;
      _isAnswered[_currentQuestionIndex] = true;

      if (selectedIndex ==
          _questions[_currentQuestionIndex].correctOptionIndex) {
        _score += _pointsPerQuestion;
      }

      _showExplanation = true;
    });

    // Attendre 1.5 secondes avant de passer à la question suivante
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted && !_quizFinished) {
        _nextQuestion();
      }
    });
  }

  String _formatTime(int seconds) {
    int mins = seconds ~/ 60;
    int secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  Color _getTimerColor() {
    if (_remainingSeconds > 30) return Colors.green;
    if (_remainingSeconds > 10) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                'Aucune question disponible',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'pour le domaine "${widget.domain}"',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Retour'),
              ),
            ],
          ),
        ),
      );
    }

    Question currentQuestion = _questions[_currentQuestionIndex];
    bool isAnswered = _isAnswered[_currentQuestionIndex] ?? false;
    int? selectedAnswer = _selectedAnswers[_currentQuestionIndex];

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
          child: Column(
            children: [
              // Barre de progression et chronomètre
              Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.close, color: Colors.white),
                          ),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => _buildExitDialog(),
                            );
                          },
                        ),

                        // Chronomètre animé
                        AnimatedBuilder(
                          animation: _timerController,
                          builder: (context, child) {
                            _remainingSeconds =
                                60 - _timerController.value * 60 ~/ 1;
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: _getTimerColor().withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: _getTimerColor(),
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.timer,
                                    color: _getTimerColor(),
                                    size: 16,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _formatTime(_remainingSeconds),
                                    style: TextStyle(
                                      color: _getTimerColor(),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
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
                              const Icon(
                                Icons.emoji_events,
                                color: Colors.amber,
                                size: 16,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '$_score/${_totalQuestions * _pointsPerQuestion} pts',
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

                    const SizedBox(height: 16),

                    // Barre de progression CORRIGÉE
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 0),
                      child: Stack(
                        children: [
                          Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          AnimatedBuilder(
                            animation: _progressAnimation,
                            builder: (context, child) {
                              double progressWidth =
                                  MediaQuery.of(context).size.width *
                                  (_progressAnimation.value).clamp(0.0, 1.0);
                              return Container(
                                height: 8,
                                width: progressWidth,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Colors.amber, Colors.orange],
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Question ${_currentQuestionIndex + 1}/$_totalQuestions',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getDifficultyColor(
                              currentQuestion.difficulty,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _getDifficultyText(currentQuestion.difficulty),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Question et réponses
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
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
                      // Icône du domaine
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF667eea).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _getDomainIcon(widget.domain),
                            color: const Color(0xFF667eea),
                            size: 32,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Texte de la question
                      Text(
                        currentQuestion.text,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF333333),
                          height: 1.3,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Options de réponse (3 choix)
                      Expanded(
                        child: ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: 3, // 3 propositions
                          itemBuilder: (context, index) {
                            bool isSelected = selectedAnswer == index;
                            bool isCorrect =
                                index == currentQuestion.correctOptionIndex;

                            Color getColor() {
                              if (!isAnswered) return Colors.white;
                              if (isSelected && isCorrect)
                                return Colors.green.shade50;
                              if (isSelected && !isCorrect)
                                return Colors.red.shade50;
                              if (isCorrect) return Colors.green.shade50;
                              return Colors.white;
                            }

                            IconData? getIcon() {
                              if (!isAnswered) return null;
                              if (isSelected && isCorrect)
                                return Icons.check_circle;
                              if (isSelected && !isCorrect) return Icons.cancel;
                              if (isCorrect) return Icons.check_circle;
                              return null;
                            }

                            Color getIconColor() {
                              if (!isAnswered) return Colors.transparent;
                              if (isSelected && isCorrect) return Colors.green;
                              if (isSelected && !isCorrect) return Colors.red;
                              if (isCorrect) return Colors.green;
                              return Colors.transparent;
                            }

                            return FadeInLeft(
                              delay: Duration(milliseconds: 100 * index),
                              child: GestureDetector(
                                onTap: isAnswered || _quizFinished
                                    ? null
                                    : () => _checkAnswer(index),
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: getColor(),
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: isAnswered && isCorrect
                                          ? Colors.green
                                          : isSelected && !isCorrect
                                          ? Colors.red
                                          : Colors.grey.shade200,
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      if (!isAnswered)
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.1),
                                          blurRadius: 10,
                                          offset: const Offset(0, 5),
                                        ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: isAnswered && isCorrect
                                              ? Colors.green.withOpacity(0.1)
                                              : isSelected && !isCorrect
                                              ? Colors.red.withOpacity(0.1)
                                              : const Color(
                                                  0xFF667eea,
                                                ).withOpacity(0.1),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            String.fromCharCode(
                                              65 + index,
                                            ), // A, B, C
                                            style: TextStyle(
                                              color: isAnswered && isCorrect
                                                  ? Colors.green
                                                  : isSelected && !isCorrect
                                                  ? Colors.red
                                                  : const Color(0xFF667eea),
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Text(
                                          currentQuestion.options[index],
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: isAnswered && isCorrect
                                                ? Colors.green.shade700
                                                : isSelected && !isCorrect
                                                ? Colors.red.shade700
                                                : Colors.black87,
                                            fontWeight:
                                                isAnswered &&
                                                    (isCorrect || isSelected)
                                                ? FontWeight.w600
                                                : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                      if (getIcon() != null)
                                        Icon(
                                          getIcon(),
                                          color: getIconColor(),
                                          size: 24,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      // Explication
                      if (_showExplanation)
                        FadeInUp(
                          child: Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.blue.shade200),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.lightbulb,
                                  color: Colors.amber.shade700,
                                  size: 24,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Explication :',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF333333),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        currentQuestion.explanation,
                                        style: const TextStyle(
                                          color: Color(0xFF666666),
                                          fontSize: 14,
                                        ),
                                      ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExitDialog() {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Colors.grey.shade50],
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.exit_to_app, color: Colors.red, size: 40),
            ),
            const SizedBox(height: 16),
            const Text(
              'Quitter le quiz ?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Votre progression (${(_score / (_totalQuestions * _pointsPerQuestion) * 100).toStringAsFixed(0)}%) sera perdue',
              style: const TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Annuler',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Fermer le dialogue
                      Navigator.pop(context); // Retour à l'accueil
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text('Quitter'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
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

  IconData _getDomainIcon(String domain) {
    switch (domain) {
      case 'Mathématiques':
        return Icons.calculate;
      case 'Sciences':
        return Icons.science;
      case 'Histoire':
        return Icons.history;
      case 'Géographie':
        return Icons.public;
      case 'Littérature':
        return Icons.menu_book;
      case 'Culture générale':
        return Icons.lightbulb;
      default:
        return Icons.quiz;
    }
  }
}
*/
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_application_1/models/question.dart';
import 'package:flutter_application_1/services/auth_services.dart'; // AJOUT IMPORTANT
import 'package:flutter_application_1/screens/result_screen.dart';

class QuizScreen extends StatefulWidget {
  final String firstName;
  final String lastName;
  final String email; // AJOUT
  final String domain;
  final int questionCount;

  const QuizScreen({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.email, // AJOUT
    required this.domain,
    required this.questionCount,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  late List<Question> _questions;
  late int _totalQuestions;
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;
  late AnimationController _timerController;
  late int _remainingSeconds;

  // AJOUT
  final AuthService _authService = AuthService();

  int _currentQuestionIndex = 0;
  int _score = 0;
  Map<int, int?> _selectedAnswers = {};
  Map<int, bool> _isAnswered = {};
  bool _showExplanation = false;
  bool _quizFinished = false;
  late int _pointsPerQuestion;

  @override
  void initState() {
    super.initState();
    _questions = Question.getRandomQuestions(
      widget.domain,
      widget.questionCount,
    );
    _totalQuestions = _questions.length;
    _pointsPerQuestion = (100 / _totalQuestions).round();
    _remainingSeconds = 60;

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _progressAnimation = Tween<double>(begin: 0, end: 1 / _totalQuestions)
        .animate(
          CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
        );
    _progressController.forward();

    _timerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    );

    _timerController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _finishQuiz();
      }
    });

    _timerController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    _timerController.dispose();
    super.dispose();
  }

  void _finishQuiz() {
    if (!_quizFinished && mounted) {
      setState(() {
        _quizFinished = true;
      });

      // Mettre à jour les statistiques avant de quitter
      _authService.mettreAJourStatistiques(_score, _totalQuestions);

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => ResultScreen(
            firstName: widget.firstName,
            lastName: widget.lastName,
            userEmail: widget.email, // CORRIGÉ: utilisation de widget.email
            score: _score,
            totalQuestions: _totalQuestions,
            domain: widget.domain,
            questions: _questions,
            selectedAnswers: _selectedAnswers,
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: animation.drive(CurveTween(curve: Curves.easeInOut)),
                child: child,
              ),
            );
          },
        ),
      );
    }
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _totalQuestions - 1) {
      setState(() {
        _currentQuestionIndex++;
        _showExplanation = false;
        _progressController.reset();
        _progressAnimation =
            Tween<double>(
              begin: (_currentQuestionIndex) / _totalQuestions,
              end: (_currentQuestionIndex + 1) / _totalQuestions,
            ).animate(
              CurvedAnimation(
                parent: _progressController,
                curve: Curves.easeInOut,
              ),
            );
        _progressController.forward();
      });
    } else {
      _finishQuiz();
    }
  }

  void _checkAnswer(int selectedIndex) {
    if (_isAnswered[_currentQuestionIndex] == true || _quizFinished) return;

    setState(() {
      _selectedAnswers[_currentQuestionIndex] = selectedIndex;
      _isAnswered[_currentQuestionIndex] = true;

      if (selectedIndex ==
          _questions[_currentQuestionIndex].correctOptionIndex) {
        _score += _pointsPerQuestion;
      }

      _showExplanation = true;
    });

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted && !_quizFinished) {
        _nextQuestion();
      }
    });
  }

  String _formatTime(int seconds) {
    int mins = seconds ~/ 60;
    int secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  Color _getTimerColor() {
    if (_remainingSeconds > 30) return Colors.green;
    if (_remainingSeconds > 10) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                'Aucune question disponible',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'pour le domaine "${widget.domain}"',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Retour'),
              ),
            ],
          ),
        ),
      );
    }

    Question currentQuestion = _questions[_currentQuestionIndex];
    bool isAnswered = _isAnswered[_currentQuestionIndex] ?? false;
    int? selectedAnswer = _selectedAnswers[_currentQuestionIndex];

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
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.close, color: Colors.white),
                          ),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => _buildExitDialog(),
                            );
                          },
                        ),

                        AnimatedBuilder(
                          animation: _timerController,
                          builder: (context, child) {
                            _remainingSeconds =
                                60 - _timerController.value * 60 ~/ 1;
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: _getTimerColor().withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: _getTimerColor(),
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.timer,
                                    color: _getTimerColor(),
                                    size: 16,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _formatTime(_remainingSeconds),
                                    style: TextStyle(
                                      color: _getTimerColor(),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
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
                              const Icon(
                                Icons.emoji_events,
                                color: Colors.amber,
                                size: 16,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '$_score/${_totalQuestions * _pointsPerQuestion} pts',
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

                    const SizedBox(height: 16),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 0),
                      child: Stack(
                        children: [
                          Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          AnimatedBuilder(
                            animation: _progressAnimation,
                            builder: (context, child) {
                              double progressWidth =
                                  MediaQuery.of(context).size.width *
                                  (_progressAnimation.value).clamp(0.0, 1.0);
                              return Container(
                                height: 8,
                                width: progressWidth,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Colors.amber, Colors.orange],
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Question ${_currentQuestionIndex + 1}/$_totalQuestions',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getDifficultyColor(
                              currentQuestion.difficulty,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _getDifficultyText(currentQuestion.difficulty),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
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
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF667eea).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _getDomainIcon(widget.domain),
                            color: const Color(0xFF667eea),
                            size: 32,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        currentQuestion.text,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF333333),
                          height: 1.3,
                        ),
                      ),

                      const SizedBox(height: 24),

                      Expanded(
                        child: ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: 3,
                          itemBuilder: (context, index) {
                            bool isSelected = selectedAnswer == index;
                            bool isCorrect =
                                index == currentQuestion.correctOptionIndex;

                            Color getColor() {
                              if (!isAnswered) return Colors.white;
                              if (isSelected && isCorrect)
                                return Colors.green.shade50;
                              if (isSelected && !isCorrect)
                                return Colors.red.shade50;
                              if (isCorrect) return Colors.green.shade50;
                              return Colors.white;
                            }

                            IconData? getIcon() {
                              if (!isAnswered) return null;
                              if (isSelected && isCorrect)
                                return Icons.check_circle;
                              if (isSelected && !isCorrect) return Icons.cancel;
                              if (isCorrect) return Icons.check_circle;
                              return null;
                            }

                            Color getIconColor() {
                              if (!isAnswered) return Colors.transparent;
                              if (isSelected && isCorrect) return Colors.green;
                              if (isSelected && !isCorrect) return Colors.red;
                              if (isCorrect) return Colors.green;
                              return Colors.transparent;
                            }

                            return FadeInLeft(
                              delay: Duration(milliseconds: 100 * index),
                              child: GestureDetector(
                                onTap: isAnswered || _quizFinished
                                    ? null
                                    : () => _checkAnswer(index),
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: getColor(),
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: isAnswered && isCorrect
                                          ? Colors.green
                                          : isSelected && !isCorrect
                                          ? Colors.red
                                          : Colors.grey.shade200,
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      if (!isAnswered)
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.1),
                                          blurRadius: 10,
                                          offset: const Offset(0, 5),
                                        ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: isAnswered && isCorrect
                                              ? Colors.green.withOpacity(0.1)
                                              : isSelected && !isCorrect
                                              ? Colors.red.withOpacity(0.1)
                                              : const Color(
                                                  0xFF667eea,
                                                ).withOpacity(0.1),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            String.fromCharCode(65 + index),
                                            style: TextStyle(
                                              color: isAnswered && isCorrect
                                                  ? Colors.green
                                                  : isSelected && !isCorrect
                                                  ? Colors.red
                                                  : const Color(0xFF667eea),
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Text(
                                          currentQuestion.options[index],
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: isAnswered && isCorrect
                                                ? Colors.green.shade700
                                                : isSelected && !isCorrect
                                                ? Colors.red.shade700
                                                : Colors.black87,
                                            fontWeight:
                                                isAnswered &&
                                                    (isCorrect || isSelected)
                                                ? FontWeight.w600
                                                : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                      if (getIcon() != null)
                                        Icon(
                                          getIcon(),
                                          color: getIconColor(),
                                          size: 24,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      if (_showExplanation)
                        FadeInUp(
                          child: Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.blue.shade200),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.lightbulb,
                                  color: Colors.amber.shade700,
                                  size: 24,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Explication :',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF333333),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        currentQuestion.explanation,
                                        style: const TextStyle(
                                          color: Color(0xFF666666),
                                          fontSize: 14,
                                        ),
                                      ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExitDialog() {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Colors.grey.shade50],
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.exit_to_app, color: Colors.red, size: 40),
            ),
            const SizedBox(height: 16),
            const Text(
              'Quitter le quiz ?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Votre progression (${(_score / (_totalQuestions * _pointsPerQuestion) * 100).toStringAsFixed(0)}%) sera perdue',
              style: const TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Annuler',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text('Quitter'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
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

  IconData _getDomainIcon(String domain) {
    switch (domain) {
      case 'Mathématiques':
        return Icons.calculate;
      case 'Sciences':
        return Icons.science;
      case 'Histoire':
        return Icons.history;
      case 'Géographie':
        return Icons.public;
      case 'Littérature':
        return Icons.menu_book;
      case 'Culture générale':
        return Icons.lightbulb;
      default:
        return Icons.quiz;
    }
  }
}
