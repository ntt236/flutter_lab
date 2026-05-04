import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blue.shade300,
        appBar: AppBar(
          backgroundColor: Colors.blue.shade900,
          title: const Text(
            "Magic 8 Ball",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: const MagicBallPage(),
      ),
    );
  }
}

class MagicBallPage extends StatefulWidget {
  const MagicBallPage({super.key});

  @override
  State<MagicBallPage> createState() => _MagicBallPageState();
}

class _MagicBallPageState extends State<MagicBallPage> {
  // Trạng thái ban đầu hiển thị quả bóng số 1
  int number = 1;

  // Hàm xử lý logic khi lắc/chạm vào quả bóng
  void shakeBall() {
    setState(() {
      // Random từ 0 đến 4, cộng 1 để ra dải số từ 1 đến 5
      number = Random().nextInt(5) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: TextButton(
              onPressed: shakeBall,
              // Tinh chỉnh: Bo tròn hiệu ứng khi bấm để khớp với hình quả bóng
              style: TextButton.styleFrom(
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(16.0),
              ),
              // Tinh chỉnh: Sử dụng Image.asset cho gọn gàng
              child: Image.asset("images/ball$number.png"),
            ),
          ),
        ],
      ),
    );
  }
}
