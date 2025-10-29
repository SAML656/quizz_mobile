import 'package:flutter/material.dart';
import 'package:my_app/constants.dart';
import 'package:my_app/widgets/result_box.dart';
import '../models/question_model.dart';
import '../widgets/question_widget.dart';
import '../widgets/next_button.dart';
import '../widgets/option_card.dart';

class QuizSoalScreen extends StatefulWidget {
  const QuizSoalScreen({super.key});

  @override
  _QuizSoalScreenState createState() => _QuizSoalScreenState();
}

class _QuizSoalScreenState extends State<QuizSoalScreen> {
  final List<Question> _questions = [
    Question(
      id: '1',
      title: 'What is the capital of France?',
      options: {'Berlin': false, 'Madrid': false, 'Paris': true, 'Rome': false},
    ),
    Question(
      id: '2',
      title: 'Which planet is known as the Red Planet?',
      options: {
        'Earth': false,
        'Mars': true,
        'Jupiter': false,
        'Saturn': false,
      },
    ),
    Question(
      id: '3',
      title: 'Who wrote "Hamlet"?',
      options: {
        'Charles Dickens': false,
        'Leo Tolstoy': false,
        'William Shakespeare': true,
        'Mark Twain': false,
      },
    ),
  ];

  int index = 0;

  int score = 0;

  bool isPressed = false;

  bool isAlreadySelected = false;

  void nextQuestion() {
    if (index == _questions.length - 1) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => ResultBox(
              result: score,
              questionLength: _questions.length,
              onPressed: startOver,
            ));
    } else {
      if (isPressed){
        setState(() {
          index++;
          isPressed = false;
          isAlreadySelected = false;
        });
      }else{
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Please answer the question first!'),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.symmetric(vertical: 20.0),
        ));
      }
    }
  }

  void checkAnswerAndUpdate(bool value) {
    if (isAlreadySelected) {
      return;
    } else {
      if(value == true){
        score++;
      }
      setState(() {
          isPressed = true;
          isAlreadySelected = true;
      });
    }
  }

  void startOver() {
    setState(() {
      index = 0;
      score = 0;
      isPressed = false;
      isAlreadySelected = false;
    });
    Navigator.pop(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: background, // <-- 1. Dihapus
      extendBodyBehindAppBar: true, // <-- 2. Tambahkan ini agar gradasi sampai ke atas
      appBar: AppBar(
        title: const Text('QuizMate'),
        backgroundColor: Colors.transparent, // <-- 3. Diubah jadi transparan
        elevation: 0, // <-- 4. Ganti shadowColor dengan elevation 0
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Text(
              'Score: $score',
              style: const TextStyle(fontSize: 18.0),
            ),
          )
        ]
      ),
      body: Container(
        decoration: backgroundGradient, // <-- 5. Tambahkan dekorasi gradasi di sini
        width: double.infinity,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
            QuestionWidget(
              question: _questions[index].title,
              indexAction: index,
              totalQuestions: _questions.length,
            ),
            const Divider(color: Colors.white),
            //add some space
            const SizedBox(height: 25.0),
            for (int i = 0; i < _questions[index].options.length; i++)
              GestureDetector(
                onTap: () => checkAnswerAndUpdate(
                  _questions[index].options.values.toList()[i]),
                child: OptionCard(
                  option: _questions[index].options.keys.toList()[i],
                  color: isPressed
                      ? _questions[index].options.values.toList()[i] == true
                          ? correct
                          : incorrect
                      : neutral,
                ),
              ),
          ],
        ),
        ))),

      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: NextButton(
          nextQuestion: nextQuestion),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
