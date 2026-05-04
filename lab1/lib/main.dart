import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blueGrey, // Màu nền của ứng dụng
        appBar: AppBar(
          title: const Text('I Am Rich'), // Tiêu đề
          backgroundColor: Colors.blueGrey[900], // Màu nền của thanh tiêu đề
          foregroundColor: Colors.white, // Màu chữ của thanh tiêu đề
          centerTitle: true, // Căn giữa tiêu đề
        ),
        body: const Center(
          child: Image(
            image: AssetImage(
              'images/diamond.jpg',
            ), // Tải ảnh từ thư mục images
          ),
        ),
      ),
    ),
  );
}
