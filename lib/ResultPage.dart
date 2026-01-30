
import 'dart:io';
import 'package:flutter/material.dart';
import 'home.dart';
import 'QuestionList.dart';


class ResultScreen extends StatelessWidget {
  final int Marks;
  final int totalQuestions;


  const ResultScreen({
    super.key,
    required this.Marks,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    double percentage = Marks/ (totalQuestions * 5) * 100;
    print('Score: $Marks');
    print('Total Questions: $totalQuestions');

    String imagePath;
    if (percentage >= 85) {
      imagePath = 'images/smile.jpeg';
    } else if (percentage >= 60) {
      imagePath = 'images/normal.jpeg';
    } else {
      imagePath = 'images/bad.jpeg'; // Low score
    }




    return Scaffold(
      backgroundColor: Colors.blueAccent,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text('Quiz Result',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: 150,
              height: 150,
            ),
            SizedBox(height: 20),
            Text(
              'Your Marks:  $Marks / ${totalQuestions * 5}',

              style: const TextStyle(fontSize: 24, color: Colors.white),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding:
                const EdgeInsets.symmetric(horizontal: 35, vertical: 10),),
              onPressed: ()
              {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Home()),
                );
              },

              child: Text(
                'Retry',
                style: TextStyle(fontSize: 24,  color: Colors.white, ),

              ),
            ),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed: () {
                exit(0);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              child: const Text(
                'Exit App',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            )
          ],

        ),
      ),
    );
  }
}

