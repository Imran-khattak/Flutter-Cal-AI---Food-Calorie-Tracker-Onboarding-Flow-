import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ReferralSourcePage extends StatefulWidget {
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  final AnimationController staggerController;
  final VoidCallback onContinue;

  ReferralSourcePage({
    required this.fadeAnimation,
    required this.slideAnimation,
    required this.staggerController,
    required this.onContinue,
  });

  @override
  _ReferralSourcePageState createState() => _ReferralSourcePageState();
}

class _ReferralSourcePageState extends State<ReferralSourcePage> {
  String? selectedSource;

  final List<Map<String, dynamic>> sources = [
    {'name': 'Instagram', 'icon': Icons.camera_alt, 'color': Colors.purple},
    {'name': 'Facebook', 'icon': Icons.facebook, 'color': Colors.blue[800]},
    {'name': 'Tik Tok', 'icon': Icons.music_note, 'color': Colors.black},
    {'name': 'YouTube', 'icon': Icons.play_arrow, 'color': Colors.red},
    {'name': 'Google', 'icon': Icons.search, 'color': Colors.blue},
    {
      'name': 'Friend or family',
      'icon': Icons.people,
      'color': Colors.grey[700],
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
                    'Where did you hear about us?',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 40),
                  Expanded(
                    child: ListView.builder(
                      itemCount: sources.length,
                      itemBuilder: (context, index) {
                        final source = sources[index];
                        final isSelected = selectedSource == source['name'];

                        return AnimatedBuilder(
                          animation: widget.staggerController,
                          builder: (context, child) {
                            // Calculate staggered animation delay for each item
                            final delay = index * 0.1; // Reduced from 0.15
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
                                  begin: Offset(0.3, 0),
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
                                          selectedSource = source['name'];
                                        });
                                      },
                                      child: AnimatedContainer(
                                        duration: Duration(milliseconds: 200),
                                        padding: EdgeInsets.all(16),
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
                                                    : source['color'],
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: Icon(
                                                source['icon'],
                                                color: isSelected
                                                    ? source['color']
                                                    : Colors.white,
                                                size: 20,
                                              ),
                                            ),
                                            SizedBox(width: 16),
                                            Text(
                                              source['name'],
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: isSelected
                                                    ? Colors.white
                                                    : Colors.black,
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
                      },
                    ),
                  ),
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: selectedSource != null
                          ? widget.onContinue
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedSource != null
                            ? Colors.black
                            : Colors.grey[300],
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: selectedSource != null ? 4 : 0,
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
