class Note {
  final int? id;
  final String title;
  final String description;
  final DateTime createdAt;

  Note({
    this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  // ฟังก์ชันสำหรับแปลง Object ของ Note เป็น Map เพื่อบันทึกลงฐานข้อมูล
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(), // แปลง DateTime เป็น String
    };
  }
}