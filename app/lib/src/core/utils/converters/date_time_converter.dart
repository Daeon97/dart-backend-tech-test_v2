import 'package:json_annotation/json_annotation.dart';

/// Custom converter that converts a DateTime to a String and vice versa
final class StringDateTimeConverter implements JsonConverter<DateTime, String> {
  /// Custom converter that converts a DateTime to a String and vice versa
  const StringDateTimeConverter();

  @override
  DateTime fromJson(String json) => DateTime.parse(
        json,
      );

  @override
  String toJson(DateTime object) => object.toIso8601String();
}
