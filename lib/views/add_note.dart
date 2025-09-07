import 'package:flutter/material.dart';
import 'package:noteapp/database/databaseServices.dart';
import 'package:noteapp/views/view_note.dart';

class AddNote extends StatefulWidget {
  final Map<String, dynamic>? note; // null => add, not null => edit
  const AddNote({super.key, this.note});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();

  DateTime currentDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    // if edit => show data
    if (widget.note != null) {
      titleController.text = widget.note!['title'];
      contentController.text = widget.note!['content'];
    }
  }

  void saveNote() async {
    if (titleController.text.isNotEmpty && contentController.text.isNotEmpty) {
      if (widget.note == null) {
        // add data
        await Databaseservices.insertData(
          titleController.text,
          contentController.text,
        );
      } else {
        // update
        await Databaseservices.updateData(
          widget.note!['id'],
          titleController.text,
          contentController.text,
        );
      }
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => ViewNote(date: currentDate)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: saveNote,
          icon: Icon(
            Icons.arrow_back_ios,
            size: w * 0.07,
            color: Colors.orangeAccent,
          ),
        ),
        title: Text(
          widget.note == null ? "Add Note" : "Edit Note",
          style: TextStyle(color: Colors.orangeAccent),
        ),
      ),

      body: Column(
        children: [
          //title
          Padding(
            padding: const EdgeInsets.only(left: 15, top: 30),
            child: TextField(
              controller: titleController,
              style: TextStyle(
                fontSize: w * 0.065,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
              decoration: InputDecoration(
                hintText: 'Title (optional)',
                border: InputBorder.none,
              ),
            ),
          ),
          SizedBox(height: h * 0.02),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 15),
              child: TextField(
                controller: contentController,
                keyboardType: TextInputType.multiline,
                maxLines: null,
                style: TextStyle(
                  fontSize: w * 0.045,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Write your note here',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
