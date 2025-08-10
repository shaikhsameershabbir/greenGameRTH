import 'package:sqflite_common_ffi/sqflite_ffi.dart'; // ✅ Import this
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

// class DatabaseHelper {
//   static final DatabaseHelper instance = DatabaseHelper._init();
//   static Database? _database;

//   DatabaseHelper._init();

//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDB();
//     return _database!;
//   }

//   Future<Database> _initDB() async {
//     final directory = await getApplicationSupportDirectory();
//     final path = join(directory.path, 'single_string.db');

//     return await databaseFactoryFfi.openDatabase(
//       path,
//       options: OpenDatabaseOptions(
//         version: 1,
//         onCreate: (db, version) async {
//           await db.execute('''
//             CREATE TABLE string_data(
//               id INTEGER PRIMARY KEY CHECK (id = 1),
//               value TEXT NOT NULL
//             )
//           ''');
//         },
//       ),
//     );
//   }

//   Future<int> storeString(String value) async {
//     final db = await database;
//     return await db.insert('string_data', {
//       'id': 1,
//       'value': value,
//     }, conflictAlgorithm: ConflictAlgorithm.replace);
//   }

//   Future<int> removeString() async {
//     final db = await database;
//     return await db.delete('string_data');
//   }

//   Future<String?> getStoredString() async {
//     final db = await database;
//     final List<Map<String, dynamic>> result = await db.query('string_data');
//     if (result.isNotEmpty) {
//       return result.first['value'] as String;
//     }
//     return null;
//   }
// }

/////////////////////////////////////////////////////////////////////////////
// class DatabaseHelper {
//   static final DatabaseHelper instance = DatabaseHelper._init();
//   static Database? _database;

//   DatabaseHelper._init();

//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDB();
//     return _database!;
//   }

//   Future<Database> _initDB() async {
//     // ✅ Ensure AppData\Local\YourApp directory is used
//     final directory = await getApplicationSupportDirectory();
//     final appDirectory = Directory(
//       join(directory.path, 'Fun Game'),
//     ); // Create a subfolder for safety
//     if (!await appDirectory.exists()) {
//       await appDirectory.create(recursive: true);
//     }

//     final path = join(appDirectory.path, 'single_string.db');
//     print("📂 Database Path: $path"); // Debugging log

//     return await databaseFactoryFfi.openDatabase(
//       path,
//       options: OpenDatabaseOptions(
//         version: 1,
//         onCreate: (db, version) async {
//           print("🛠 Creating database...");
//           await db.execute('''
//             CREATE TABLE string_data(
//               id INTEGER PRIMARY KEY CHECK (id = 1),
//               value TEXT NOT NULL
//             )
//           ''');
//         },
//       ),
//     );
//   }

//   Future<int> storeString(String value) async {
//     final db = await database;
//     print("💾 Storing value: $value");
//     return await db.insert('string_data', {
//       'id': 1,
//       'value': value,
//     }, conflictAlgorithm: ConflictAlgorithm.replace);
//   }

//   Future<int> removeString() async {
//     final db = await database;
//     print("🗑 Removing stored string...");
//     return await db.delete('string_data');
//   }

//   Future<String?> getStoredString() async {
//     final db = await database;
//     final List<Map<String, dynamic>> result = await db.query('string_data');
//     if (result.isNotEmpty) {
//       print("✅ Retrieved value: ${result.first['value']}");
//       return result.first['value'] as String;
//     }
//     print("❌ No stored string found");
//     return null;
//   }
// }

/////////////////////////////////// This is main working code for windows ////////////////////
// class StorageService {
//   static Database? _database;
//   static String? _appDataPath;

//   // Initialize storage paths and database
//   static Future<void> initialize() async {
//     if (Platform.isWindows) {
//       // Initialize FFI for Windows SQLite
//       sqfliteFfiInit();
//       databaseFactory = databaseFactoryFfi;

