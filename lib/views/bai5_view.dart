import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class Bai5View extends StatefulWidget {
  const Bai5View({super.key});

  @override
  State<Bai5View> createState() => _Bai5ViewState();
}

class _Bai5ViewState extends State<Bai5View> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  String? fileName;
  bool isChecked = false;

  String? fileError;

  /// PICK FILE
  Future pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
    );

    if (result != null) {
      setState(() {
        fileName = result.files.single.name;
        fileError = null;
      });
    }
  }

  /// SUBMIT
  void submit() {
    setState(() {
      if (fileName == null) {
        fileError = "Vui lòng upload CV của bạn!";
      } else {
        fileError = null;
      }
    });

    if (_formKey.currentState!.validate() &&
        fileName != null &&
        isChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Nộp hồ sơ thành công")),
      );
    }
  }

  /// EMAIL VALIDATE
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Vui lòng nhập email";
    }
    if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
      return "Email không hợp lệ";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Upload hồ sơ - 6451071039"),
        backgroundColor: Colors.teal,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              /// HỌ TÊN
              const Text("Họ và tên"),
              const SizedBox(height: 5),

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  hintText: "Full Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Vui lòng nhập tên";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              /// EMAIL
              const Text("Email"),
              const SizedBox(height: 5),

              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  hintText: "Hint Email",
                  border: OutlineInputBorder(),
                ),
                validator: validateEmail,
              ),

              const SizedBox(height: 15),

              /// FILE PICKER
              const Text("File Picker"),
              const SizedBox(height: 5),

              GestureDetector(
                onTap: pickFile,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: fileError != null ? Colors.red : Colors.grey,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: pickFile,
                        icon: const Icon(Icons.upload_file),
                        label: const Text("Chọn Tệp CV"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[200],
                          foregroundColor: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          fileName ?? "Chưa chọn file",
                          overflow: TextOverflow.ellipsis,
                        ),
                      )
                    ],
                  ),
                ),
              ),

              if (fileError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(
                    fileError!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 15),

              /// CHECKBOX
              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (v) {
                      setState(() {
                        isChecked = v!;
                      });
                    },
                  ),
                  const Expanded(
                    child: Text("Tôi xác nhận thông tin là chính xác."),
                  )
                ],
              ),

              if (!isChecked)
                const Padding(
                  padding: EdgeInsets.only(left: 5),
                  child: Text(
                    "Bạn phải xác nhận thông tin",
                    style: TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 20),

              /// BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: submit,
                child: const Text("Nộp Hồ Sơ"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}