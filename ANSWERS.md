# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: ณภัทร ปาระมาศ  
รหัสนักศึกษา: 67103382  
ค่าของฉัน (จาก lib/config.dart): minTitle = 3 · maxPages = 300

## A1 · validation (Q1)

- วางโค้ด validateTitle ของฉัน (lib/validators.dart):

```dart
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
```

- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"ab"` ข้อความ error ที่ขึ้น: `ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร` → screenshots/s2_error.png

- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `" abc "`

- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด:

เพราะใช้ `.trim()` เพื่อตัดช่องว่างด้านหน้าและด้านหลังออกก่อนตรวจสอบความยาว ทำให้เหลือข้อความ `abc` ซึ่งมี 3 ตัวอักษรพอดี

## A2 · setState (Q1)

- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (lib/screens/home_screen.dart):

```dart
if (result == true) {
  setState(() {});
}
```

- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม:

เมื่อกลับมาหน้า Home สถานะหนังสืออาจยังไม่อัปเดตทันที เช่น ชื่อยังไม่ขีดฆ่า ไอคอนยังไม่เปลี่ยน และตัวนับยังไม่เพิ่ม เพราะไม่มีการเรียก setState เพื่อแจ้ง Flutter ให้สร้างหน้าจอใหม่ เมื่อมีการเปลี่ยนข้อมูล

- (ใส่ setState กลับคืนก่อนส่ง)

## A3 · รับผลลัพธ์จาก Add (Q2)

- วางโค้ดใน Home ที่รอผลจาก AddScreen (lib/screens/home_screen.dart):

```dart
final result = await Navigator.push<Book>(
  context,
  MaterialPageRoute(
    builder: (context) => const AddScreen(),
  ),
);

if (!mounted) return;

if (result != null) {
  setState(() {
    books.add(result);
  });
}
```

- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คือ `null` เพราะไม่ได้ส่งข้อมูลกลับมาด้วย Navigator.pop และบรรทัด `if (result != null)` เป็นตัวตรวจสอบก่อนเพิ่มหนังสือ

- ทำไมต้องตรวจ mounted หลัง await:

เพราะระหว่างรอผลจาก Navigator หน้า Home อาจถูกปิดไปแล้ว การตรวจ mounted ช่วยป้องกันการเรียกใช้งาน State ที่ถูกทำลายไปแล้ว

## A4 · ข้อมูลระหว่างหน้า (Q2)

- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (lib/screens/home_screen.dart):

Home ส่งข้อมูลหนังสือชนิด Book ผ่าน Constructor โดยใช้ Navigator.push

```dart
Navigator.push<bool>(
  context,
  MaterialPageRoute(
    builder: (context) => DetailScreen(book: book),
  ),
);
```

- DetailScreen ส่งอะไรกลับ (lib/screens/detail_screen.dart):

ส่งค่า `true` กลับไปยัง Home ผ่าน `Navigator.pop(context, true)` เมื่อกดปุ่มอ่านจบแล้ว เพื่อแจ้งว่าหนังสืออ่านจบแล้ว

- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen:

เก็บไว้ที่ HomeScreen ในตัวแปร `final List<Book> books = [];` เพราะ Home เป็นเจ้าของข้อมูลรายการหนังสือ ส่วน AddScreen มีหน้าที่รับข้อมูลและส่งหนังสือกลับไปให้ Home เท่านั้น

- controller ถูก dispose ที่ไหน (lib/screens/add_screen.dart):

อยู่ในเมธอด `dispose()` ของ `_AddScreenState` โดยเรียก `_titleController.dispose()` และ `_pagesController.dispose()` เพื่อคืนทรัพยากรเมื่อออกจากหน้า AddScreen

## การใช้ AI และแหล่งข้อมูล

- ใช้อะไรและใช้ทำส่วนไหน:

ใช้ ChatGPT ช่วยศึกษาและเขียนโค้ด Flutter ในส่วน Home, Add, Detail, Form, Validation, setState และ Navigation รวมถึงช่วยตรวจสอบ Error ระหว่างรันโปรแกรม

- ตรวจหรือแก้อะไรเองหลังได้คำตอบ:

ตรวจสอบการแสดงผลบน Chrome ทดลองเพิ่มหนังสือ ทดสอบ Validation ของชื่อหนังสือและจำนวนหน้า ทดลองกด Back และกดอ่านจบแล้ว รวมถึงแก้ไขรหัสนักศึกษาและเกณฑ์ Validation ให้ตรงกับโจทย์
