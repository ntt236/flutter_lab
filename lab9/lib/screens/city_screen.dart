// lib/screens/city_screen.dart
import 'package:flutter/material.dart';
import '../utilities/constants.dart';

class CityScreen extends StatefulWidget {
  const CityScreen({super.key});

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  late String cityName; // Biến lưu chữ người dùng gõ vào

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'images/city_background.jpg',
            ), // Hình nền tùy chọn
            fit: BoxFit.cover,
          ),
        ),
        constraints: const BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              // Nút quay lại
              Align(
                alignment: Alignment.topLeft,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Trở về màn hình trước
                  },
                  child: const Icon(
                    Icons.arrow_back_ios,
                    size: 50.0,
                    color: Colors.white,
                  ),
                ),
              ),
              // Ô gõ chữ
              Container(
                padding: const EdgeInsets.all(20.0),
                child: TextField(
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    icon: const Icon(Icons.location_city, color: Colors.white),
                    hintText: 'Nhập tên thành phố (vd: Hanoi, Da Nang)',
                    hintStyle: const TextStyle(color: Colors.grey),
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    cityName =
                        value; // Cập nhật biến cityName mỗi khi người dùng gõ
                  },
                ),
              ),
              // Nút gửi đi
              TextButton(
                onPressed: () {
                  // Đóng màn hình này và trả về tên thành phố đã gõ
                  Navigator.pop(context, cityName);
                },
                child: const Text('Lấy Thời Tiết', style: kButtonTextStyle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
