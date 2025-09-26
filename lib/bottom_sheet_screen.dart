import 'package:do_list/data.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

var formatter = DateFormat.yMd();

class BottomSheetScreen extends StatefulWidget {
  const BottomSheetScreen({super.key});
  @override
  State<BottomSheetScreen> createState() {
    return _BottomSheetScreenState();
  }
}

class _BottomSheetScreenState extends State<BottomSheetScreen> {
  TextEditingController textSubject = TextEditingController();
  @override
  void dispose() {
    textSubject.dispose();
    super.dispose();
  }

  DateTime? _selectedDate;
  void _calculate() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final datePikcked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: DateTime(2080),
    );
    setState(() {
      _selectedDate = datePikcked;
    });
  }
final _formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15),

      child: Form(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              validator: (value) {
                if(value!.isEmpty){
                  return 'Please add one item';
                }
                return null;
              },
              controller: textSubject,
              decoration: InputDecoration(hintText: 'Subject'),
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  _selectedDate == null
                      ? 'Select time'
                      : " Selected time :${formatter.format(_selectedDate!)}",
                  style: TextStyle(fontSize: 16),
                ),
                Spacer(),
                IconButton(
                  onPressed: _calculate,
                  icon: Icon(Icons.calendar_month_outlined),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: () {
                    if(_formKey.currentState!.validate()){
                      Navigator.of(context).pop(
                      Topic(
                        subject: textSubject.text,
                        date: formatter.format(_selectedDate!),
                        checkBox: false,
                      ),
                    );
                    }
                    
                  },
                  child: Text('Add'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
