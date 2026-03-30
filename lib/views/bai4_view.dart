import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Bai4View extends StatefulWidget {
  const Bai4View({super.key});

  @override
  State<Bai4View> createState() => _Bai4ViewState();
}

class _Bai4ViewState extends State<Bai4View> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String service = "Kiểm tra tổng quát";

  String? dateError;

  /// FORMAT
  String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  String formatTime(TimeOfDay time) {
    return time.format(context);
  }

  /// CHỌN NGÀY
  Future pickDate() async {
    DateTime now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;

        /// VALIDATE
        if (picked.isBefore(DateTime(now.year, now.month, now.day))) {
          dateError = "Ngày không hợp lệ (trong quá khứ)";
        } else {
          dateError = null;
        }
      });
    }
  }

  /// CHỌN GIỜ
  Future pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  /// SUBMIT
  void submit() {
    if (selectedDate == null || dateError != null) {
      setState(() {
        dateError ??= "Vui lòng chọn ngày hợp lệ";
      });
      return;
    }

    if (selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng chọn giờ")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Đặt lịch thành công")),
    );
  }

  /// UI BOX giống hình
  Widget buildBox({
    required String text,
    required VoidCallback onTap,
    required IconData icon,
    bool isError = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(
            color: isError ? Colors.red : Colors.grey,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text),
            Icon(icon, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ĐẶT LỊCH HẸN - 6451071039"),
        backgroundColor: Colors.teal,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [

            /// CHỌN NGÀY
            const Text("Chọn ngày"),
            const SizedBox(height: 5),

            buildBox(
              text: selectedDate == null
                  ? "Select Date"
                  : formatDate(selectedDate!),
              onTap: pickDate,
              icon: Icons.calendar_today,
              isError: dateError != null,
            ),

            if (dateError != null)
              Padding(
                padding: const EdgeInsets.only(top: 5, left: 5),
                child: Text(
                  dateError!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),

            const SizedBox(height: 15),

            /// CHỌN GIỜ
            const Text("Chọn giờ"),
            const SizedBox(height: 5),

            buildBox(
              text: selectedTime == null
                  ? "Chọn giờ"
                  : formatTime(selectedTime!),
              onTap: pickTime,
              icon: Icons.access_time,
            ),

            const SizedBox(height: 15),

            /// DỊCH VỤ
            const Text("Chọn dịch vụ"),
            const SizedBox(height: 5),

            DropdownButtonFormField<String>(
              value: service,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items: [
                "Kiểm tra tổng quát",
                "Dịch vụ 2",
                "Dịch vụ 3"
              ]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ))
                  .toList(),
              onChanged: (v) {
                setState(() {
                  service = v!;
                });
              },
            ),

            const SizedBox(height: 30),

            /// BUTTON CAM
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: submit,
              child: const Text("Xác nhận đặt lịch"),
            ),
          ],
        ),
      ),
    );
  }
}