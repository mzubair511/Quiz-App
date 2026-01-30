import 'package:flutter/material.dart';
import 'Question_Bank.dart';
import 'ResultPage.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Icon> iconsList = [];
  Question_Bank QA = Question_Bank();
  int Marks = 0;

  void quizControl(bool userSelectedAnswer  )async {
    if (QA.finishQuiz() ) {
      checking(userSelectedAnswer );
      print('Navigating to ResultScreen with: Marks = $Marks, Total = ${QA.quesAnswer.length}');
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(Marks: Marks,
            totalQuestions: QA.quesAnswer.length,
          ),

        ),
      );

      QA.endQuiz();
      iconsList.clear();
      Marks = 0;
    } else {
      checking(userSelectedAnswer);
      QA.nextQuestion();
    }

    setState(() {});
  }

  void checking(bool userSelectedAnswer) {
    bool correctAnswer = QA.getAnswer();
    if (correctAnswer ==  userSelectedAnswer ){


      Marks += 5;
      iconsList.add(
        const Icon(Icons.check, size: 60, color: Colors.green),

      );
    } else {
      iconsList.add(
        const Icon(Icons.close, size: 60, color: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text('Marks: $Marks',
          style: TextStyle(color: Colors.white),),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              child: Text(
                QA.getQuestion(),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 30, color: Colors.black),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding:
                const EdgeInsets.symmetric(horizontal: 35, vertical: 10),
              ),
              onPressed: () {
                quizControl(true);
              },
              child: const Text(
                'True',
                style: TextStyle(fontSize: 28, color: Colors.white),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding:
                const EdgeInsets.symmetric(horizontal: 35, vertical: 10),
              ),
              onPressed: () {
                quizControl(false);
              },
              child: const Text(
                'False',
                style: TextStyle(fontSize: 28, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: iconsList,
              ),
            ),
          ],
        ),
      ),
    );
  }
}