import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/base.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      // checkLogin();
    });

    // UserModel user = UserModel(
    //   id: "na",
    //   name: "na",
    //   email: "na",
    //   password: "na",
    // );

    // // Navigate to BaseScreen after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BaseScreen(),
          
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.abc)
            // Image(
            //   // image: AssetImage("assets/images/logo.png"),
            //   width: 150,
            // ),
          ],
        ),
      ),
    );
  }

  // void checkLogin() async {
  //   SharedPreferences.setMockInitialValues({});
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String email = (prefs.getString('email')) ?? '';
  //   String password = (prefs.getString('password')) ?? '';
  //   bool seenOnBoard = prefs.getBool('seenOnBoard') ?? false;
  //   bool rememberMe = (prefs.getBool('rememberMe') ?? false);
  //   UserModel user;
    // if (!seenOnBoard) {
    //   // If the user hasn't seen the onboarding screen, navigate to it
    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(
    //       builder: (content) => const OnBoardingScreen(),
    //     ),
    //   );
    //   print("seenOnBoard is: $seenOnBoard");
    //   return;
    // }

    // if (seenOnBoard) {
    //   // If the user hasn't seen the onboarding screen, navigate to it
    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(
    //       builder: (content) => const OnBoardingScreen(),
    //     ),
    //   );
    //   print("seenOnBoard is: $seenOnBoard");
    //   return;
    // }

    // if (!rememberMe) {
    //   print("login using anonymous user");
    //   // If the user opted not to be remembered, create a placeholder user and navigate to the main screen
    //   user = UserModel(
    //     id: "na",
    //     name: "na",
    //     email: "na",
    //     password: "na",
    //     status: "na",
    //     registered_at: "na"
    //   );

    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(
    //       builder: (content) => BaseScreen(
    //         user: user,
    //         index: 0,
    //       ),
    //     ),
    //   );
    //   return;
    // }
  // }
}
