import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalDatabase {
  static Database? _database;

  // Database instance getter
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Database initialization
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'blocademy.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  // Create tables
  Future<void> _createTables(Database db, int version) async {
    // Users table
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT UNIQUE,
        password TEXT,
        role TEXT,
        name TEXT,
        createdAt TEXT
      )
    ''');

    // Attendance table
    await db.execute('''
      CREATE TABLE attendance(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        studentId INTEGER,
        date TEXT,
        isPresent INTEGER,
        markedBy INTEGER
      )
    ''');

    // Grades table
    await db.execute('''
      CREATE TABLE grades(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        studentId INTEGER,
        subject TEXT,
        marks REAL,
        uploadedBy INTEGER
      )
    ''');

    // Add demo data
    await _addDemoData(db);
  }

  // Add demo data
  Future<void> _addDemoData(Database db) async {
    // Demo users
    await db.insert('users', {
      'email': 'teacher@blocademy.com',
      'password': 'teacher123',
      'role': 'teacher',
      'name': 'Sarah Johnson',
      'createdAt': DateTime.now().toString(),
    });

    await db.insert('users', {
      'email': 'student@blocademy.com',
      'password': 'student123',
      'role': 'student',
      'name': 'Alex Smith',
      'createdAt': DateTime.now().toString(),
    });

    await db.insert('users', {
      'email': 'parent@blocademy.com',
      'password': 'parent123',
      'role': 'parent',
      'name': 'Michael Brown',
      'createdAt': DateTime.now().toString(),
    });

    // Demo attendance
    for (int i = 1; i <= 10; i++) {
      await db.insert('attendance', {
        'studentId': 2, // Alex Smith
        'date': DateTime.now().subtract(Duration(days: i)).toString(),
        'isPresent': i % 5 != 0 ? 1 : 0, // 80% present
        'markedBy': 1, // Sarah Johnson
      });
    }

    // Demo grades
    List<Map<String, dynamic>> subjects = [
      {'subject': 'Mathematics', 'marks': 85.0},
      {'subject': 'Science', 'marks': 92.0},
      {'subject': 'English', 'marks': 78.0},
      {'subject': 'History', 'marks': 88.0},
    ];

    for (var subject in subjects) {
      await db.insert('grades', {
        'studentId': 2,
        'subject': subject['subject'],
        'marks': subject['marks'],
        'uploadedBy': 1,
      });
    }
  }

  // User authentication
  Future<Map<String, dynamic>?> authenticateUser(String email, String password) async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }

  // Get user by role
  Future<List<Map<String, dynamic>>> getUsersByRole(String role) async {
    final db = await database;
    return await db.query(
      'users',
      where: 'role = ?',
      whereArgs: [role],
    );
  }

  // Mark attendance
  Future<void> markAttendance(int studentId, bool isPresent) async {
    final db = await database;
    await db.insert('attendance', {
      'studentId': studentId,
      'date': DateTime.now().toString(),
      'isPresent': isPresent ? 1 : 0,
      'markedBy': 1, // In real app, this would be current user ID
    });
  }

  // Get student attendance
  Future<List<Map<String, dynamic>>> getStudentAttendance(int studentId) async {
    final db = await database;
    return await db.query(
      'attendance',
      where: 'studentId = ?',
      whereArgs: [studentId],
      orderBy: 'date DESC',
    );
  }

  // Add grade
  Future<void> addGrade(int studentId, String subject, double marks) async {
    final db = await database;
    await db.insert('grades', {
      'studentId': studentId,
      'subject': subject,
      'marks': marks,
      'uploadedBy': 1, // In real app, this would be current user ID
    });
  }

  // Get student grades
  Future<List<Map<String, dynamic>>> getStudentGrades(int studentId) async {
    final db = await database;
    return await db.query(
      'grades',
      where: 'studentId = ?',
      whereArgs: [studentId],
    );
  }
}