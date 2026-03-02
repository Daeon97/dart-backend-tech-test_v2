import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:uuid/uuid.dart';

import '../../features/note/data/tables/note_table.dart';

part 'app_database.g.dart';

/// The apps database
@DriftDatabase(tables: [NoteTable])
final class AppDatabase extends _$AppDatabase {
  /// The apps database
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() =>
      NativeDatabase(File('data/app_database.sqlite'));
}
