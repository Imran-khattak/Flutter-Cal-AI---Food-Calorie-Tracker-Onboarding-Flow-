import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Accomplishment extends StatefulWidget {
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  final AnimationController staggerController;
  final VoidCallback onContinue;

  Accomplishment({
    required this.fadeAnimation,
    required this.slideAnimation,
    required this.staggerController,
    required this.onContinue,
  });

  @override
  _AccomplishmentState createState() => _AccomplishmentState();
}

class _AccomplishmentState extends State<Accomplishment> {
  String? selectedFrequency;

  final List<Map<String, dynamic>> frequencies = [
    {
      'range': 'Eat and live healthier',
      'icon': Icons.restaurant_menu, // 🍽 for healthy eating
    },
    {
      'range': 'Boost my energy and mood',
      'icon': Icons.bolt, // ⚡ energy & mood boost
    },
    {
      'range': 'Stay motivated and consistent',
      'icon': Icons.flag, // 🚩 motivation & goals
    },
    {
      'range': 'Feel better about my body',
      'icon': Icons.fitness_center, // 🏋️‍♂️ body & fitness
    },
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
                    "Do you follow a specific diet?",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),

                  SizedBox(height: 40),
                  Expanded(
                    child: SingleChildScrollView(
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
                                              Flexible(
                                                child: Text(
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                  frequency['range'],
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                    color: isSelected
                                                        ? Colors.white
                                                        : Colors.black,
                                                  ),
                                                ),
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