//       // Get proper Windows AppData path
//       final appDataDir = Platform.environment['APPDATA'];
//       if (appDataDir != null) {
//         _appDataPath = path.join(appDataDir, 'Fun Game');
//         // Create directory if it doesn't exist
//         await Directory(_appDataPath!).create(recursive: true);
//       } else {
//         throw Exception('Could not determine AppData directory');
//       }
//     } else {
//       final appDir = await getApplicationDocumentsDirectory();
//       _appDataPath = appDir.path;
//     }

//     await _initDatabase();
//   }

//   // Initialize SQLite database
//   static Future<void> _initDatabase() async {
//     if (_database != null) return;

//     final dbPath = path.join(_appDataPath!, 'app_data.db');
//     _database = await openDatabase(
//       dbPath,
//       version: 1,
//       onCreate: (Database db, int version) async {
//         await db.execute('''
//           CREATE TABLE IF NOT EXISTS app_data (
//             key TEXT PRIMARY KEY,
//             value TEXT
//           )
//         ''');
//       },
//     );
//   }

//   // Save data using multiple storage methods for redundancy
//   static Future<void> saveData(String value) async {
//     try {
//       // 1. Save to SQLite
//       await _database?.insert('app_data', {
//         'key': "ticket_id",
//         'value': value,
//       }, conflictAlgorithm: ConflictAlgorithm.replace);

//       // 2. Save to SharedPreferences
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString("ticket_id", value);

//       // 3. Save to file as backup
//       final file = File(path.join(_appDataPath!, '${"ticket_id"}_backup.txt'));
//       await file.writeAsString(value);
//     } catch (e) {
//       print('Error saving data: $e');
//       // Try file storage as last resort
//       try {
//         final file = File(
//           path.join(_appDataPath!, '${"ticket_id"}_backup.txt'),
//         );
//         await file.writeAsString(value);
//       } catch (e) {
//         print('Error saving to backup file: $e');
//         rethrow;
//       }
//     }
//   }

//   // Retrieve data with fallback mechanisms
//   static Future<String?> getData() async {
//     String? value;

//     try {
//       // 1. Try SQLite first
//       final result = await _database?.query(
//         'app_data',
//         where: 'key = ?',
//         whereArgs: ["ticket_id"],
//       );

//       if (result != null && result.isNotEmpty) {
//         value = result.first['value'] as String?;
//       }

//       // 2. If not found, try SharedPreferences
//       if (value == null) {
//         final prefs = await SharedPreferences.getInstance();
//         value = prefs.getString("ticket_id");
//       }

//       // 3. If still not found, try backup file
//       if (value == null) {
//         final file = File(
//           path.join(_appDataPath!, '${"ticket_id"}_backup.txt'),
//         );
//         if (await file.exists()) {
//           value = await file.readAsString();

//           // Sync back to other storage methods
//           await saveData(value);
//         }
//       }
//     } catch (e) {
//       print('Error retrieving data: $e');
//       // Try backup file as last resort
//       try {
//         final file = File(
//           path.join(_appDataPath!, '${"ticket_id"}_backup.txt'),
//         );
//         if (await file.exists()) {
//           value = await file.readAsString();
//         }
//       } catch (e) {
//         print('Error reading from backup file: $e');
//       }
//     }

//     return value;
//   }

//   // Clear all stored data
//   static Future<void> clearData() async {
//     try {
//       // 1. Clear SQLite
//       await _database?.delete('app_data');

//       // 2. Clear SharedPreferences
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.clear();

//       // 3. Clear backup files
//       final dir = Directory(_appDataPath!);
//       if (await dir.exists()) {
//         await for (final file in dir.list()) {
//           if (file is File && file.path.endsWith('_backup.txt')) {
//             await file.delete();
//           }
//         }
//       }
//     } catch (e) {
//       print('Error clearing data: $e');
//     }
//   }
// }

////////////////////// remove this code if not working on android and windows
class StorageService {
  static Database? _database;
  static String? _appDataPath;

