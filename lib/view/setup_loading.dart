import 'package:flutter/material.dart';

class SetupLoadingPage extends StatefulWidget {
  final VoidCallback onComplete;

  SetupLoadingPage({required this.onComplete});

  @override
  _SetupLoadingPageState createState() => _SetupLoadingPageState();
}

class _SetupLoadingPageState extends State<SetupLoadingPage>
    with TickerProviderStateMixin {
  // Animation controllers
  late AnimationController _progressController;
  late AnimationController _checkmarkController;
  late AnimationController _fadeController;

  // Animations
  late Animation<double> _progressAnimation;
  late Animation<double> _fadeAnimation;

  // State variables
  int _currentPercentage = 0;
  int _completedItems = 0;
  String _currentTask = 'Estimating your metabolic age...';

  final List<Map<String, String>> tasks = [
    {'title': 'Calories', 'subtitle': 'Daily recommendation for'},
    {'title': 'Carbs', 'subtitle': 'Daily recommendation for'},
    {'title': 'Protein', 'subtitle': 'Daily recommendation for'},
    {'title': 'Fats', 'subtitle': 'Daily recommendation for'},
    {'title': 'Health Score', 'subtitle': 'Daily recommendation for'},
  ];

  @override
  void initState() {
    super.initState();

    _progressController = AnimationController(
      duration: Duration(milliseconds: 4000), // 4 seconds total
      vsync: this,
    );

    _checkmarkController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );

    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    // Start the setup process
    _startSetupAnimation();
  }

  void _startSetupAnimation() async {
    // Fade in the page first
    _fadeController.forward();

    // Wait a bit before starting progress
    await Future.delayed(Duration(milliseconds: 500));

    // Start progress animation
    _progressController.addListener(() {
      setState(() {
        _currentPercentage = (_progressAnimation.value * 100).round();
      });

      // Check if we should complete a new item
      int newCompletedItems = (_progressAnimation.value * tasks.length).floor();
      if (newCompletedItems > _completedItems &&
          newCompletedItems <= tasks.length) {
        _completedItems = newCompletedItems;
        _animateCheckmark();
      }

      // Update current task text
      if (_progressAnimation.value < 1.0) {
        int currentTaskIndex = (_progressAnimation.value * tasks.length)
            .floor();
        if (currentTaskIndex < tasks.length) {
          _currentTask =
              'Calculating ${tasks[currentTaskIndex]['title']!.toLowerCase()}...';
        }
      } else {
        _currentTask = 'Setup complete!';
      }
    });

    _progressController.forward();

    // Complete callback after animation
    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(Duration(milliseconds: 800), () {
          if (widget.onComplete != null) {
            widget.onComplete!();
          }
        });
      }
    });
  }

  void _animateCheckmark() {
    _checkmarkController.reset();
    _checkmarkController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    _checkmarkController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                Spacer(flex: 2),

                // Percentage display
                AnimatedBuilder(
                  animation: _progressAnimation,
                  builder: (context, child) {
                    return TweenAnimationBuilder<int>(
                      tween: IntTween(begin: 0, end: _currentPercentage),
                      duration: Duration(milliseconds: 200),
                      builder: (context, value, child) {
                        return Text(
                          '$value%',
                          style: TextStyle(
                            fontSize: 64,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            height: 1.0,
                          ),
                        );
                      },
                    );
                  },
                ),

                SizedBox(height: 24),

                // Main text
                Text(
                  'We\'re setting everything up for you',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    height: 1.3,
                  ),
                ),

                SizedBox(height: 40),

                // Progress bar
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.grey[300],
                  ),
                  child: AnimatedBuilder(
                    animation: _progressAnimation,
                    builder: (context, child) {
                      return FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: _progressAnimation.value,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFFFF6B6B), // Red
                                Color(0xFF4ECDC4), // Teal
                                Color(0xFF45B7D1), // Blue
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 24),

                // Current task text
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: Text(
                    _currentTask,
                    key: ValueKey(_currentTask),
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ),

                SizedBox(height: 60),

                // Task list with checkmarks
                Expanded(
                  flex: 3,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daily recommendation for',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 24),

                        ...tasks.asMap().entries.map((entry) {
                          final index = entry.key;
                          final task = entry.value;
                          final isCompleted = index < _completedItems;

                          return AnimatedBuilder(
                            animation: _progressAnimation,
                            builder: (context, child) {
                              // Calculate when this item should start animating
                              final itemStartProgress = index / tasks.length;

                              // Item appears when progress reaches its threshold
                              final shouldShow =
                                  _progressAnimation.value >= itemStartProgress;

                              return AnimatedContainer(
                                duration: Duration(milliseconds: 300),
                                margin: EdgeInsets.only(bottom: 16),
                                child: AnimatedOpacity(
                                  opacity: shouldShow ? 1.0 : 0.3,
                                  duration: Duration(milliseconds: 300),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      // Task text
                                      Row(
                                        children: [
                                          Container(
                                            height: 5,
                                            width: 5,
                                            decoration: BoxDecoration(
                                              color: Colors.black,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Text(
                                            task['title']!,
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: isCompleted
                                                  ? Colors.black
                                                  : Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                      // Checkmark animation
                                      AnimatedContainer(
                                        duration: Duration(milliseconds: 300),
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: isCompleted
                                              ? Colors.black
                                              : Colors.transparent,
                                          border: Border.all(
                                            color: isCompleted
                                                ? Colors.black
                                                : Colors.grey[400]!,
                                            width: 2,
                                          ),
                                        ),
                                        child: isCompleted
                                            ? AnimatedBuilder(
                                                animation: _checkmarkController,
                                                builder: (context, child) {
                                                  return Transform.scale(
                                                    scale: _checkmarkController
                                                        .value,
                                                    child: Icon(
                                                      Icons.check,
                                                      color: Colors.white,
                                                      size: 16,
                                                    ),
                                                  );
                                                },
                                              )
                                            : null,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),

                Spacer(flex: 1),
                if (_currentPercentage == 100)
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: widget.onComplete,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,

                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
