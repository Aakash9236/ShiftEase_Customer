import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import 'app_button.dart';
import 'app_card.dart';

/// Highlight feature pill/metric card rendered on a welcome screen slide.
class WelcomeFeatureItem {
  const WelcomeFeatureItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.accentColor,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color? accentColor;
}

/// Rich data definition for each of the 3 onboarding / welcome screens.
class WelcomeSlideData {
  const WelcomeSlideData({
    required this.badgeLabel,
    required this.statPill,
    required this.statIcon,
    required this.imageUrl,
    required this.fallbackIcon,
    required this.title,
    required this.subtitle,
    required this.features,
  });

  final String badgeLabel;
  final String statPill;
  final IconData statIcon;
  final String imageUrl;
  final IconData fallbackIcon;
  final String title;
  final String subtitle;
  final List<WelcomeFeatureItem> features;
}

/// Natural, animated 3-slide welcome experience with verified internet photography,
/// graceful illustrated fallback artwork, highlight metric cards, and adaptive sizing.
class WelcomeShowcaseView extends StatefulWidget {
  const WelcomeShowcaseView({
    super.key,
    required this.slides,
    required this.onFinish,
    this.finalCtaLabel = 'Get Started',
    this.topActionWidget,
  });

  final List<WelcomeSlideData> slides;
  final VoidCallback onFinish;
  final String finalCtaLabel;
  final Widget? topActionWidget;

  @override
  State<WelcomeShowcaseView> createState() => _WelcomeShowcaseViewState();
}

class _WelcomeShowcaseViewState extends State<WelcomeShowcaseView> {
  final PageController _pageController = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isLast = _index == widget.slides.length - 1;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              c.primary.withValues(alpha: 0.06),
              c.background,
              c.background,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.lg,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: c.surface,
                            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                            border: Border.all(color: c.border),
                          ),
                          child: Text(
                            'Step ${_index + 1} of ${widget.slides.length}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: c.primary,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (widget.topActionWidget != null) widget.topActionWidget!,
                            TextButton(
                              onPressed: widget.onFinish,
                              child: const Text('Skip'),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: widget.slides.length,
                        onPageChanged: (i) => setState(() => _index = i),
                        itemBuilder: (ctx, i) => _WelcomeSlidePage(
                          slide: widget.slides[i],
                          active: i == _index,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(widget.slides.length, (i) {
                        final active = i == _index;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: active ? 28 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            gradient: active ? AppGradients.primary : null,
                            color: active ? null : c.divider,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        if (_index > 0) ...[
                          AppButton(
                            label: 'Back',
                            variant: AppButtonVariant.secondary,
                            expand: false,
                            onPressed: () {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 280),
                                curve: Curves.easeOutCubic,
                              );
                            },
                          ),
                          const SizedBox(width: AppSpacing.sm),
                        ],
                        Expanded(
                          child: AppButton(
                            label: isLast ? widget.finalCtaLabel : 'Continue',
                            icon: isLast
                                ? Icons.arrow_forward_rounded
                                : Icons.chevron_right_rounded,
                            onPressed: () {
                              if (isLast) {
                                widget.onFinish();
                              } else {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 280),
                                  curve: Curves.easeOutCubic,
                                );
                              }
                            },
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
  }
}

class _WelcomeSlidePage extends StatelessWidget {
  const _WelcomeSlidePage({
    required this.slide,
    required this.active,
  });

  final WelcomeSlideData slide;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return TweenAnimationBuilder<double>(
      key: ValueKey('${slide.title}_$active'),
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, (1 - t) * 14),
          child: child,
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final heroHeight = (constraints.maxHeight * 0.43).clamp(170.0, 270.0);
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Photographic / Illustrated Hero Stage
                Container(
                  height: heroHeight,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    boxShadow: [
                      BoxShadow(
                        color: c.primary.withValues(alpha: 0.14),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        slide.imageUrl,
                        headers: const {'User-Agent': 'ServiceShiftApp/1.0'},
                        fit: BoxFit.cover,
                        loadingBuilder: (ctx, child, progress) {
                          if (progress == null) return child;
                          return Stack(
                            fit: StackFit.expand,
                            children: [
                              _IllustratedHeroFallback(icon: slide.fallbackIcon),
                              Shimmer.fromColors(
                                baseColor: c.shimmerBase.withValues(alpha: 0.25),
                                highlightColor: c.shimmerHighlight.withValues(alpha: 0.45),
                                child: Container(color: Colors.white),
                              ),
                            ],
                          );
                        },
                        frameBuilder: (ctx, child, frame, wasSynchronouslyLoaded) {
                          if (wasSynchronouslyLoaded || frame != null) {
                            return AnimatedOpacity(
                              opacity: 1,
                              duration: const Duration(milliseconds: 350),
                              child: child,
                            );
                          }
                          return child;
                        },
                        errorBuilder: (_, _, _) =>
                            _IllustratedHeroFallback(icon: slide.fallbackIcon),
                      ),
                      // Natural bottom gradient scrim for legible badge overlay
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: const [0.0, 0.48, 1.0],
                            colors: [
                              Colors.black.withValues(alpha: 0.18),
                              Colors.transparent,
                              const Color(0xFF0F172A).withValues(alpha: 0.78),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 14,
                        left: 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: AppGradients.primary,
                            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                          ),
                          child: Text(
                            slide.badgeLabel,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 14,
                        right: 14,
                        bottom: 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.94),
                            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: c.primary.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                                ),
                                child: Icon(slide.statIcon, size: 16, color: c.primary),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  slide.statPill,
                                  style: const TextStyle(
                                    color: Color(0xFF0F172A),
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.lg),
                Text(
                  slide.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  slide.subtitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),

                // Natural Feature / Information Cards
                ...slide.features.map(
                  (f) {
                    final tone = f.accentColor ?? c.primary;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: AppCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 11,
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(9),
                              decoration: BoxDecoration(
                                color: tone.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                              ),
                              child: Icon(f.icon, size: 20, color: tone),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    f.title,
                                    style: Theme.of(context).textTheme.titleSmall,
                                  ),
                                  Text(
                                    f.subtitle,
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _IllustratedHeroFallback extends StatelessWidget {
  const _IllustratedHeroFallback({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppGradients.primary),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -40,
            right: -30,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -30,
            left: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
            ),
            child: Icon(icon, size: 58, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
