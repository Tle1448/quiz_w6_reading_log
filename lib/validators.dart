
import 'config.dart';

// ตรวจสอบชื่อหนังสือ
String? validateTitle(String? v) {
  final title = v?.trim() ?? '';

  if (title.isEmpty) {
    return 'กรุณากรอกชื่อหนังสือ';
  }

  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }

  return null;
}

// ตรวจสอบจำนวนหน้า
String? validatePages(String? v) {
  final pages = int.tryParse(v?.trim() ?? '');

  if (pages == null) {
    return 'กรุณากรอกจำนวนหน้าเป็นตัวเลข';
  }

  if (pages < 1 || pages > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }

  return null;
}

// แสดงเกณฑ์การตรวจสอบ
String limitsText() {
  return 'ชื่ออย่างน้อย $minTitle ตัวอักษร · 1–$maxPages หน้า';
}
