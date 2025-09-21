//import 'dart:ffi';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Databasecar {
  static Database? _database;

  // Open database (Singleton)
  static Future<Database> getDatabase() async {
    if (_database != null) return _database!;

    final String dbPath = await getDatabasesPath();
    _database = await openDatabase(
      join(dbPath, 'x1.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE IF NOT EXISTS items(id INTEGER PRIMARY KEY AUTOINCREMENT,detail TEXT,'
           'imageUrl TEXT,webUrl TEXT ,stuitem  INTEGER)',
        );
        await db.execute(
          'CREATE TABLE IF NOT EXISTS setting(id INTEGER PRIMARY KEY CHECK (id = 1),item_id INTEGER,'
          'session TEXT,rqulogn INTEGER,usr_id INTEGER)',
        );
 
          await db.execute(
  'CREATE TABLE IF NOT EXISTS segments (seg_id INTEGER PRIMARY KEY,spLong REAL,spLat REAL,'
  'epLong REAL,epLat REAL,segpthset TEXT,seg_dirc CHAR(1))',
          );

         await db.execute(
  'CREATE TABLE IF NOT EXISTS seg_path ('
  ' path_id INTEGER NOT NULL'
  ')'
);

          await db.execute(
          'CREATE TABLE IF NOT EXISTS stations(sta_id INTEGER PRIMARY KEY ,sta_nam TEXT,stalat REAL'
          ', stalong REAL)',
        );
 
            await db.execute(
          'CREATE TABLE IF NOT EXISTS paths(path_id INTEGER PRIMARY KEY ,'
          'sta1_id int,pathstaset1 TEXT,sta2_id int,pathstaset2 TEXT)',
        );


       await  db.insert(
     'setting',
      { 'item_id': 0,'rqulogn':0,'session':''},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

   
      },
    );

    return _database!;
  }

   static Future<void> deleteDB() async {
    final String dbPath = await getDatabasesPath();
    final String path = join(dbPath, 'x1.db');

    // Delete the database
    await deleteDatabase(path);
    print("Database deleted successfully!");
  }
 

 static Future<List<Map<String, dynamic>>> selquery(String sel) async {
    final db = await getDatabase();
    return await db.rawQuery(sel );
  }

  

  


static Future<void> delsegmentpaths() async {
    final db = await getDatabase();

     
      // Delete a specific row
      await db.delete('segments');
       await db.delete('seg_path');
    

  
  } 
 
  static Future<int> delitem(int id) async {
    final db = await getDatabase();

       if (id < 0) {
      // Delete a specific row
     return await db.delete('items');
    } else {
       return await db.delete(
        'items',
        where: 'id = ?',
        whereArgs: [id],
      );
      // Delete all rows from the table
      
    }

  
  }

  static Future<void> updatesetting(String fieldName, dynamic fieldValue) async {
  final db = await getDatabase();
   await db.update(
    'setting',
    {fieldName: fieldValue}, // Dynamically set the field and value
     where: 'id = 1',
    conflictAlgorithm: ConflictAlgorithm.replace,
  );
}


 


  static Future<int> updatitems(int id) async {
    final db = await getDatabase();
    return  await db.update(
       'items',
      {'stuitem':id}, //// Your text value 1
        
   conflictAlgorithm: ConflictAlgorithm.replace,
    );
      
  }

 static Future<int> insertitem(String detail1,String imageUrl1,String webUrl1 ) async {
    final db = await getDatabase();
    return await db.insert(
     'items',
      {
        'detail': detail1, // Your text value 1
        'imageUrl': imageUrl1, // Your text value 2
        'webUrl': webUrl1, // Your text value 3
        'stuitem':0,
              },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // ✅ **Insert Data**
  static Future<int> insertseg(int seg_id,double spLat,double spLong,double epLat,double epLong,
    String seg_dirc,String segpthset ) async {
    final db = await getDatabase();
    return await db.insert(
     'segments',
      {
       'seg_id': seg_id, // Your text value 1
        'spLat':spLat, // Your text value 2
        'spLong': spLong, // Your text value 3
       'epLat' :epLat,
       'epLong': epLong,
       'seg_dirc':seg_dirc,
       'segpthset':segpthset,
              },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }


static Future<int> insertpaths(int path_id,int sta1_id,int sta2_id,String pathstaset1
  ,String pathstaset2  ) async {
    final db = await getDatabase();
    return await db.insert(
     'paths',
      {
       'path_id': path_id, 
        'sta1_id':sta1_id, 
        'sta2_id':sta2_id, 
       'pathstaset1' :pathstaset1,
       'pathstaset2':pathstaset2,
              },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
  static Future<int> insertstas(int sta_id,String sta_nam,double satlat,double stalong ) async {
    final db = await getDatabase();
    return await db.insert(
     'stations',
      {
       'sta_id':sta_id, 
        'sta_nam':sta_nam, 
       'stalat' :satlat,
       'stalong':stalong,
              },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }


  static Future<int> insert_seg_path(int path_id ) async {
    final db = await getDatabase();
    return await db.insert(
     'seg_path',
      {
       'path_id':path_id, 
        
              },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }


  
  // ✅ **Delete Data**
  

  

  // ✅ **Close Database**
  static Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}
