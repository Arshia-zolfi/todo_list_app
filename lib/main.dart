import 'package:do_list/data.dart';
import 'package:do_list/register.dart';
import 'package:do_list/setting_screen.dart';
import 'package:do_list/to_do_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

var theme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color.fromARGB(255, 79, 71, 197),
    brightness: Brightness.light,
  ),
  
  
);

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() {
    return _MyAppState();
  }
}

class _MyAppState extends State<MyApp> {
  bool isTheme = false;
  bool isTask = false;
 
  Future<void> openSetting( BuildContext context) async {
    final PopResult? res = await Navigator.of(context).push<PopResult>(
      MaterialPageRoute(
        builder: (ctx) {
          return SettingScreen(isTheme: isTheme,isTask:isTask);
        },
      ),
    );
    if (res != null) {
      setState(() {
        isTheme = res.themeMode;
        isTask =res.taskDone;
       saveTheme();
      });
    }
  }
  Future<void> saveTheme() async{
    final prefs=await SharedPreferences.getInstance();
    await prefs.setBool('startTheme', isTheme);
  } 
  Future<void> get() async{
    final prefs=await SharedPreferences.getInstance();
   final resultTheme=  prefs.getBool('startTheme');
     setState(() {
      isTheme=resultTheme ?? false;
     });
  } 
 
@override
void initState() {
    super.initState();
    get();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme,
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 41, 32, 158),
          brightness: Brightness.dark,
        ),
        
        
      ),
      themeMode: isTheme ? ThemeMode.dark : ThemeMode.light,
      home:Register()/*ToDoScreen(openSetting: (context)=>openSetting(context),showTaskDone: isTask,)*/
    );
  }
}

void main() {
  runApp(MyApp());
}
