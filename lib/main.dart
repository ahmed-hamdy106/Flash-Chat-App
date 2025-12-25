import 'package:flash_chat3/AuthProvider/AuthProvider.dart';
import 'package:flash_chat3/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flash_chat3/Screens/ChatScreen/ChatScreen.dart';
import 'package:flash_chat3/Screens/LoginScreen/LoginScreen.dart';
import 'package:flash_chat3/Screens/SplashScreen/SplashScreen.dart';
import 'package:flash_chat3/Screens/signup/signup.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    ChangeNotifierProvider<AuthProvider>(
      create: (_) => AuthProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      themeMode: ThemeMode.system,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (context) => const SplashScreen(),
        LoginScreen.routeName: (context) => LoginScreen(),
        SignUpScreen.routeName: (context) => SignUpScreen(),
        ChatScreen.routeName: (context) => ChatScreen(),
      },
    );
  }
}
