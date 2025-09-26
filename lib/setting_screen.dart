import 'package:do_list/data.dart';
import 'package:flutter/material.dart';

class SettingScreen extends StatefulWidget {
 const  SettingScreen({super.key,required this.isTheme,required this.isTask});
 final  bool isTheme;
  final bool isTask;
  @override
  State<SettingScreen> createState() {
    return _SettingScreenState();
  }
}

class _SettingScreenState extends State<SettingScreen> {
  late Map<String,dynamic> entry=
    {
      'themeMood' : widget.isTheme,
      'taskDone' : widget.isTask
    };

   
  @override
  void initState(){
    super.initState();
    entry['themeMood']=widget.isTheme;
    entry['taskDone']=widget.isTask;
    
  }
 
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: entry['themeMood'] ?ThemeData.dark():ThemeData.light(),
      child: Scaffold(
        appBar: AppBar(title: Text('Setting')),
        body:
        PopScope(
          canPop:false,
          onPopInvokedWithResult: (didPop, result) {
             if(didPop) return;
            Navigator.pop(context,PopResult(themeMode:entry['themeMood'], taskDone:entry['taskDone'],),);
          },
          child: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  SwitchListTile(
                    value: entry['themeMood'],
                    onChanged: (isChecked){
                      setState(() {
                        entry['themeMood']=isChecked;
                      });
                     
                    },
                    title: Text('Theme'),
                    subtitle: Text('Dark and light'),
                    activeColor: Theme.of(context).colorScheme.tertiary,
                  ),
                  SizedBox(height: 14,),
                   SwitchListTile(
                    value: entry['taskDone'],
                    onChanged: (isChecked){
                      setState(() {
                        entry['taskDone']=isChecked;
                      });
                      
                    },
                    title: Text('Task'),
                    subtitle: Text('Show all task is done'),
                    activeColor: Theme.of(context).colorScheme.tertiary,
                  ),
                ],
              ),
            ),
        ),
      
      ),
    );
  }
}
