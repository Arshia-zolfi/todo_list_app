import 'dart:async';
import 'dart:convert';
import 'package:do_list/bottom_sheet_screen.dart';
import 'package:do_list/data.dart';
import 'package:do_list/follow_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_json/flutter_json.dart';

enum Item { follow, setting }

class ToDoScreen extends StatefulWidget {
  const ToDoScreen({
    super.key,
    required this.openSetting,
    required this.showTaskDone,
  });
  final Future<void> Function(BuildContext) openSetting;
  final bool showTaskDone;
  @override
  State<ToDoScreen> createState() {
    return _ToDoScreenState();
  }
}

class _ToDoScreenState extends State<ToDoScreen> {
  var theme = false;
  List<Topic> item = [];
  List<Topic> saveDoneItem = [];
  Future<void> saveTopics() async {
    final prefs = await SharedPreferences.getInstance();
    // تبدیل کل لیست به یک لیست Map و سپس به String
    final String data = jsonEncode(item.map((t) => t.toJson()).toList());
    await prefs.setString('topics', data);
  }

  Future<void> loadTopics() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('topics');
    if (data != null) {
      final List<dynamic> decoded = jsonDecode(data);
      setState(() {
        item = decoded.map((e) => Topic.fromJson(e)).toList();
      });
    }
  }
Future<void> saveDoneTopics()async{
  final prefs= await SharedPreferences.getInstance();
  final doneData=jsonEncode(saveDoneItem.map((d)=>d.toJson()).toList());
  prefs.setString('doneTopics', doneData);
}

Future<void> loadDoneTopics()async{
  final prefs=await SharedPreferences.getInstance();
  final doneData=prefs.getString('doneTopics');
  if(doneData!=null){
    final List<dynamic> decoded=jsonDecode(doneData);
    setState(() {
      saveDoneItem=decoded.map((e)=>Topic.fromJson(e)).toList();
    });
  }
}
  var ischeckBox = false;
  void doneItem(int index) {
    setState(() {
      final t = item[index];
      saveDoneItem.add(t);
      item.removeAt(index);
    });
    saveTopics();
    saveDoneTopics();
  }

  void _selectedMenuItem(Item result) {
    if (result == Item.follow) {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (ctx) => FollowScreen()));
    } else {
      widget.openSetting(context);
    }
  }

  void setItem() async {
    final resultBottom = await showModalBottomSheet<Topic>(
      context: context,
      builder: (ctx) {
        return BottomSheetScreen();
      },
    );
    setState(() {
      if (item.contains(resultBottom)) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('it exists')));
      } else {
        item.add(resultBottom!);
        
      }
      saveTopics();
    });
  }
@override
void initState() {
    super.initState();
    loadTopics();
    loadDoneTopics();
  }
  @override
  Widget build(BuildContext context) {
    Widget allDoneTask = Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: saveDoneItem.length,
            itemBuilder: (ctx, index) {
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 4,
                margin: EdgeInsets.all(8),
                child: CheckboxListTile(
                  secondary: IconButton(
                    onPressed: () {
                      setState(() {
                        saveDoneItem.removeAt(index);
                      });
                      saveDoneTopics();
                    },
                    icon: Icon(Icons.remove_circle_outline_outlined),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: const Color.fromARGB(255, 6, 129, 178),
                  title: Text(
                    saveDoneItem[index].subject,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    saveDoneItem[index].date,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  value: saveDoneItem[index].checkBox = true,
                  onChanged: (value) {
                    setState(() {
                      saveDoneItem[index].checkBox = value!;
                    });
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
    Widget active = Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: item.length,
            itemBuilder: (ctx, index) {
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 4,
                margin: EdgeInsets.all(8),
                child: CheckboxListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: const Color.fromARGB(255, 6, 129, 178),
                  title: Text(
                    item[index].subject,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    item[index].date,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  value: item[index].checkBox,
                  onChanged: (value) {
                    setState(() {
                      item[index].checkBox = value!;
                    });
                    Timer(Duration(seconds: 2), () {
                      doneItem(index);
                    });
                  },
                ),
              );
            },
          ),
        ),

        Container(
          alignment: Alignment.bottomRight,
          padding: EdgeInsets.symmetric(horizontal: 28, vertical: 25),
          child: FloatingActionButton(
            onPressed: setItem,
            elevation: 2,
            splashColor: const Color.fromARGB(255, 160, 175, 201),
            child: Icon(Icons.add),
          ),
        ),
      ],
    );
    if (item.isEmpty) {
      active = Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'oh ... nothing is here!',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 10),
            Text(
              'add your task!',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontSize: 17),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 28, vertical: 25),
              child: FloatingActionButton(
                onPressed: setItem,
                elevation: 2,
                splashColor: const Color.fromARGB(255, 160, 175, 201),
                child: Icon(Icons.add),
              ),
            ),
          ],
        ),
      );
    }
    if (saveDoneItem.isEmpty) {
      allDoneTask = Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'oh ... nothing is here!',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 10),
            Text(
              'Complete Your Task!',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontSize: 17),
            ),
          ],
        ),
      );
    }
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.startDocked,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.onPrimary,
        title: widget.showTaskDone ? Text('Done Task') : Text('Todo List'),
        actions: [
          PopupMenuButton(
            onSelected: _selectedMenuItem,
            itemBuilder: (ctx) {
              return [
                PopupMenuItem(value: Item.follow, child: Text('Follow us')),
                PopupMenuItem(value: Item.setting, child: Text('Setting')),
              ];
            },
          ),
        ],
      ),
      body: widget.showTaskDone ? allDoneTask : active,
    );
  }
}
