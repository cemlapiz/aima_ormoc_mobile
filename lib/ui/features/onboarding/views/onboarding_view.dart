import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/app_theme.dart';

import 'package:material_symbols_icons/symbols.dart';

class OnboardingStepData {
  const OnboardingStepData({
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.imageAsset,
  });

  final int stepNumber;
  final String title;
  final String description;
  final String imageAsset;
}

class OnboardingView extends StatefulWidget {
  const OnboardingView({
    super.key,
    required this.onFinish,
    this.isDarkMode = false,
  });

  final VoidCallback onFinish;
  final bool isDarkMode;

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  static const List<OnboardingStepData> _steps = [
    OnboardingStepData(
      stepNumber: 1,
      title: 'Safe Blood,\nBetter Tomorrow',
      description: 'We ensure every blood unit is properly stored, tracked, and ready when it\'s needed most.',
      imageAsset: 'assets/images/bloodinventory.png',
    ),
    OnboardingStepData(
      stepNumber: 2,
      title: 'Track & Manage\nExpiry Dates',
      description: 'Monitor blood unit expiry dates and get timely reminders to reduce wastage and save lives.',
      imageAsset: 'assets/images/bloodexpiry.png',
    ),
    OnboardingStepData(
      stepNumber: 3,
      title: 'Donate Blood,\nSave Lives',
      description: 'Be a hero. Donate blood and help people in need, because every drop counts.',
      imageAsset: 'assets/images/blooddonation.png',
    ),
  ];

  void _nextStep() {
    if (_currentIndex < _steps.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOut,
      );
    } else {
      widget.onFinish();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    final isLastPage = _currentIndex == _steps.length - 1;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar: Skip Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  M3EButton(
                    onPressed: widget.onFinish,
                    style: M3EButtonStyle.text,
                    child: const Text('Skip'),
                  ),
                ],
              ),
            ),

            // Center: Swipeable PageView with Artwork & Descriptions
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _steps.length,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                itemBuilder: (context, index) {
                  final step = _steps[index];
                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 40),
                          // Illustration with soft container and BoxFit.contain
                          Center(
                            child: Container(
                              height: 290,
                              constraints: const BoxConstraints(maxHeight: 330),
                              alignment: Alignment.center,
                              child: Image.asset(
                                step.imageAsset,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  // Fallback to .jpg extension if needed
                                  final jpgPath = step.imageAsset.replaceAll(
                                    '.png',
                                    '.jpg',
                                  );
                                  return Image.asset(
                                    jpgPath,
                                    fit: BoxFit.contain,
                                    errorBuilder: (ctx, err, stack) => Icon(
                                      Symbols.bloodtype_rounded,
                                      size: 100,
                                      color: AppColors.primaryRed,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),

                          const SizedBox(height: 36),

                          // Title
                          Text(
                            step.title,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              height: 1.2,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF0F172A),
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Subtitle / Description
                          Text(
                            step.description,
                            style: TextStyle(
                              fontSize: 14.5,
                              height: 1.5,
                              fontWeight: FontWeight.w400,
                              color: isDark
                                  ? const Color(0xFF94A3B8)
                                  : const Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bottom Navigation Row matching Reference UI:
            // Left: 3-dot page indicator
            // Right: Next circular button (Pages 1 & 2) or "Get Started" pill button (Page 3)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Three-dots Page Indicator
                  Row(
                    children: List.generate(_steps.length, (index) {
                      final isActive = index == _currentIndex;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.only(right: 8),
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isActive
                              ? AppColors.primaryRed
                              : (isDark
                                    ? const Color(0xFF334155)
                                    : const Color(0xFFE2E8F0)),
                        ),
                      );
                    }),
                  ),

                  // Action Button
                  if (isLastPage)
                    // Page 3: "Get Started" Pill Button
                    M3EButton(
                      onPressed: _nextStep,
                      style: M3EButtonStyle.filled,
                      child: const Text('Get Started'),
                    )
                  else
                    // Pages 1 & 2: Circular Next Arrow Button
                    M3EIconButton(
                      onPressed: _nextStep,
                      icon: const Icon(Symbols.arrow_forward_rounded),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
