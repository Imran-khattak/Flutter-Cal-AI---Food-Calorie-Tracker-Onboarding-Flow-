import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GenderSelectionPage extends StatefulWidget {
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  final AnimationController staggerController;
  final VoidCallback onContinue;

  GenderSelectionPage({
    required this.fadeAnimation,
    required this.slideAnimation,
    required this.staggerController,
    required this.onContinue,
  });

  @override
  _GenderSelectionPageState createState() => _GenderSelectionPageState();
}

class _GenderSelectionPageState extends State<GenderSelectionPage> {
  String? selectedGender;

  final List<String> genders = ['Female', 'Male', 'Other'];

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
                    'Choose your Gender',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Choose the gender your physiology best aligns with.',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 60),
                  Expanded(
                    child: Column(
                      children: genders.asMap().entries.map((entry) {
                        final index = entry.key;
                        final gender = entry.value;
                        final isSelected = selectedGender == gender;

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
                                          selectedGender = gender;
                                        });
                                      },
                                      child: AnimatedContainer(
                                        duration: Duration(milliseconds: 200),
                                        width: double.infinity,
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
                                        child: Text(
                                          gender,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: isSelected
                                                ? Colors.white
                                                : Colors.black,
                                          ),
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
                      onPressed: selectedGender != null
                          ? widget.onContinue
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedGender != null
                            ? Colors.black
                            : Colors.grey[300],
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: selectedGender != null ? 4 : 0,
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
