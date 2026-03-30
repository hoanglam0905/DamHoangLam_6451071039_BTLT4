import 'package:flutter/material.dart';
import '../utils/validator.dart';
import '../widgets/custom_textfield.dart';

class Bai1View extends StatefulWidget {
  const Bai1View({super.key});

  @override
  State<Bai1View> createState() => _Bai1ViewState();
}

class _Bai1ViewState extends State<Bai1View> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isChecked = false;
  bool isValid = false;

  void checkValid() {
    final valid = _formKey.currentState?.validate() ?? false;
    setState(() {
      isValid = valid && isChecked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Bài 1 - Đăng ký - 6451071039"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),

            child: Form(
              key: _formKey,
              onChanged: checkValid,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// TITLE
                  const Center(
                    child: Text(
                      "Tạo tài khoản",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// HỌ TÊN
                  const Text("Họ tên"),
                  const SizedBox(height: 5),
                  CustomTextField(
                    label: "Nhập họ tên",
                    controller: nameController,
                    validator: Validator.validateNotEmpty,
                  ),

                  const SizedBox(height: 15),

                  /// EMAIL
                  const Text("Email"),
                  const SizedBox(height: 5),
                  CustomTextField(
                    label: "Nhập email",
                    controller: emailController,
                    validator: Validator.validateEmail,
                  ),

                  const SizedBox(height: 15),

                  /// PASSWORD
                  const Text("Mật khẩu"),
                  const SizedBox(height: 5),
                  CustomTextField(
                    label: "Nhập mật khẩu",
                    controller: passwordController,
                    validator: Validator.validateNotEmpty,
                    isPassword: true,
                  ),

                  const SizedBox(height: 15),

                  /// CHECKBOX
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: isChecked,
                        onChanged: (value) {
                          setState(() {
                            isChecked = value!;
                          });
                          checkValid();
                        },
                        activeColor: Colors.blue,
                      ),
                      const Expanded(
                        child: Text(
                          "Tôi đồng ý với điều khoản và chính sách",
                          style: TextStyle(fontSize: 14),
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isValid
                          ? () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Đăng ký thành công"),
                                ),
                              );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Đăng ký",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}