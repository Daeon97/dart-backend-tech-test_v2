import 'package:drift/drift.dart';

/// A note table
class NoteTable extends Table {
  /// The unique identifier for the note
  TextColumn get id => text()();

  /// The title of the note
  TextColumn get title => text()();

  /// The content of the note
  TextColumn get content => text().nullable()();

  /// The date and time when the note was created
  DateTimeColumn get createdAt => dateTime().nullable()();

  /// The date and time when the note was last updated
  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
