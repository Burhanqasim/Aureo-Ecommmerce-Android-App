import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:aureo/app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();   // 🔹 Flutter Binding
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform).
  then((value){
    print("FireBase integrated successfully");
  });                                         // 🔹 Firebase Initialization
  runApp(MyApp());
}

