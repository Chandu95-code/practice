import 'package:flutter/material.dart';
import 'package:demo2/answer_button.dart';
import 'package:demo2/data/que.dart';

class Questions extends StatefulWidget {
  const Questions({super.key});
  @override
  State<Questions> createState() {
    return _QuestionsState();
  }
}

class _QuestionsState extends State<Questions> {
  var currentquestionindex = 0;

  void answerquestion() {
    setState(() {
      currentquestionindex++;
    });
  }

  @override
  Widget build(context) {
    final currentquestion = question[currentquestionindex];
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentquestion.text,
              style: TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            ...currentquestion.getshuffledanswers().map((item) {
              return AnswerButton(answertext: item, ontap: answerquestion);
            }),
          ],
        ),
      ),
    );
  }
}
