import 'package:cal_ai_onboarding/view/accomplishment.dart';
import 'package:cal_ai_onboarding/view/follow_diet.dart';
import 'package:cal_ai_onboarding/view/gender_selections.dart';
import 'package:cal_ai_onboarding/view/goals.dart';
import 'package:cal_ai_onboarding/view/home.dart';
import 'package:cal_ai_onboarding/view/like_and_dislike.dart';
import 'package:cal_ai_onboarding/view/refferal_source_page.dart';
import 'package:cal_ai_onboarding/view/setup_loading.dart';
import 'package:cal_ai_onboarding/view/weight_gain.dart';
import 'package:cal_ai_onboarding/view/wellcome_screen.dart';
import 'package:cal_ai_onboarding/view/workout_frequency.dart';
import 'package:flutter/material.dart';

class OnboardingFlow extends StatefulWidget {
  @override
  _OnboardingFlowState createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow>
    with TickerProviderStateMixin {
  PageController _pageController = PageController();
  int _currentPage = 0;

  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _staggerController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _staggerController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(begin: Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    // Start animations for first page
    _fadeController.forward();
    _slideController.forward();
    _staggerController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _staggerController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 10) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    print("current page : $_currentPage");
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top navigation bar
            if (_currentPage < 9)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  children: [
                    // Back button
                    if (_currentPage > 0)
                      GestureDetector(
                        onTap: _previousPage,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_back,
                            color: Colors.black,
                            size: 20,
                          ),
                        ),
                      )
                    else
                      SizedBox(width: 40, height: 40),
                    _currentPage > 0
                        ? Expanded(
                            child: Container(
                              height: 4,
                              margin: EdgeInsets.symmetric(horizontal: 16),
                              child: LinearProgressIndicator(
                                value: (_currentPage) / 10,
                                backgroundColor: Colors.grey[300],
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.black,
                                ),
                              ),
                            ),
                          )
                        : SizedBox.fromSize(),
                    SizedBox(width: 40, height: 40), // Placeholder for symmetry
                  ],
                ),
              ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                  // Reset animations for new page
                  _fadeController.reset();
                  _slideController.reset();
                  _staggerController.reset();

                  // Start animations with slight delay for better effect
                  Future.delayed(Duration(milliseconds: 100), () {
                    if (mounted) {
                      _fadeController.forward();
                      _slideController.forward();
                      _staggerController.forward();
                    }
                  });
                },
                children: [
                  WelcomePage(onContinue: _nextPage),
                  GenderSelectionPage(
                    fadeAnimation: _fadeAnimation,
                    slideAnimation: _slideAnimation,
                    staggerController: _staggerController,
                    onContinue: _nextPage,
                  ),
                  ReferralSourcePage(
                    fadeAnimation: _fadeAnimation,
                    slideAnimation: _slideAnimation,
                    staggerController: _staggerController,
                    onContinue: _nextPage,
                  ),
                  WorkoutFrequencyPage(
                    fadeAnimation: _fadeAnimation,
                    slideAnimation: _slideAnimation,
                    staggerController: _staggerController,
                    onContinue: _nextPage,
                  ),
                  ListAndDeslike(
                    fadeAnimation: _fadeAnimation,
                    slideAnimation: _slideAnimation,
                    staggerController: _staggerController,
                    onContinue: _nextPage,
                  ),
                  Goals(
                    fadeAnimation: _fadeAnimation,
                    slideAnimation: _slideAnimation,
                    staggerController: _staggerController,
                    onContinue: _nextPage,
                  ),
                  FollowDiet(
                    fadeAnimation: _fadeAnimation,
                    slideAnimation: _slideAnimation,
                    staggerController: _staggerController,
                    onContinue: _nextPage,
                  ),
                  Accomplishment(
                    fadeAnimation: _fadeAnimation,
                    slideAnimation: _slideAnimation,
                    staggerController: _staggerController,
                    onContinue: _nextPage,
                  ),

                  WeightGainScreen(onContinue: _nextPage),
                  SetupLoadingPage(onComplete: _nextPage),
                  CalAIHomePage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
