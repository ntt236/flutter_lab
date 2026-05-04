// lib/screens/loading_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart'; // Import hiệu ứng Loading
import '../services/weather.dart';
import 'location_screen.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    getLocationData(); // Gọi hàm lấy dữ liệu ngay khi màn hình vừa mở lên
  }

  void getLocationData() async {
    WeatherModel weatherModel = WeatherModel();
    // Đợi quá trình lấy GPS và gọi API hoàn tất
    var weatherData = await weatherModel.getLocationWeather();

    // Kiểm tra context có còn mounted không trước khi chuyển trang (Best practice)
    if (!mounted) return;

    // Chuyển sang màn hình LocationScreen và "gửi" cục data json đi theo
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) {
          return LocationScreen(locationWeather: weatherData);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SpinKitDoubleBounce(color: Colors.white, size: 100.0),
      ),
    );
  }
}
