import 'package:flutter/material.dart';

class Bai3View extends StatefulWidget {
  const Bai3View({super.key});

  @override
  State<Bai3View> createState() => _Bai3ViewState();
}

class _Bai3ViewState extends State<Bai3View> {
  final noteController = TextEditingController();

  /// CHECKBOX
  Map<String, bool> interests = {
    "Phim ảnh": false,
    "Thể thao": false,
    "Âm nhạc": false,
    "Du lịch": false,
  };

  /// RADIO
  String satisfaction = "Hài lòng";

  String? errorText;

  void submit() {
    final selected = interests.values.where((e) => e).length;

    if (selected == 0) {
      setState(() {
        errorText = "Bạn phải chọn ít nhất 1 sở thích";
      });
      return;
    }

    setState(() {
      errorText = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Gửi khảo sát thành công")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Survey - 6451071039"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [

            /// SỞ THÍCH
            const Text(
              "SỞ THÍCH (INTERESTS)",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            ...interests.keys.map((key) {
              return CheckboxListTile(
                title: Text(key),
                value: interests[key],
                onChanged: (value) {
                  setState(() {
                    interests[key] = value!;
                  });
                },
              );
            }),

            /// ERROR
            if (errorText != null)
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Text(
                  errorText!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),

            const SizedBox(height: 10),

            /// MỨC ĐỘ HÀI LÒNG
            const Text(
              "MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            RadioListTile(
              title: const Text("Hài lòng"),
              value: "Hài lòng",
              groupValue: satisfaction,
              onChanged: (v) => setState(() => satisfaction = v!),
            ),
            RadioListTile(
              title: const Text("Bình thường"),
              value: "Bình thường",
              groupValue: satisfaction,
              onChanged: (v) => setState(() => satisfaction = v!),
            ),
            RadioListTile(
              title: const Text("Chưa hài lòng"),
              value: "Chưa hài lòng",
              groupValue: satisfaction,
              onChanged: (v) => setState(() => satisfaction = v!),
            ),

            const SizedBox(height: 10),

            /// GHI CHÚ
            const Text(
              "GHI CHÚ THÊM (ADDITIONAL NOTES)",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            TextField(
              controller: noteController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "Ghi chú thêm...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            /// BUTTON
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: submit,
              child: const Text("Gửi khảo sát"),
            )
          ],
        ),
      ),
    );
  }
}