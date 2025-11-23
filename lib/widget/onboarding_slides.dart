import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_text.dart';

class SlideData {
  final String mainSvg; // 314x314
  final String text;    // C2_1
  final String subSvg;  // indicator asset for this slide
  const SlideData({required this.mainSvg, required this.text, required this.subSvg});
}

class OnboardingSlides extends StatefulWidget {
  final List<SlideData> slides;
  const OnboardingSlides({super.key, required this.slides});

  @override
  State<OnboardingSlides> createState() => _OnboardingSlidesState();
}

class _OnboardingSlidesState extends State<OnboardingSlides> {
  final PageController _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Debug tint
    final Color dbg = AppColors.white;

    return Center(
      // C0 (Super Container) — swipe anywhere here
      child: Container(
        color: dbg,
        child: SizedBox(
          width: 360,
          height: 544, // 320 + 40 + 184
          child: Column(
            children: [
              // ---------- C1 (main image) + C2_1 (text) inside PageView ----------
              SizedBox(
                width: 360,
                height: 320 + 40 + 120 + 16, // 496 (everything except indicator row)
                child: PageView.builder(
                  controller: _controller,
                  itemCount: widget.slides.length,
                  onPageChanged: (i) => setState(() => _index = i), // updates indicator only (no slide anim)
                  itemBuilder: (context, i) {
                    final s = widget.slides[i];
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // C1 — main SVG (target 314x314 inside 320 box)
                        Container(
                          width: 360,
                          height: 320,
                          color: dbg,
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: 314,
                            height: 314,
                            child: SvgPicture.asset(
                              'assets/illustration/${s.mainSvg}',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),

                        // C2_1 — text (120 high)
                        Container(
                          width: 360,
                          height: 120,
                          color: dbg,
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          /*child: Text(
                            s.text,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),*/
                          child: AppText(
                            textAlign: TextAlign.center,
                            alignment: Alignment.center,
                            s.text,
                            fontSize: 28,
                            fontWeight: 800,
                            lineHeightPercent: 144,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    );
                  },
                ),
              ),

              // ---------- C2_2 (indicator) with smooth animation ----------
              Container(
                width: 360,
                height: 48,
                color: dbg,
                alignment: Alignment.center,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  transitionBuilder: (child, animation) {
                    // Fade + slight vertical slide for polish
                    final offset = Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
                        .animate(animation);
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(position: offset, child: child),
                    );
                  },
                  child: SizedBox(
                    key: ValueKey(widget.slides[_index].subSvg), // IMPORTANT so AnimatedSwitcher detects change
                    height: 48,
                    child: SvgPicture.asset(
                      'assets/icons/${widget.slides[_index].subSvg}',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
