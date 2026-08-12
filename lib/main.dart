import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'app_theme.dart';
import 'constants/app_strings.dart';
import 'screens/home/home_screen.dart';

void main() async {
  // Ensure framework binding is ready before initializing services
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // Force a 2-second timeout on the Firebase initialization loop 
    // to prevent the blank white screen if the network stalls.
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "YOUR_API_KEY_HERE",
        authDomain: "://firebaseapp.com",
        projectId: "kynetix-bio-farm",
        storageBucket: "://appspot.com",
        messagingSenderId: "YOUR_SENDER_ID",
        appId: "YOUR_APP_ID",
      ),
    ).timeout(const Duration(seconds: 2));
    
    debugPrint("Firebase initialized successfully.");
  } catch (e) {
    // If it times out or fails locally, log it and let the web app run in offline mode
    debugPrint("Firebase initialization bypassed or timed out: $e");
  }
  
  runApp(const KynetixApp());
}

class KynetixApp extends StatelessWidget {
  const KynetixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
