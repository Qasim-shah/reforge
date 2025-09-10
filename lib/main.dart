import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:reforge/services/auth_service.dart';
import 'package:reforge/screens/wrapper.dart';
// TODO: Import firebase_options.dart once generated

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    // TODO: options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ReforgeApp());
}

class ReforgeApp extends StatelessWidget {
  const ReforgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamProvider<User?>.value(
      value: AuthService().user,
      initialData: null,
      child: MaterialApp(
        title: 'Reforge',
        theme: ThemeData.dark().copyWith(
          primaryColor: Colors.blue,
          scaffoldBackgroundColor: Colors.black,
          // TODO: Define a full dark theme
        ),
        home: const Wrapper(),
      ),
    );
  }
}