import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/router/route_names.dart';
import '../widgets/onboarding_indicator.dart';
import '../widgets/onboarding_slide.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _ctrl = PageController();
  int _current = 0;

  static const _slides = [
    (
      title: 'Welcome',
      subtitle: 'Discover amazing content',
      icon: Icons.explore,
    ),
    (
      title: 'Listen & Watch',
      subtitle: 'Audio and video in one place',
      icon: Icons.play_circle,
    ),
    (
      title: 'Stay Updated',
      subtitle: 'Never miss new releases',
      icon: Icons.notifications,
    ),
  ];

  Future<void> _complete() async {
    final prefs = await ref.read(prefsServiceProvider.future);
    await prefs.setFirstLaunch(false);
    if (mounted) context.go(RouteNames.login);
  }

  void _next() {
    if (_current < _slides.length - 1) {
      _ctrl.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _complete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _current == _slides.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: _complete,
                child: const Text('Skip'),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _ctrl,
                itemCount: _slides.length,
                onPageChanged: (i) => setState(() => _current = i),
                itemBuilder: (_, i) => OnboardingSlide(
                  title: _slides[i].title,
                  subtitle: _slides[i].subtitle,
                  icon: _slides[i].icon,
                  iconColor: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            OnboardingIndicator(count: _slides.length, current: _current),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _next,
                  child: Text(isLast ? 'Get Started' : 'Next'),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }
}
