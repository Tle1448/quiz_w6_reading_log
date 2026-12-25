/// Model สำหรับเก็บข้อมูลหนังสือแต่ละเล่ม
class Book {
  Book(this.title, this.pages);

  // ชื่อหนังสือ
  final String title;

  // จำนวนหน้าหนังสือ
  final int pages;

  // สถานะการอ่านจบ
  bool finished = false;
}