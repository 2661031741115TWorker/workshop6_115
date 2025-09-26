import 'package:flutter/material.dart';
import '../../models/note.dart';
import '../../repository/note_repository.dart';
import '../../addnote/add_note_screen.dart';
import '../../widgets/item_note.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Diary"),
        centerTitle: true,
        actions: [
          // ปุ่มสำหรับรีเฟรชหน้าจอ
          IconButton(
            onPressed: () => setState(() {}),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      // ใช้ FutureBuilder เพื่อดึงข้อมูลและสร้าง UI อัตโนมัติ
      body: FutureBuilder<List<Note>>(
        future: NoteRepository.getNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No notes yet. Add one!"));
          }

          final notes = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: notes.length,
            itemBuilder: (context, index) {
              return ItemNote(note: notes[index]);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // ไปยังหน้า AddNoteScreen (ในโหมดเพิ่มใหม่)
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddNoteScreen()),
          );
        },
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}