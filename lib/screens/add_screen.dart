
import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

// หน้าเพิ่มหนังสือ
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {

  // ใช้ตรวจสอบข้อมูลใน Form
  final _formKey = GlobalKey<FormState>();

  // Controller สำหรับชื่อหนังสือ
  final _titleController = TextEditingController();

  // Controller สำหรับจำนวนหน้า
  final _pagesController = TextEditingController();

  // บันทึกหนังสือ
  void _saveBook() {

    // ตรวจสอบข้อมูลก่อนบันทึก
    if (_formKey.currentState!.validate()) {

      // สร้างข้อมูลหนังสือ
      final book = Book(
        _titleController.text.trim(),
        int.parse(_pagesController.text.trim()),
      );

      // ส่งข้อมูลกลับไปหน้า Home
      Navigator.pop(context, book);
    }
  }

  @override
  void dispose() {
    // คืนทรัพยากร Controller
    _titleController.dispose();
    _pagesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เพิ่มหนังสือ'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              // ช่องกรอกชื่อหนังสือ
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'ชื่อหนังสือ',
                  labelStyle: TextStyle(color: Colors.redAccent),
                  border: UnderlineInputBorder(),
                ),
                validator: validateTitle,
              ),

              const SizedBox(height: 20),

              // ช่องกรอกจำนวนหน้า
              TextFormField(
                controller: _pagesController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'จำนวนหน้า',
                  labelStyle: TextStyle(color: Colors.redAccent),
                  border: UnderlineInputBorder(),
                ),
                validator: validatePages,
              ),

              const SizedBox(height: 30),

              // ปุ่มบันทึกหนังสือ
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF287568),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: _saveBook,
                  child: const Text('บันทึก'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
