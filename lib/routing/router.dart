import 'package:go_router/go_router.dart';
import 'package:smarthire/view/1_landing_screen.dart';
import 'package:smarthire/view/2_registration_screen.dart';
import 'package:smarthire/view/3_otp_verification_screen.dart';
import 'package:smarthire/view/4_profile_introduction_screen.dart';
import 'package:smarthire/view/5_upload_adhaar_screen.dart';
import 'package:smarthire/view/6_camera_upload.dart';
import 'package:smarthire/view/7_create_profile.dart';
import 'package:smarthire/view/8_create_profile_personal.dart';
import 'package:smarthire/view/9_create_profile_other.dart';
import 'package:smarthire/view/10_job_appy_start.dart';
import 'package:smarthire/view/11_job_apply_selecttitle.dart';
import 'package:smarthire/view/13_job_profile.dart';
import 'package:smarthire/view/14_job_profile_personal.dart';
import 'package:smarthire/view/15_job_profile_education.dart';
import 'package:smarthire/view/16_job_profile_documents.dart';
import 'package:smarthire/view/17_job_profile_address.dart';
import 'package:smarthire/view/18_job_profile_experience.dart';
import 'package:smarthire/view/19_job_profile_physical.dart';
import 'package:smarthire/view/20_job_profile_family.dart';
import 'package:smarthire/view/21_job_profile_bank.dart';
import 'package:smarthire/view/22_job_profile_languages.dart';
import 'package:smarthire/view/23_job_profile_appointment.dart';
import 'package:smarthire/view/24_job_profile_payment.dart';




final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'profileIntro',
      builder: (_, _) => const LandingScreen(),
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      builder: (_, __) => const RegistrationScreen(isRegister: true),
    ),

    GoRoute(
      path: '/sign-in',
      name: 'signIn',
      builder: (_, __) => const RegistrationScreen(isRegister: false),
    ),

    GoRoute(
      path: '/otp-verification',
      name: 'otpVerification',
      builder: (_, __) => const OtpVerificationScreen(),
    ),
    GoRoute(
      path: '/profile-introduction',
      name: 'profileIntroduction',
      builder: (_, _) => const ProfileIntroductionScreen(),
    ),
    GoRoute(
      path: '/upload-adhaar',
      name: 'uploadAdhaar',
      builder: (_, _) => const UploadAdhaarScreen(),
    ),
    GoRoute(
      path: '/SmarthireDashboard',
      name: 'SmarthireDashboard',
      builder: (_, _) => SmarthireDashboard(),
    ),
    GoRoute(
      path: '/select-applytitle',
      name: 'select-applytitle',
      builder: (_, _) => const JobApplicationScreen(),
    ),
    GoRoute(
      path: '/camera-upload/:uploadorscan',
      name: 'cameraUpload',

      builder: (context, state) {
        final uploadorscan = state.pathParameters['uploadorscan'] == 'true';
        return CameraUpload(uploadorscan: uploadorscan);
      },
    ),
    GoRoute(
      path: '/create_profile/:activeIndex',
      name: 'create_profile',

      builder: (context, state) {
        final activeIndexStr = state.pathParameters['activeIndex'] ?? '1';
        final index = int.tryParse(activeIndexStr) ?? 0;
        return create_profile(activeIndex: index);

      },
    ),
    GoRoute(
      path: '/create_profile_personal',
      name: 'create_profile_personal',
      builder: (_, _) => const create_profile_personal(),
    ),
    GoRoute(
      path: '/create_profile_other',
      name: 'create_profile_other',
      builder: (_, _) => const CreateProfileOther(),
    ),
    GoRoute(
      path: '/job_profile/:activeIndex/:jobtitle',
      name: 'job_profile',
      builder: (context, state) {
        final indexString = state.pathParameters['activeIndex'] ?? '0';
        final jobtitle = state.pathParameters['jobtitle'] ?? '';
        final index = int.tryParse(indexString) ?? 0;

        print('Navigating to job_profile');
        print('activeIndex (raw): $indexString');
        print('activeIndex (parsed): $index');
        print('jobtitle: $jobtitle');

        return job_profile(activeIndex: index, jobtitle: jobtitle);
      },
    ),

    GoRoute(
      path: '/job_profile_personal',
      name: 'job_profile_personal',
      builder: (_, _) => const job_profile_personal(),
    ),
    GoRoute(
      path: '/job_profile_education',
      name: 'job_profile_education',
      builder: (_, _) => const job_profile_education(),
    ),
    GoRoute(
      path: '/job_profile_documents',
      name: 'job_profile_documents',
      builder: (_, _) => const job_profile_documents(),
    ),
  ],
);


