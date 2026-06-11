import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import 'mode_selection_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late AnimationController _illustrationController;
  late AnimationController _fadeController;
  late Animation<double> _illustrationY;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    _illustrationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();

    _illustrationY = Tween<double>(begin: -10, end: 10).animate(
      CurvedAnimation(
        parent: _illustrationController,
        curve: Curves.easeInOut,
      ),
    );
    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _illustrationController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < AppStrings.onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _navigateToModeSelection();
    }
  }

  void _navigateToModeSelection() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, a, _) => const ModeSelectionScreen(),
        transitionDuration: const Duration(milliseconds: 600),
        transitionsBuilder: (context, animation, _, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeInOutCubic),
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          // ── Background decorations ──────────────────────────────
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            top: 40,
            right: -30,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withValues(alpha: 0.1),
              ),
            ),
          ),

          // ── Main content ────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // Skip button
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 24, top: 12),
                    child: GestureDetector(
                      onTap: _navigateToModeSelection,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Skip',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Pages
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: AppStrings.onboardingData.length,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                      _fadeController.forward(from: 0);
                    },
                    itemBuilder: (context, index) {
                      return _OnboardingPage(
                        data: AppStrings.onboardingData[index],
                        index: index,
                        illustrationY: _illustrationY,
                        fadeIn: _fadeIn,
                        screenSize: size,
                      );
                    },
                  ),
                ),

                // Bottom section
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 0, 32, 40),
                  child: Column(
                    children: [
                      // Page indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          AppStrings.onboardingData.length,
                          (i) => _PageDot(
                            isActive: i == _currentPage,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 36),

                      // Next / Get Started button
                      _NextButton(
                        isLast:
                            _currentPage ==
                            AppStrings.onboardingData.length - 1,
                        onTap: _nextPage,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Single onboarding page ─────────────────────────────────────────────────────
class _OnboardingPage extends StatelessWidget {
  final Map<String, String> data;
  final int index;
  final Animation<double> illustrationY;
  final Animation<double> fadeIn;
  final Size screenSize;

  const _OnboardingPage({
    required this.data,
    required this.index,
    required this.illustrationY,
    required this.fadeIn,
    required this.screenSize,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          const SizedBox(height: 16),

          // Illustration card
          Expanded(
            flex: 5,
            child: AnimatedBuilder(
              animation: illustrationY,
              builder: (_, child) {
                return Transform.translate(
                  offset: Offset(0, illustrationY.value),
                  child: child,
                );
              },
              child: _IllustrationCard(index: index, size: screenSize),
            ),
          ),

          const SizedBox(height: 40),

          // Text content
          Expanded(
            flex: 3,
            child: FadeTransition(
              opacity: fadeIn,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Index tag
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.accent, AppColors.accentLight],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '0${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    data['title']!,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                      height: 1.2,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    data['subtitle']!,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.textMedium,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Illustration card per page ─────────────────────────────────────────────────
class _IllustrationCard extends StatelessWidget {
  final int index;
  final Size size;

  const _IllustrationCard({required this.index, required this.size});

  @override
  Widget build(BuildContext context) {
    final configs = [
      _IllustrationConfig(
        gradientColors: [const Color(0xFFEEECFF), const Color(0xFFD8D4FF)],
        icon: Icons.monitor_heart_rounded,
        accentColor: AppColors.primary,
        metricWidgets: [
          _MetricChip(label: 'Steps', value: '9,810', icon: Icons.directions_walk_rounded, color: AppColors.primary),
          _MetricChip(label: 'Calories', value: '500 kcal', icon: Icons.local_fire_department_rounded, color: AppColors.warning),
          _MetricChip(label: 'Sleep', value: '7.5 hrs', icon: Icons.bedtime_rounded, color: AppColors.accent),
        ],
      ),
      _IllustrationConfig(
        gradientColors: [const Color(0xFFE8FBF7), const Color(0xFFCCF5ED)],
        icon: Icons.qr_code_scanner_rounded,
        accentColor: AppColors.accent,
        metricWidgets: [
          _MetricChip(label: 'Safe', value: '12 items', icon: Icons.check_circle_rounded, color: AppColors.success),
          _MetricChip(label: 'Flagged', value: '3 items', icon: Icons.warning_rounded, color: AppColors.warning),
          _MetricChip(label: 'Score', value: '8.4 / 10', icon: Icons.star_rounded, color: AppColors.primary),
        ],
      ),
      _IllustrationConfig(
        gradientColors: [const Color(0xFFFFF0E8), const Color(0xFFFFDDD0)],
        icon: Icons.people_rounded,
        accentColor: AppColors.warning,
        metricWidgets: [
          _MetricChip(label: 'Senior', value: '60+', icon: Icons.elderly_rounded, color: AppColors.primaryDark),
          _MetricChip(label: 'Female', value: 'Wellness', icon: Icons.female_rounded, color: const Color(0xFFE91E8C)),
          _MetricChip(label: 'Male', value: 'Fitness', icon: Icons.male_rounded, color: AppColors.primary),
        ],
      ),
    ];

    final config = configs[index];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: config.gradientColors,
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: config.accentColor.withValues(alpha: 0.15),
            blurRadius: 40,
            spreadRadius: 0,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background pattern circles
          Positioned(
            top: -30,
            right: -30,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: config.accentColor.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            bottom: -20,
            left: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: config.accentColor.withValues(alpha: 0.06),
              ),
            ),
          ),

          // Main content
          Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Central icon badge
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: config.accentColor.withValues(alpha: 0.15),
                    border: Border.all(
                      color: config.accentColor.withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    config.icon,
                    size: 44,
                    color: config.accentColor,
                  ),
                ),
                const SizedBox(height: 28),

                // Metric chips row
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: config.metricWidgets,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IllustrationConfig {
  final List<Color> gradientColors;
  final IconData icon;
  final Color accentColor;
  final List<Widget> metricWidgets;

  const _IllustrationConfig({
    required this.gradientColors,
    required this.icon,
    required this.accentColor,
    required this.metricWidgets,
  });
}

class _MetricChip extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _MetricChip({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.textMedium,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Page dot indicator ─────────────────────────────────────────────────────────
class _PageDot extends StatelessWidget {
  final bool isActive;
  final Color color;

  const _PageDot({required this.isActive, required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 28 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? color : color.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// ── Next / Get Started button ──────────────────────────────────────────────────
class _NextButton extends StatelessWidget {
  final bool isLast;
  final VoidCallback onTap;

  const _NextButton({required this.isLast, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity,
        height: 58,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [AppColors.primaryLight, AppColors.primary],
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.4),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isLast ? AppStrings.getStarted : AppStrings.next,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.arrow_forward_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
