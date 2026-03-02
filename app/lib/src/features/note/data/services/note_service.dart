import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/utils/data_transfer_objects/page_d_t_o.dart';
import '../data_transfer_objects/note_d_t_o.dart';

/// API that supplies actual note data from the database
final class NoteService {
  /// API that supplies actual note data from the database
  const NoteService(AppDatabase database) : _database = database;

  final AppDatabase _database;

  /// Creates a new note
  Future<NoteDTO> createNote({
    required String title,
    String? content,
  }) async {
    final id = const Uuid().v4();
    final createdAt = DateTime.now();

    final noteTableData = await _database
        .into(_database.noteTable)
        .insertReturning(
          NoteTableCompanion.insert(
            id: id,
            title: title,
            content: Value(content),
            createdAt: Value(createdAt),
          ),
        );

    return NoteDTO.fromTableData(noteTableData);
  }

  /// Lists all available notes in a paginated manner
  Future<PageDTO<NoteDTO>> listNotes({
    required int page,
    required int limit,
  }) async {
    final offset = (page - 1) * limit;

    final notesTableData = await (_database.select(
      _database.noteTable,
    )..limit(limit, offset: offset)).get();

    final totalAvailableNotes = await _database
        .select(_database.noteTable)
        .get();

    return PageDTO(
      page: page,
      limit: limit,
      total: totalAvailableNotes.length,
      items: notesTableData.map(NoteDTO.fromTableData).toList(),
    );
  }

  /// Updates a note by its ID
  Future<NoteDTO?> updateNote({
    required String id,
    required String title,
    String? content,
  }) async {
    final rowsUpdated =
        await (_database.update(_database.noteTable)..where(
              (tbl) => tbl.id.equals(id),
            ))
            .write(
              NoteTableCompanion(
                title: Value(title),
                content: Value(content),
                updatedAt: Value(DateTime.now()),
              ),
            );

    if (rowsUpdated == 0) return null;

    return getNote(id);
  }

  /// Gets a single note by its ID
  Future<NoteDTO?> getNote(String id) async {
    final noteTableData =
        await (_database.select(_database.noteTable)..where(
              (tbl) => tbl.id.equals(id),
            ))
            .getSingleOrNull();

    return switch (noteTableData) {
      != null => NoteDTO.fromTableData(noteTableData),
      _ => null,
    };
  }

  /// Deletes a note by its ID
  Future<NoteDTO?> deleteNote(String id) async {
    final noteDTO = await getNote(id);

    if (noteDTO == null) return null;

    final rowsUpdated =
        await (_database.delete(_database.noteTable)..where(
              (tbl) => tbl.id.equals(id),
            ))
            .go();

    if (rowsUpdated == 0) return null;

    return noteDTO;
  }
}