  // Initialize storage paths and database
  static Future<void> initialize() async {
    if (Platform.isWindows) {
      // Initialize FFI for Windows SQLite
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;

      // Get proper Windows AppData path
      final appDataDir = Platform.environment['APPDATA'];
      if (appDataDir != null) {
        _appDataPath = path.join(appDataDir, 'Fun Game');
        // Create directory if it doesn't exist
        await Directory(_appDataPath!).create(recursive: true);
      } else {
        throw Exception('Could not determine AppData directory');
      }
    } else if (Platform.isAndroid) {
      // For Android, use regular sqflite
      final appDir = await getApplicationDocumentsDirectory();
      _appDataPath = appDir.path;

      // No need to set databaseFactory for Android as it uses regular sqflite
    } else {
      final appDir = await getApplicationDocumentsDirectory();
      _appDataPath = appDir.path;
    }

    await _initDatabase();
  }

  // Initialize SQLite database
  static Future<void> _initDatabase() async {
    if (_database != null) return;

    try {
      final dbPath = path.join(_appDataPath!, 'app_data.db');
      _database = await openDatabase(
        dbPath,
        version: 1,
        onCreate: (Database db, int version) async {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS app_data (
              key TEXT PRIMARY KEY,
              value TEXT
            )
          ''');
        },
      );
    } catch (e) {
      print('Database initialization error: $e');
      // Fall back to SharedPreferences only if database fails
    }
  }

  // Save data using multiple storage methods for redundancy
  static Future<void> saveData(String value) async {
    try {
      // 1. Save to SQLite if available
      if (_database != null) {
        await _database?.insert('app_data', {
          'key': "ticket_id",
          'value': value,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }

      // 2. Save to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("ticket_id", value);

      // 3. Save to file as backup
      final file = File(path.join(_appDataPath!, '${"ticket_id"}_backup.txt'));
      await file.writeAsString(value);
    } catch (e) {
      print('Error saving data: $e');
      // Try file storage as last resort
      try {
        final file = File(
          path.join(_appDataPath!, '${"ticket_id"}_backup.txt'),
        );
        await file.writeAsString(value);
      } catch (e) {
        print('Error saving to backup file: $e');
        rethrow;
      }
    }
  }

  // Retrieve data with fallback mechanisms
  static Future<String?> getData() async {
    String? value;

    try {
      // 1. Try SQLite first if available
      if (_database != null) {
        final result = await _database?.query(
          'app_data',
          where: 'key = ?',
          whereArgs: ["ticket_id"],
        );

        if (result != null && result.isNotEmpty) {
          value = result.first['value'] as String?;
        }
      }

      // 2. If not found, try SharedPreferences
      if (value == null) {
        final prefs = await SharedPreferences.getInstance();
        value = prefs.getString("ticket_id");
      }

      // 3. If still not found, try backup file
      if (value == null) {
        final file = File(
          path.join(_appDataPath!, '${"ticket_id"}_backup.txt'),
        );
        if (await file.exists()) {
          value = await file.readAsString();

          // Sync back to other storage methods
          await saveData(value);
        }
      }
    } catch (e) {
      // print('Error retrieving data: $e');
      // Try backup file as last resort
      try {
        final file = File(
          path.join(_appDataPath!, '${"ticket_id"}_backup.txt'),
        );
        if (await file.exists()) {
          value = await file.readAsString();
        }
      } catch (e) {
        // print('Error reading from backup file: $e');
      }
    }

    return value;
  }

  // Clear all stored data
  static Future<void> clearData() async {
    try {
      // 1. Clear SQLite if available
      if (_database != null) {
        await _database?.delete('app_data');
      }

      // 2. Clear SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      // 3. Clear backup files
      final dir = Directory(_appDataPath!);
      if (await dir.exists()) {
        await for (final file in dir.list()) {
          if (file is File && file.path.endsWith('_backup.txt')) {
            await file.delete();
          }
        }
      }
    } catch (e) {
      print('Error clearing data: $e');
    }
  }
}
