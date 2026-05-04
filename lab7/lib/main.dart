// lib/main.dart
import 'package:flutter/material.dart';
import 'story_brain.dart';

void main() => runApp(const Destini());

class Destini extends StatelessWidget {
  const Destini({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const StoryPage(),
    );
  }
}

// Khởi tạo đối tượng StoryBrain để gọi data
StoryBrain storyBrain = StoryBrain();

class StoryPage extends StatefulWidget {
  const StoryPage({super.key});

  @override
  State<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Thêm hình nền (Nếu bạn có ảnh thì thay Colors.black87 bằng đoạn code comment bên dưới)
        color: Colors.black87,
        /* decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/background.png'), // Nhớ cấu hình file ảnh
            fit: BoxFit.cover,
          ),
        ), 
        */
        padding: const EdgeInsets.symmetric(vertical: 50.0, horizontal: 15.0),
        constraints: const BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // KHU VỰC HIỂN THỊ TEXT TRUYỆN
              Expanded(
                flex: 12,
                child: Center(
                  child: Text(
                    storyBrain.getStory(), // Gọi hàm lấy chữ
                    style: const TextStyle(
                      fontSize: 25.0,
                      height: 1.5, // Giãn dòng cho dễ đọc
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              // NÚT LỰA CHỌN 1
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () {
                    // Cập nhật state và tiến sang node truyện số 1
                    setState(() {
                      storyBrain.nextStory(1);
                    });
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: Text(
                    storyBrain.getChoice1(), // Lấy chữ cho nút 1
                    style: const TextStyle(fontSize: 20.0, color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              const SizedBox(height: 20.0),

              // NÚT LỰA CHỌN 2
              Expanded(
                flex: 2,
                // Visibility dùng để ẩn/hiện Widget tùy điều kiện
                child: Visibility(
                  visible: storyBrain
                      .buttonShouldBeVisible(), // Ẩn nút 2 ở màn hình End
                  child: ElevatedButton(
                    onPressed: () {
                      // Cập nhật state và tiến sang node truyện số 2
                      setState(() {
                        storyBrain.nextStory(2);
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: Text(
                      storyBrain.getChoice2(), // Lấy chữ cho nút 2
                      style: const TextStyle(
                        fontSize: 20.0,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
