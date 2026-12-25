
import 'package:flutter/material.dart';
import '../models/book.dart';

// หน้าแสดงรายละเอียดหนังสือ
class DetailScreen extends StatelessWidget {
  // รับข้อมูลหนังสือจากหน้า Home
  final Book book;

  const DetailScreen({
    super.key,
    required this.book,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายละเอียดหนังสือ'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // แสดงชื่อหนังสือ
            Text(
              book.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            // แสดงจำนวนหน้า
            Text(
              'จำนวนหน้า: ${book.pages}',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 16),

            // แสดงสถานะการอ่าน
            Text(
              book.finished ? 'อ่านจบแล้ว' : 'ยังอ่านไม่จบ',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            // ปุ่มอ่านจบแล้ว
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // เปลี่ยนสถานะหนังสือเป็นอ่านจบ
                  book.finished = true;

                  // ส่งค่า true กลับไปหน้า Home
                  Navigator.pop(context, true);
                },
                child: const Text('อ่านจบแล้ว'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
