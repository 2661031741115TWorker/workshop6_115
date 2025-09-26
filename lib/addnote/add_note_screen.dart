import 'package:flutter/material.dart';
import '../models/note.dart';
import '../repository/note_repository.dart';

class AddNoteScreen extends StatefulWidget {
  // รับค่า note เข้ามา (ถ้าเป็น null คือโหมดเพิ่มใหม่, ถ้ามีค่า คือโหมดแก้ไข)
  final Note? note;
  const AddNoteScreen({super.key, this.note});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // ถ้าเป็นโหมดแก้ไข, ให้ใส่ข้อมูลเดิมลงในช่องกรอก
    if (widget.note != null) {
      _titleController.text = widget.note!.title;
      _descriptionController.text = widget.note!.description;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? "Add Note" : "Edit Note"),
        actions: [
          // แสดงปุ่มลบ เฉพาะโหมดแก้ไขเท่านั้น
          if (widget.note != null)
            IconButton(
              onPressed: _deleteNote,
              icon: const Icon(Icons.delete_outline),
            ),
          // ปุ่มบันทึก (Done)
          IconButton(
            onPressed: widget.note == null ? _insertNote : _updateNote,
            icon: const Icon(Icons.done_outline_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: "Title",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: TextField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  hintText: "Start typing here...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                maxLines: null, // ทำให้พิมพ์ได้ไม่จำกัดและขยายตามเนื้อหา
                expands: true,
                textAlignVertical: TextAlignVertical.top,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ฟังก์ชันสำหรับเพิ่มข้อมูลใหม่
  void _insertNote() async {
    final note = Note(
      title: _titleController.text,
      description: _descriptionController.text,
      createdAt: DateTime.now(),
    );
    await NoteRepository.insert(note: note);
    if (mounted) Navigator.pop(context);
  }

  // ฟังก์ชันสำหรับแก้ไขข้อมูลเดิม
  void _updateNote() async {
    final note = Note(
      id: widget.note!.id,
      title: _titleController.text,
      description: _descriptionController.text,
      createdAt: widget.note!.createdAt, // ใช้วันที่สร้างเดิม
    );
    await NoteRepository.update(note: note);
    if (mounted) Navigator.pop(context);
  }

  // ฟังก์ชันสำหรับลบข้อมูล
  void _deleteNote() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Note?"),
        content: const Text("Are you sure you want to delete this note?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () async {
              if (widget.note != null) {
                await NoteRepository.delete(note: widget.note!);
                if (mounted) {
                  Navigator.pop(context); // ปิด AlertDialog
                  Navigator.pop(context); // ปิดหน้า Edit
                }
              }
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }
}