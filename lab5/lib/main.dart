import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Xylophone',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
        useMaterial3: true,
      ),
      // Mẹo: Đưa SafeArea vào bên TRONG Scaffold (ở phần body) sẽ chuẩn hơn
      // để AppBar có thể tràn lên khu vực status bar của điện thoại.
      home: Scaffold(
        appBar: AppBar(
          title: const Center(child: Text("Colorful Musical Notes")),
          backgroundColor: Colors.black87,
          foregroundColor: Colors.white,
        ),
        backgroundColor:
            Colors.black, // Đổi nền đen để tôn lên màu của phím đàn
        body: const SafeArea(child: Xylophone()),
      ),
    );
  }
}

class Xylophone extends StatelessWidget {
  const Xylophone({super.key});

  // Hàm phát nhạc
  void playSound(int soundNumber) {
    final player = AudioPlayer();
    player.play(
      AssetSource('note$soundNumber.wav'),
      // Giữ nguyên setting lowLatency của bạn để bấm phím phát nhạc nhanh hơn
      mode: PlayerMode.lowLatency,
    );
  }

  // Hàm tạo phím đàn (Tái sử dụng code)
  Widget buildKey({required Color color, required int soundNumber}) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: color,
          // Bỏ hiệu ứng bo tròn mặc định của TextButton để phím vuông vức giống đàn thật
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
        onPressed: () {
          playSound(soundNumber);
        },
        child:
            const SizedBox.shrink(), // Dùng SizedBox.shrink() tối ưu hơn Container rỗng
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      // CHI TIẾT QUAN TRỌNG NHẤT: Ép các phím đàn giãn ngang toàn bộ màn hình
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        buildKey(color: Colors.red, soundNumber: 1),
        buildKey(color: Colors.orange, soundNumber: 2),
        buildKey(color: Colors.yellow, soundNumber: 3),
        buildKey(color: Colors.green, soundNumber: 4),
        buildKey(color: Colors.teal, soundNumber: 5),
        buildKey(color: Colors.blue, soundNumber: 6),
        buildKey(color: Colors.purple, soundNumber: 7),
      ],
    );
  }
}
