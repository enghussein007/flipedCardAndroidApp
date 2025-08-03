import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:page_transition/page_transition.dart';
import 'app/Home/View/home_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white
        )

      ),
      home:AnimatedSplashScreen(
          duration: 2000,
          splash: const Column(
            children: [
              Icon(Icons.home,size: 30,),
              Text('Memorise Flipped Cards App',style:  TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white))

            ],
          ),
          nextScreen: const HomeScreen(),
          splashTransition: SplashTransition.fadeTransition,
          pageTransitionType:PageTransitionType.leftToRight ,
          backgroundColor: Colors.blue)

      );

  }
}

