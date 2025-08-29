import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WorkoutFrequencyPage extends StatefulWidget {
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  final AnimationController staggerController;
  final VoidCallback onContinue;

  WorkoutFrequencyPage({
    required this.fadeAnimation,
    required this.slideAnimation,
    required this.staggerController,
    required this.onContinue,
  });

  @override
  _WorkoutFrequencyPageState createState() => _WorkoutFrequencyPageState();
}

class _WorkoutFrequencyPageState extends State<WorkoutFrequencyPage> {
  String? selectedFrequency;

  final List<Map<String, dynamic>> frequencies = [
    {
      'range': '0 - 2',
      'description': 'Workouts now and then',
      'icon': Icons.circle,
    },
    {
      'range': '3 - 5',
      'description': 'A few workouts per week',
      'icon': Icons.more_horiz,
    },
    {'range': '6+', 'description': 'Dedicated athlete', 'icon': Icons.apps},
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.fadeAnimation,
      builder: (context, child) {
        return FadeTransition(
          opacity: widget.fadeAnimation,
          child: SlideTransition(
            position: widget.slideAnimation,
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Text(
                    'How many workouts do you do per week?',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Choose the option that best aligns with you.',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 40),
                  Expanded(
                    child: Column(
                      children: frequencies.asMap().entries.map((entry) {
                        final index = entry.key;
                        final frequency = entry.value;
                        final isSelected =
                            selectedFrequency == frequency['range'];

                        return AnimatedBuilder(
                          animation: widget.staggerController,
                          builder: (context, child) {
                            // Calculate staggered animation delay for each item
                            final delay = index * 0.2;
                            final end = delay + 0.5;
                            final itemAnimation =
                                Tween<double>(begin: 0.0, end: 1.0).animate(
                                  CurvedAnimation(
                                    parent: widget.staggerController,
                                    curve: Interval(
                                      delay,
                                      end.clamp(
                                        0.0,
                                        1.0,
                                      ), // Ensure it doesn't exceed 1.0
                                      curve: Curves.easeOutBack,
                                    ),
                                  ),
                                );

                            final slideItemAnimation =
                                Tween<Offset>(
                                  begin: Offset(0.4, 0),
                                  end: Offset.zero,
                                ).animate(
                                  CurvedAnimation(
                                    parent: widget.staggerController,
                                    curve: Interval(
                                      delay,
                                      end.clamp(
                                        0.0,
                                        1.0,
                                      ), // Ensure it doesn't exceed 1.0
                                      curve: Curves.easeOutCubic,
                                    ),
                                  ),
                                );

                            return FadeTransition(
                              opacity: itemAnimation,
                              child: SlideTransition(
                                position: slideItemAnimation,
                                child: AnimatedContainer(
                                  duration: Duration(milliseconds: 200),
                                  margin: EdgeInsets.only(bottom: 16),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: () {
                                        HapticFeedback.lightImpact();
                                        setState(() {
                                          selectedFrequency =
                                              frequency['range'];
                                        });
                                      },
                                      child: AnimatedContainer(
                                        duration: Duration(milliseconds: 200),
                                        padding: EdgeInsets.all(20),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? Colors.black
                                              : Colors.grey[100],
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: isSelected
                                                ? Colors.black
                                                : Colors.transparent,
                                            width: 2,
                                          ),
                                          boxShadow: isSelected
                                              ? [
                                                  BoxShadow(
                                                    color: Colors.black
                                                        .withOpacity(0.1),
                                                    blurRadius: 8,
                                                    offset: Offset(0, 2),
                                                  ),
                                                ]
                                              : null,
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 40,
                                              height: 40,
                                              decoration: BoxDecoration(
                                                color: isSelected
                                                    ? Colors.white
                                                    : Colors.white,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Icon(
                                                frequency['icon'],
                                                color: isSelected
                                                    ? Colors.black
                                                    : Colors.black,
                                                size: 20,
                                              ),
                                            ),
                                            SizedBox(width: 16),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  frequency['range'],
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                    color: isSelected
                                                        ? Colors.white
                                                        : Colors.black,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  frequency['description'],
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    color: isSelected
                                                        ? Colors.grey[300]
                                                        : Colors.grey[600],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: selectedFrequency != null
                          ? widget.onContinue
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedFrequency != null
                            ? Colors.black
                            : Colors.grey[300],
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: selectedFrequency != null ? 4 : 0,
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
        );
      },
    );
  }
}
