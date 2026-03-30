import 'package:flutter/material.dart';

class Bai2View extends StatefulWidget {
  const Bai2View({super.key});

  @override
  State<Bai2View> createState() => _Bai2ViewState();
}

class _Bai2ViewState extends State<Bai2View> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final ageController = TextEditingController();

  String gender = "Nam";
  String maritalStatus = "Kết hôn";
  double income = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FORM THÔNG TIN - 6451071039"),
        backgroundColor: Colors.teal,
      ),

      /// NÚT SAVE
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: const Icon(Icons.save),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Lưu thành công")),
            );
          }
        },
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              /// HỌ TÊN
              const Text("Họ và tên"),
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  hintText: "Nhập tên của bạn",
                ),
                validator: (value) =>
                    value!.isEmpty ? "Không được để trống" : null,
              ),

              const SizedBox(height: 12),

              /// TUỔI
              const Text("Tuổi"),
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: "Nhập tuổi của bạn",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Không được để trống";
                  }
                  final age = int.tryParse(value);
                  if (age == null || age <= 0) {
                    return "Tuổi phải > 0";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              /// GIỚI TÍNH
              const Text("Giới tính"),
              DropdownButtonFormField<String>(
                value: gender,
                items: ["Nam", "Nữ", "Khác"]
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e),
                        ))
                    .toList(),
                onChanged: (v) {
                  setState(() {
                    gender = v!;
                  });
                },
              ),

              const SizedBox(height: 12),

              /// HÔN NHÂN
              const Text("Tình trạng hôn nhân"),
              RadioListTile(
                title: const Text("Độc thân"),
                value: "Độc thân",
                groupValue: maritalStatus,
                onChanged: (v) => setState(() => maritalStatus = v!),
              ),
              RadioListTile(
                title: const Text("Kết hôn"),
                value: "Kết hôn",
                groupValue: maritalStatus,
                onChanged: (v) => setState(() => maritalStatus = v!),
              ),
              RadioListTile(
                title: const Text("Ly hôn"),
                value: "Ly hôn",
                groupValue: maritalStatus,
                onChanged: (v) => setState(() => maritalStatus = v!),
              ),

              const SizedBox(height: 12),

              /// THU NHẬP
              const Text("Mức thu nhập"),
              Text(
                "Mức: ${income.toStringAsFixed(1)} tr VND",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              Slider(
                value: income,
                min: 0,
                max: 30,
                label: income.toStringAsFixed(1),
                onChanged: (v) {
                  setState(() {
                    income = v;
                  });
                },
              ),

              /// MỐC
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("0 tr"),
                  Text("10 tr"),
                  Text("20 tr"),
                  Text("30 tr"),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}