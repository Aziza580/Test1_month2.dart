import 'package:flutter/material.dart';

void main() => runApp(Feedback());

class Feedback extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 213, 207, 250),
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 38, 87, 235),
          title: Text('Обратная связь'),
        ),
        body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
            'Напишите нам', 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Введите ваше имя и нажмите кнопку отправки.',
              style: TextStyle(fontSize: 15),
            ),
            SizedBox(height: 20),
            FeedbackForm(),
          ],
        ),
        ),
      ),
    );
  }
}

class FeedbackForm extends StatefulWidget {
  
  @override
  FeedbackFormState createState() => FeedbackFormState();

}
class FeedbackFormState extends State<FeedbackForm> {
  String name = "";
  bool isSent = false;

  final TextEditingController firstController = TextEditingController(); 

  void resetFeedback() {
    setState(() { //Обновляет и перерисовывает виджет
      firstController.clear();
    });
  }


  @override
  Widget build(BuildContext context) {
   return Column(
    children: [
      TextField(
        onChanged: (value) {
        name = value;
        },
        keyboardType: TextInputType.text,
        decoration: InputDecoration(
          labelText: 'Ваше имя',
          border: OutlineInputBorder(),
        ),
      ),
      SizedBox(height: 12),
      ElevatedButton(onPressed: () {
        setState(() {
          isSent = true;
        });
      }, 
      child: Text('Отправить'),
      ),
      SizedBox(height: 8),
      if (isSent)
      Text(
        'Отправлено! Спасибо $name',
        style: TextStyle(color: const Color.fromARGB(255, 108, 156, 53)),
      ),
    ],
   );
  }

}