import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'package:smarthire/theme/app_colors.dart';
import 'package:smarthire/widget/app_button.dart';
import 'package:smarthire/widget/app_text.dart';
import 'package:smarthire/widget/language_chip.dart';

class ProfileIntroductionScreen extends StatelessWidget {
  const ProfileIntroductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Align(alignment: Alignment.centerRight, child: const LanguageChip(),),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              // Content section
              SizedBox(
                width: 360,
                height: 628,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 24,
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        width: 320,
                        height: 212,
                        child: SvgPicture.asset(
                          'assets/illustration/profile_card.svg',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 44),
                      SizedBox(
                        width: 320,
                        height: 324,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            SizedBox(
                              width: 320,
                              height: 80,
                              child: AppText(
                                'Let’s complete your profile setup',
                                fontWeight: 600,
                                fontSize: 30,
                                lineHeightPx: 40,
                                color: AppColors.subhead,
                              ),
                            ),
                            SizedBox(height: 16),
                            SizedBox(
                              width: 320,
                              height: 228,
                              child: AppText(
                                'Your mobile number is registered.\n'
                                    'To continue, please create your Profile for this you '
                                    'need to upload your Aadhar card.',
                                fontSize: 18,
                                fontWeight: 500,
                                lineHeightPx: 26,
                                color: AppColors.subtext,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Button section
              SizedBox(
                width: 360,
                height: 64,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                  child: AppButton(height: 44, width: 320, text: 'Verify Aadhaar',
                    //onPressed: () => context.push('/upload-adhaar'),
                    onPressed: () => context.push('/create_profile/2'),
                    //onPressed: () => context.push('/job_profile/0/Security%20Guard'),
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
