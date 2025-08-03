import 'package:flutter/material.dart';
import 'package:nikah_plus/screens/shared_conversations_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/get_started_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/about_you_who.dart';
import 'screens/about_you_screen.dart';
import 'screens/about_you_birthday_screen.dart';
import 'screens/about_you_picture_screen.dart';
import 'screens/marriage_family_screen.dart';
import 'screens/interests_personality_screen.dart';
import 'screens/voice_video_introduction_screen.dart';
import 'screens/video_introduction_screen.dart';
import '/screens/bio_input_screen.dart';
import '/screens/bio_details_screen.dart';
import '/screens/interests_and_personality_screen.dart';
import '/screens/home_screen.dart';
import '/screens/membership_plans_screen.dart';
import '/screens/discover_matches_screen.dart';
import '/screens/quick_matches_screen.dart';
import '/screens/swipe_matches_screen.dart';
import '/screens/family_panel_screen.dart';
import '/screens/family_members_screen.dart'; 
import 'screens/linked_profiles_screen.dart';
import 'screens/firasa_personality_screen.dart';
import 'screens/inbox_screen.dart';

void main() {
  runApp(const NikahPlusApp());
}

class NikahPlusApp extends StatelessWidget {
  const NikahPlusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nikah Plus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        primarySwatch: Colors.brown,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/get_started': (context) => const GetStartedScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/sign_in': (context) => const SignInScreen(),
        '/sign_up': (context) => const SignUpScreen(),
        '/about_you_who': (context) => const AboutYouWhoScreen(),
        '/about_you': (context) => const AboutYouScreen(),
        '/birthday': (context) => const AboutYouBirthdayScreen(),
        '/about_you_picture': (context) => const AboutYouPictureScreen(),
        '/marriage_family': (context) => const MarriageFamilyScreen(),
        '/interests_personality': (context) =>
            const InterestsPersonalityScreen(),
        '/voice_video_introduction': (context) =>
            const VoiceVideoIntroductionScreen(),
        '/video_introduction_screen': (context) =>
            const VideoIntroductionScreen(),
        '/bio_input_screen': (context) => const BioInputScreen(),
        '/bio_details_screen': (context) => const BioDetailsScreen(),
        '/interests_and_personality_screen': (context) =>
            const InterestsAndPersonalityScreen(),
        '/home_screen': (context) => const HomeScreen(),
        '/membership_plans': (context) => const MembershipPlansScreen(),
        '/discover_matches': (context) => const DiscoverMatchesScreen(),
       '/quick_matches': (context) => const QuickMatchesScreen(),
        '/swipe_matches': (context) => const SwipeMatchesScreen(),
        '/family': (context) => const FamilyPanelScreen(),
        '/famil_members': (context) => const FamilyMembersScreen(),
        '/shared_conversations': (context) => const SharedConversationsScreen(),
        '/linked_profiles': (context) => const LinkedProfilesScreen(),
         '/firasa_personality': (context) => const FirasaPersonalityScreen(),
           '/inbox_screen': (context) => const InboxScreen(),

        
      },
    );
  }
}
