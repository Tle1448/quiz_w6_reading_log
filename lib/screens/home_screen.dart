
import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

// หน้า Home แสดงรายการหนังสือ
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // เก็บรายการหนังสือไว้ที่ Home เพียงที่เดียว
  final List<Book> books = [];

  // เปิดหน้า Add และรอรับข้อมูลหนังสือกลับมา
  Future<void> _openAdd() async {
    final result = await Navigator.push<Book>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddScreen(),
      ),
    );

    // ตรวจสอบว่า Widget ยังอยู่หรือไม่
    if (!mounted) return;

    // เพิ่มหนังสือเมื่อได้รับข้อมูลกลับมา
    if (result != null) {
      setState(() {
        books.add(result);
      });
    }
  }

  // เปิดหน้า Detail ของหนังสือที่เลือก
  Future<void> _openDetail(Book book) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(book: book),
      ),
    );

    // ตรวจสอบ mounted หลัง await
    if (!mounted) return;

    // อัปเดตหน้าจอเมื่ออ่านหนังสือจบ
    if (result == true) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {

    // นับจำนวนหนังสือที่อ่านจบแล้ว
    final int finishedCount =
        books.where((book) => book.finished).length;

    return Scaffold(
      appBar: AppBar(
        // แสดงรหัสนักศึกษาของตัวเอง
        title: const Text('บันทึกการอ่าน · 67103382'),
      ),

      body: Column(
        children: [

          // แสดงจำนวนหนังสือที่อ่านจบ
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'อ่านจบ $finishedCount/${books.length} เล่ม',
              style: const TextStyle(fontSize: 18),
            ),
          ),

          // แสดงข้อความเมื่อยังไม่มีหนังสือ
          if (books.isEmpty)
            const Expanded(
              child: Center(
                child: Text(
                  'ยังไม่มีหนังสือ กด + เพื่อเพิ่ม',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            )

          // แสดงรายการหนังสือ
          else
            Expanded(
              child: ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];

                  // ใช้ Row ตามข้อกำหนด ห้ามใช้ ListTile
                  return InkWell(
                    onTap: () => _openDetail(book),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [

                          // แสดงจำนวนหน้าด้วย CircleAvatar
                          CircleAvatar(
                            child: Text('${book.pages}'),
                          ),

                          const SizedBox(width: 16),

                          // ป้องกันชื่อหนังสือยาวล้นจอ
                          Expanded(
                            child: Text(
                              book.title,
                              style: TextStyle(
                                fontSize: 16,
                                decoration: book.finished
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                          ),

                          const SizedBox(width: 8),

                          // เปลี่ยนไอคอนตามสถานะ
                          Icon(
                            book.finished
                                ? Icons.check_circle
                                : Icons.menu_book,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),

      // ปุ่มเพิ่มหนังสือ
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
