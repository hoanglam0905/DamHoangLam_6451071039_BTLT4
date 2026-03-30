import 'package:flutter/material.dart';
import 'bai1_view.dart';
import 'bai2_view.dart';
import 'bai3_view.dart';
import 'bai4_view.dart';
import 'bai5_view.dart';

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  void goTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  Widget buildButton(BuildContext context, String title, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
        ),
        onPressed: () => goTo(context, page),
        child: Text(title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu bài tập"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildButton(context, "Bài 1 - Form đăng ký", const Bai1View()),
            buildButton(context, "Bài 2 - Form cá nhân", const Bai2View()),
            buildButton(context, "Bài 3 - Khảo sát", const Bai3View()),
            buildButton(context, "Bài 4 - Đặt lịch", const Bai4View()),
            buildButton(context, "Bài 5 - Upload hồ sơ", const Bai5View()),
          ],
        ),
      ),
    );
  }
}