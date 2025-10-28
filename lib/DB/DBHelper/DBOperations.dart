import 'dart:developer';

import 'package:sqflite/sqflite.dart';
import '../DBModel/NoticationModel.dart';

class DBOperations {
  Future insertNotification(List<NotificationModel> values, Database db) async {
    var data = values.map((e) => e.toMap()).toList();
    var batch = db.batch();
    data.forEach((es) async {
      batch.insert(tableNotification, es);
    });
    await batch.commit();
    print("object");
  }

  //   Future insertNotify(NotificationModel values)async{
  //     final Database db = await createDB();
  //     final id = await db.insert(tableNotification, values.toMap());
  //       await db.close();
  // }

  Future<List<NotificationModel>> getNotification(Database db) async {
    final List<Map<String, Object?>> result = await db.rawQuery('''
   SELECT * FROM $tableNotification ORDER BY NId DESC;;
  ''');
    log("Notieeee: " + result.toList().toString());
    return List.generate(result.length, (i) {
      return NotificationModel(
        id: int.parse(result[i]['NId'].toString()),
        docEntry: int.parse(result[i]['DocEntry'].toString()),
        titile: result[i]['Title'].toString(),
        description: result[i]['Description'].toString(),
        receiveTime: result[i]['ReceiveTime'].toString(),
        seenTime: result[i]['SeenTime'].toString(),
        imgUrl: result[i]['ImgUrl'].toString(),
        naviScn: result[i]['NavigateScreen'].toString(),
      );
    });
  }

  Future<int?> getUnSeenNotificationCount(Database db) async {
    final List<Map<String, Object?>> result = await db.rawQuery('''
    SELECT count(NId) from $tableNotification where SeenTime = '' ;
    ''');
//log(result.toList().toString());
    int? count = Sqflite.firstIntValue(result);
    //  await db.close();
    return count;
  }

  updateNotify(int id, String time, Database db) async {
    final List<Map<String, Object?>> result = await db.rawQuery('''
      UPDATE $tableNotification
    SET SeenTime = "$time" WHERE DocEntry = $id;
    ''');
  }

  deleteNotify(int id, Database db) async {
    final List<Map<String, Object?>> result = await db.rawQuery('''
      delete from $tableNotification WHERE DocEntry = $id;
    ''');
    // await db.close();
  }

  deleteNotifyAll(Database db) async {
    final List<Map<String, Object?>> result = await db.rawQuery('''
      delete from $tableNotification;
    ''');
    // await db.close();
  }
}
