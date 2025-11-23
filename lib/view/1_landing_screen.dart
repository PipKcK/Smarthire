import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/language_chip.dart';
import 'package:smarthire/widget/onboarding_slides.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 120,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: SvgPicture.asset(
            'assets/logo/smarthire.svg',
            width: 117,
            height: 30,
            fit: BoxFit.contain,
          ),
        ),
        actions: const [LanguageChip()],
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                width: 360,
                height: 544,
                child: OnboardingSlides(
                  slides: const [
                    SlideData(
                      mainSvg: 'megaphone.svg',
                      text: 'Real-Time Application Tracking',
                      subSvg: 'slide_left.svg',
                    ),
                    SlideData(
                      mainSvg: 'mobile_app.svg',
                      text: 'Manage and track application directly from your phone',
                      subSvg: 'slide_right.svg',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: 360,
                height: 112,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 20,
                  ),
                  child: Column(
                    children: [
                      AppButton(
                        height: 44,
                        width: 360,
                        text: 'Register',
                        onPressed: () => context.push('/register'),
                      ),
                      const SizedBox(height: 26),
                      SizedBox(
                        width: 254,
                        height: 22,
                        child: Row(
                          children: [
                            const AppText(
                              'Already have an account? ',
                              fontWeight: 400,
                              fontSize: 16,
                              color: AppColors.subtext,
                              alignment: Alignment.center,
                            ),
                            InkWell(
                              onTap: () => context.push('/sign-in'),
                              child: const AppText(
                                'Sign In',
                                fontSize: 16,
                                fontWeight: 700,
                                color: AppColors.red,
                                alignment: Alignment.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
