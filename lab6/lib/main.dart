// lib/main.dart
import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'quiz_brain.dart';

// Khởi tạo bộ câu hỏi
QuizBrain quizBrain = QuizBrain();

void main() => runApp(const Quizzler());

class Quizzler extends StatelessWidget {
  const Quizzler({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  // Danh sách lưu trữ các Icon (dấu tick xanh hoặc dấu X đỏ)
  List<Icon> scoreKeeper = [];
  int score = 0;

  void checkAnswer(bool userPickedAnswer) {
    bool correctAnswer = quizBrain.getCorrectAnswer();

    setState(() {
      // 1. Kiểm tra xem đã hoàn thành toàn bộ câu hỏi chưa
      if (quizBrain.isFinished() == true) {
        // Hiện thông báo bằng thư viện rflutter_alert
        Alert(
          context: context,
          title: 'HOÀN THÀNH!',
          desc: 'Bạn đã đạt $score / ${scoreKeeper.length + 1} điểm.',
          buttons: [
            DialogButton(
              onPressed: () {
                // Đóng popup
                Navigator.pop(context);
                // Reset mọi thứ lại từ đầu
                setState(() {
                  quizBrain.reset();
                  scoreKeeper = [];
                  score = 0;
                });
              },
              width: 120,
              child: const Text(
                "CHƠI LẠI",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ],
        ).show();
      }
      // 2. Nếu chưa hết câu hỏi, tiến hành kiểm tra đáp án
      else {
        if (userPickedAnswer == correctAnswer) {
          score++;
          scoreKeeper.add(const Icon(Icons.check, color: Colors.green));
        } else {
          scoreKeeper.add(const Icon(Icons.close, color: Colors.red));
        }
        quizBrain.nextQuestion(); // Chuyển câu tiếp theo
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Phần hiển thị câu hỏi
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                quizBrain.getQuestionText(),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 25.0, color: Colors.white),
              ),
            ),
          ),
        ),

        // Nút TRUE
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text(
                'Đúng',
                style: TextStyle(color: Colors.white, fontSize: 20.0),
              ),
              onPressed: () {
                checkAnswer(true);
              },
            ),
          ),
        ),

        // Nút FALSE
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text(
                'Sai',
                style: TextStyle(color: Colors.white, fontSize: 20.0),
              ),
              onPressed: () {
                checkAnswer(false);
              },
            ),
          ),
        ),

        // Thanh hiển thị tiến độ (Score Keeper)
        Row(
          children: scoreKeeper, // Hiển thị danh sách các Icon
        ),
      ],
    );
  }
}
