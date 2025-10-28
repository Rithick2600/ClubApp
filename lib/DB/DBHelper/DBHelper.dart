// ignore_for_file: file_names, prefer_interpolation_to_compose_strings, prefer_conditional_assignment
import 'dart:developer';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../DBModel/NoticationModel.dart';

class DBHelper {
  static Database? _db;

  DBHelper._();

   static Future<Database?> getInstance() async {
    String path = await getDatabasesPath();
    log("path of data: "+path);
    if (_db == null) {
      _db = await openDatabase(join(path, 'clubappdb.db'),
          version: 1, onCreate: createTable);
        log("pdatatata:: "+  _db!.path.toString());
    }
    return _db;
  }

    static void createTable(Database database, int version) async {
      await database.execute('''
           create table $tableNotification(
             NId integer primary key autoincrement,
             ${Notification.docEntry} int not null,
             ${Notification.title} varchar not null,
             ${Notification.imgurl} varchar not null,
             ${Notification.description} varchar not null,
             ${Notification.receiveTime} varchar not null,
             ${Notification.seenTime} varchar not null,
             ${Notification.naviScn} varchar not null
             )
        ''');
    }

  //Notification

}

