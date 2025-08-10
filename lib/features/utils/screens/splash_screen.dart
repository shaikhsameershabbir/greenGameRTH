import 'package:diamond/features/utils/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

late double width;
late double height;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
@override
void initState() {
  super.initState();
  Future.delayed(Duration(seconds: 2)).then((_) {
    if (mounted) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
    }
  });
}


  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        width: width,
        height: height,
        // decoration: BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage("assets/splash/splash.jpeg"),
        //     fit: BoxFit.cover,
        //   ),
        // ),
      child:  Center(child:Text("Green Game",style: TextStyle(fontSize: 24.sp),))
      ),
    );
  }
}
