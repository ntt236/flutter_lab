import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.red.shade700, // Đổi màu nền cho đẹp hơn
        appBar: AppBar(
          title: const Text(
            'Lắc Xúc Xắc',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.red.shade900,
          centerTitle: true,
          elevation: 5,
        ),
        body: const DicePage(),
      ),
    );
  }
}

// ---------------------------------------------------------
// STATEFUL WIDGET
// ---------------------------------------------------------

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int leftDiceNumber = 1;
  int rightDiceNumber = 1;

  // Hàm lắc xúc xắc
  void rollDice() {
    setState(() {
      leftDiceNumber = Random().nextInt(6) + 1;
      rightDiceNumber = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Khối hiển thị 2 viên xúc xắc
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildRealisticDice(leftDiceNumber),
              const SizedBox(width: 30), // Khoảng cách giữa 2 viên
              buildRealisticDice(rightDiceNumber),
            ],
          ),

          const SizedBox(height: 60), // Khoảng cách từ xúc xắc đến nút bấm
          // Nút bấm "ROLL"
          ElevatedButton(
            onPressed: () {
              rollDice(); // Gọi hàm khi bấm nút
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.red.shade900,
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30), // Bo tròn nút
              ),
              elevation: 5,
            ),
            child: const Text(
              'ROLL',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 2.0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // HÀM VẼ XÚC XẮC NHƯ THẬT BẰNG CODE
  // ---------------------------------------------------------
  Widget buildRealisticDice(int value) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      // Dùng Stack để đè các dấu chấm lên trên nền trắng
      child: Stack(children: _buildDots(value)),
    );
  }

  // Thuật toán xác định vị trí các chấm đen dựa trên số
  List<Widget> _buildDots(int value) {
    List<Widget> dots = [];
    const double dotSize = 22.0;

    // Hàm phụ trợ để vẽ 1 chấm tròn tại một vị trí cụ thể
    Widget drawDot(Alignment alignment) {
      return Align(
        alignment: alignment,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
            width: dotSize,
            height: dotSize,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
        ),
      );
    }

    // Xác định chấm nào xuất hiện tùy thuộc vào số (từ 1 đến 6)
    if (value == 1 || value == 3 || value == 5) {
      dots.add(drawDot(Alignment.center)); // Chấm ở giữa
    }
    if (value == 2 || value == 3 || value == 4 || value == 5 || value == 6) {
      dots.add(drawDot(Alignment.topLeft)); // Chấm trên-trái
      dots.add(drawDot(Alignment.bottomRight)); // Chấm dưới-phải
    }
    if (value == 4 || value == 5 || value == 6) {
      dots.add(drawDot(Alignment.topRight)); // Chấm trên-phải
      dots.add(drawDot(Alignment.bottomLeft)); // Chấm dưới-trái
    }
    if (value == 6) {
      dots.add(drawDot(Alignment.centerLeft)); // Chấm giữa-trái
      dots.add(drawDot(Alignment.centerRight)); // Chấm giữa-phải
    }

    return dots;
  }
}
