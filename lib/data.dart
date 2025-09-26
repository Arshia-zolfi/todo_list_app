

class Topic{
Topic({required this.subject,required this.date,required this.checkBox});
String subject;
String date;
bool checkBox;
Map<String, dynamic> toJson() => {
        'subject': subject,
        'date': date,
        'checkBox': checkBox,
      };

  factory Topic.fromJson(Map<String, dynamic> json) => Topic(
        subject: json['subject'],
        date: json['date'],
        checkBox: json['checkBox'],
      );
}

class PopResult{
PopResult({required this.themeMode,required this.taskDone,});
 final  bool themeMode;
 final  bool taskDone;

}

