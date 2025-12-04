import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'model/items_model.dart';
import 'screens/splashscreen.dart';
void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ItemsModelAdapter());
  await Hive.openBox<ItemsModel>('items');
  runApp(const MyApp());
}
class MyApp extends StatelessWidget{
    const MyApp({super.key});
    @override
    Widget build(BuildContext context){
      return MaterialApp(
        title: 'GrocyList',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(appBarTheme:AppBarTheme(titleTextStyle:TextStyle(fontFamily: "Inknut Antiqua",color: const Color.fromRGBO(255, 179, 0, 1),))),
        home: SplashScreen(),
      );
    }

}