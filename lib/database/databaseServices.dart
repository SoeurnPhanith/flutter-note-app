import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Databaseservices {
  //step1  create database
  static Future<Database> getDatabase() async {
    //get path of database
    final databaseDirPath = await getDatabasesPath();
    final databasePath = join(databaseDirPath, "db_master");
    //open database
    final database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) => {
        //run table
        db.execute('''
              CREATE TABLE tbl_note(
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                title TEXT NOT NULL,
                content TEXT NOT NULL
              );
          '''),
      },
    );
    return database;
  }

  //step2 create function to insert data
  static Future<int> insertData(String title, String content) async {
    final database = await getDatabase(); //open database
    final insert = database.insert('tbl_note', {
      'title': title,
      'content': content,
    });
    return insert;
  }

  //step3 create function to get data from database
  static Future<List<Map<String, dynamic>>> getData() async {
    final database = await getDatabase(); //open database
    final getValue = database.query('tbl_note'); //run
    return getValue;
  }

  //step4 update data
  static Future<int> updateData(int id, String title, String content) async {
    final database = await getDatabase();
    final update = await database.update(
      'tbl_note',
      {'title': title, 'content': content},
      where: 'id = ?',
      whereArgs: [id],
    );
    return update;
  }

  //step5 delete data
  static Future<int> deleteData(int id) async {
    final database = await getDatabase();
    final delete = await database.delete(
      'tbl_note',
      where: 'id = ?',
      whereArgs: [id],
    );
    return delete;
  }
}
