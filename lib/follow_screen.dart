import 'package:flutter/material.dart';

class FollowScreen extends StatelessWidget {
  const FollowScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 500,
        width: 450,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            bottomRight: Radius.circular(25),
          ),
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 52, 48, 106),
              const Color.fromARGB(131, 46, 39, 103),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SelectableText(
              'Gmail : arshiazolfi70@gmail.com',
              style: TextStyle(color: Colors.white, fontSize: 25),
              enableInteractiveSelection: true,
            ),

            SizedBox(height: 20),
            SelectableText(
              'Instagram : FlutterDev',
              style: TextStyle(color: Colors.white, fontSize: 25),
              enableInteractiveSelection: true,
            ),
            SizedBox(height: 20),
            SelectableText(
              'Telegram : @devFluttter',
              style: TextStyle(color: Colors.white, fontSize: 25),
              enableInteractiveSelection: true,
            ),
          ],
        ),
      ),
    );
  }
}
