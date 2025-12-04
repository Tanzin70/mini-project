import 'package:flutter/material.dart';
import 'package:grocylist/screens/main_page.dart';
import 'package:grocylist/screens/startscreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState()=> _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen>{
  @override
  void initState(){
    super.initState();
    checkLogin();
  }
  void checkLogin()async{
    final prefs= await SharedPreferences.getInstance();
    String? name= prefs.getString('username');
    await Future.delayed(Duration(seconds:3));
    if(name!=null && name.isNotEmpty){
      Navigator.pushReplacement(context,MaterialPageRoute(builder:(context)=>MainPage()),
      );
    }else{
      Navigator.pushReplacement(context,MaterialPageRoute(builder:(context)=>StartScreen()));
    }
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child:Image.asset('assets/images/Simple Supermarket Logo.jpg',fit:BoxFit.cover) ,)

    );

  }
}