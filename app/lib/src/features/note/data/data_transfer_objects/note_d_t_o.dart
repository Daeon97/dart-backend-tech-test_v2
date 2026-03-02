import 'package:json_annotation/json_annotation.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/utils/converters/date_time_converter.dart';
import '../tables/note_table.dart';

part 'note_d_t_o.g.dart';

/// A note
@JsonSerializable()
final class NoteDTO {
  /// A note
  const NoteDTO({
    required this.id,
    required this.title,
    this.content,
    this.createdAt,
    this.updatedAt,
  });

  /// Constructs a note object from a JSON object
  factory NoteDTO.fromJson(Map<String, dynamic> json) =>
      _$NoteDTOFromJson(json);

  /// Constructs a note object from an identical table object
  factory NoteDTO.fromTableData(NoteTableData tableData) => NoteDTO(
    id: tableData.id,
    title: tableData.title,
    content: tableData.content,
    createdAt: tableData.createdAt,
    updatedAt: tableData.updatedAt,
  );

  /// The unique identifier for the note
  final String id;

  /// The title of the note
  final String title;

  /// The content of the note
  final String? content;

  /// The date and time when the note was created
  @StringDateTimeConverter()
  final DateTime? createdAt;

  /// The date and time when the note was last updated
  @StringDateTimeConverter()
  final DateTime? updatedAt;

  /// Converts the note object to a JSON object
  Map<String, dynamic> toJson() => _$NoteDTOToJson(this);
}
