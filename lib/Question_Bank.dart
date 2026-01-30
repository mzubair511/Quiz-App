import 'QuestionList.dart';

class Question_Bank {
  int counter = 0;

  List<QuestionList> quesAnswer = [
    QuestionList('1: Are you coder?', true),
    QuestionList('2: Are you student of BSCS?', false),
    QuestionList('3: Are you Webdeveloper?', true),
    QuestionList('4: Python is a type of snake and a programming language.', true),
    QuestionList('5: RAM stands for Random Access Memory.', true),
    QuestionList('6: HTML is a programming language.', false),
    QuestionList('7: A byte is made up of 8 bits.', true),
    QuestionList('8: Linux is a type of hardware.', false),
    QuestionList('9: The first computer virus was created in the 2000s.', false),
    QuestionList('10: In binary code, the only digits are 0 and 1.', true),
    QuestionList('11: SQL is used for managing databases.', true),
    QuestionList('12: An algorithm is a step-by-step procedure to solve a problem.', true),
    QuestionList('13: Java and JavaScript are the same thing.', false),
    QuestionList('14: IPv6 is the most recent version of the Internet Protocol.', true),
    QuestionList('15: The CPU is often referred to as the "brain" of the computer.', true),
    QuestionList('16: A compiler translates machine code into source code.', false),
    QuestionList('17: A firewall is a type of physical wall used to protect a server room.', false),
    QuestionList('18: Open-source software can be freely used, modified, and shared.', true),
    QuestionList('19: The first programming language ever created was Python.', false),
    QuestionList('20: ASCII stands for American Standard Code for Information Interchange.', true),
  ];


  String getQuestion() {
    return quesAnswer[counter].questionStatement;
  }

  bool getAnswer() {
    return quesAnswer[counter].answerStatement;
  }

  void nextQuestion() {
    if (counter < quesAnswer.length -1) {
      counter++;
    }
  }

  bool finishQuiz() {
    return counter >= quesAnswer.length -1;
  }

  void endQuiz() {
    counter = 0;
  }
}
