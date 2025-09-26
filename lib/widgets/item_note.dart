import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../models/note.dart';
import '../../addnote/add_note_screen.dart';

class ItemNote extends StatelessWidget {
  final Note note;
  const ItemNote({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    // ห่อด้วย GestureDetector เพื่อให้สามารถกดเข้าไปแก้ไขได้
    return GestureDetector(
      onTap: () {
        // ไปยังหน้า AddNoteScreen (ในโหมดแก้ไข โดยส่งข้อมูล note ไปด้วย)
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AddNoteScreen(note: note),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            // ส่วนแสดงวันที่
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Theme.of(context).colorScheme.primary.withOpacity(0.8),
              ),
              child: Column(
                children: [
                  Text(
                    DateFormat.MMM().format(note.createdAt).toUpperCase(),
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    note.createdAt.day.toString(),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    note.createdAt.year.toString(),
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 15),
            // ส่วนแสดง Title, Description, และเวลา
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          note.title,
                          style: Theme.of(context).textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        DateFormat.jm().format(note.createdAt),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    note.description,
                    style: const TextStyle(
                      fontWeight: FontWeight.w300,
                      height: 1.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}