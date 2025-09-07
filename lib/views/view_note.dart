import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:noteapp/database/databaseServices.dart';
import 'package:noteapp/views/add_note.dart';

class ViewNote extends StatefulWidget {
  final DateTime date;
  const ViewNote({super.key, required this.date});

  @override
  State<ViewNote> createState() => _ViewNoteState();
}

class _ViewNoteState extends State<ViewNote> {
  List<Map<String, dynamic>> notesList = [];

  DateTime get date => DateTime.now();

  @override
  void initState() {
    super.initState();
    reloadData();
  }

  void reloadData() async {
    final data = await Databaseservices.getData();
    setState(() {
      notesList = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    String formattedDate = DateFormat('yyyy-MM-dd – kk:mm').format(date);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Notes',
          style: TextStyle(
            fontSize: w * 0.07,
            fontWeight: FontWeight.w900,
            color: Colors.orangeAccent,
          ),
        ),
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              width: w,
              height: h * 0.065,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 15, top: 10),
                child: TextField(
                  style: TextStyle(
                    fontSize: w * 0.04,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey[900],
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hint: Text(
                      'Search your notes',
                      style: TextStyle(
                        fontSize: w * 0.04,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[800],
                      ),
                    ),
                    prefixIcon: Icon(Icons.search, size: w * 0.067),
                  ),
                ),
              ),
            ),
          ),

          //Body of note
          (notesList.isEmpty)
              ? Center(
                  child: Text(
                    'No available note',
                    style: TextStyle(
                      fontSize: w * 0.08,
                      color: Colors.grey,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                )
              : Expanded(
                  child: ListView.builder(
                    itemCount: notesList.length,
                    itemBuilder: (context, index) {
                      final note = notesList[index];
                      return Card(
                        child: ListTile(
                          title: Text(
                            note['title'],
                            style: TextStyle(
                              fontSize: w * 0.05,
                              color: Colors.black,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Text(
                              'Date Editing : $formattedDate',
                              style: TextStyle(fontSize: w * 0.033),
                            ),
                          ),

                          // menu for each note
                          trailing: DropdownButton<String>(
                            icon: Icon(
                              Icons.more_vert,
                              size: w * 0.07,
                              color: Colors.orangeAccent,
                            ),
                            underline: SizedBox(),
                            items: [
                              DropdownMenuItem(
                                value: "edit",
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.edit,
                                      color: Colors.orangeAccent,
                                    ),
                                    SizedBox(width: 8),
                                    Text('Edit'),
                                  ],
                                ),
                              ),
                              DropdownMenuItem(
                                value: 'delete',
                                child: Row(
                                  children: [
                                    Icon(Icons.delete, color: Colors.red),
                                    SizedBox(width: 8),
                                    Text('Delete'),
                                  ],
                                ),
                              ),
                            ],
                            onChanged: (value) async {
                              if (value == "edit") {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AddNote(note: note),
                                  ),
                                );
                                reloadData();
                              } else if (value == "delete") {
                                await Databaseservices.deleteData(note['id']);
                                reloadData();
                              }
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orangeAccent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNote()),
          );
          if (result == true) reloadData();
        },
        child: Icon(Icons.add, size: w * 0.07, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
