import 'package:flutter/material.dart';
import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/language_chip.dart';
import 'package:smarthire/widget/onboarding_slides.dart';
import 'package:smarthire/view/2_registration_screen.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/svg.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(width: 117, child: SvgPicture.asset('assets/logo/smarthire.svg', fit: BoxFit.contain,),),
            const LanguageChip(),              // ✅ your existing widget
          ],
        ),

      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              // 🔹 Slider (swipeable slides)
              SizedBox(
                //color: AppColors.debugColor.withOpacity(0.3),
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
                  //color: AppColors.debugColor.withOpacity(0.3),
                  child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                      //color: AppColors.debugColor.withOpacity(0.3),
                      child: Column(
                        children: [
                          AppButton(height: 44, width: 320, text: "Register",
                            onPressed: () => context.go('/register'),
                          ),
                          SizedBox(height:26),
                          // Add Sign In text
                          SizedBox(
                              width: 254,
                              height: 22,
                              //color: AppColors.debugColor.withOpacity(0.3),
                              child: Row(
                                children: [
                                  AppText(
                                    "Already have an account? ",
                                    fontWeight: 400,
                                    fontSize: 16,
                                    color: AppColors.subtext,
                                    alignment: Alignment.center,
                                  ),
                                  _SignInLink()
                                ],
                              )
                          )
                        ],
                      )
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignInLink extends StatelessWidget {
  const _SignInLink();
  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {},
        child: const AppText(
          'Sign In',
          fontSize: 16,
          fontWeight: 700,
          color: AppColors.red,
          alignment: Alignment.center,
        )
    );
  }
}