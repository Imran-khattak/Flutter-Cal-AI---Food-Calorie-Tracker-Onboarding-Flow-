import 'package:flutter/material.dart';

class WeightGainScreen extends StatefulWidget {
  final VoidCallback onContinue;

  const WeightGainScreen({super.key, required this.onContinue});
  @override
  _WeightGainScreenState createState() => _WeightGainScreenState();
}

class _WeightGainScreenState extends State<WeightGainScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _percentageAnimation;
  late Animation<double> _multiplierAnimation;
  late Animation<double> _containerHeightAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 2500),
      vsync: this,
    );

    _percentageAnimation = Tween<double>(begin: 0.0, end: 45.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.0, 0.7, curve: Curves.easeOutCubic),
      ),
    );

    _multiplierAnimation = Tween<double>(begin: 0.0, end: 6.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.3, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _containerHeightAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    // Start animation after a short delay
    Future.delayed(Duration(milliseconds: 500), () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min, // 👈 Fix unbounded height issue
              children: [
                SizedBox(height: 40),

                // Title
                Text(
                  'Gain twice as much\nweight with Cal AI vs\non your own',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                    height: 1.2,
                  ),
                ),

                SizedBox(height: 60),

                // Gradient container with both bars + description
                Container(
                  height: 450,
                  width: double.infinity,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFFF6B6B).withOpacity(0.1), // Light Red
                        Color(0xFF4ECDC4).withOpacity(0.1), // Light Teal
                        Color(0xFF45B7D1).withOpacity(0.1), // Light Blue
                      ],
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          // Without Cal AI
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'Without\nCal AI',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                    height: 1.3,
                                  ),
                                ),
                                SizedBox(height: 20),
                                Container(
                                  height: 250, // ⬅️ increased from 150 to 250
                                  child: Stack(
                                    children: [
                                      // White background container
                                      Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.05,
                                              ),
                                              blurRadius: 10,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // Animated colored container that grows upward
                                      AnimatedBuilder(
                                        animation: _animationController,
                                        builder: (context, child) {
                                          double animatedHeight =
                                              250 *
                                              _containerHeightAnimation.value *
                                              0.5;
                                          return Align(
                                            alignment: Alignment.bottomCenter,
                                            child: Container(
                                              width: double.infinity,
                                              height: animatedHeight,
                                              decoration: BoxDecoration(
                                                color: Colors.grey[300],
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      20,
                                                    ), // 👈 always round top
                                              ),
                                              child: Center(
                                                child: AnimatedBuilder(
                                                  animation:
                                                      _percentageAnimation,
                                                  builder: (context, child) {
                                                    return Text(
                                                      '${_percentageAnimation.value.round()}%',
                                                      style: TextStyle(
                                                        fontSize: 22,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: Colors.black87,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(width: 20),

                          // With Cal AI
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'With\nCal AI',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                    height: 1.3,
                                  ),
                                ),
                                SizedBox(height: 20),
                                Container(
                                  height: 250,
                                  child: Stack(
                                    children: [
                                      // White background container
                                      Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.05,
                                              ),
                                              blurRadius: 10,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // Animated colored container that grows upward
                                      AnimatedBuilder(
                                        animation: _animationController,
                                        builder: (context, child) {
                                          double animatedHeight =
                                              250 *
                                              _containerHeightAnimation.value *
                                              0.8; // ⬅️ only half height
                                          return Align(
                                            alignment: Alignment.bottomCenter,
                                            child: Container(
                                              width: double.infinity,
                                              height: animatedHeight,
                                              decoration: BoxDecoration(
                                                color: Colors.grey[900],
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      20,
                                                    ), // 👈 always round top
                                              ),
                                              child: Center(
                                                child: AnimatedBuilder(
                                                  animation:
                                                      _multiplierAnimation,
                                                  builder: (context, child) {
                                                    return Text(
                                                      '${_multiplierAnimation.value.toStringAsFixed(1).replaceAll('.0', '')}X',
                                                      style: TextStyle(
                                                        fontSize: 22,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: Colors.white,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      // Description (moved inside gradient box)
                      Text(
                        'Cal AI makes it easy and holds\nyou accountable',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[700],
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 40),

                // Continue button
                Container(
                  width: double.infinity,
                  height: 60,
                  margin: EdgeInsets.only(bottom: 30),
                  child: ElevatedButton(
                    onPressed: widget.onContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[900],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Continue',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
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
