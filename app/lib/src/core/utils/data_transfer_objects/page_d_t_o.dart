import 'package:json_annotation/json_annotation.dart';

part 'page_d_t_o.g.dart';

/// A page
@JsonSerializable(
  genericArgumentFactories: true,
)
final class PageDTO<T> {
  /// A page
  const PageDTO({
    required this.page,
    required this.limit,
    required this.total,
    required this.items,
  });

  /// Constructs a page object from a JSON object
  factory PageDTO.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) =>
      _$PageDTOFromJson(
        json,
        fromJsonT,
      );

  /// The page number
  final int page;

  /// The page limit
  final int limit;

  /// The total number of items as if pagination was never applied
  final int total;

  /// The items
  final List<T> items;

  /// Converts the page object to a JSON object
  Map<String, dynamic> toJson(
    Object? Function(T) toJsonT,
  ) =>
      _$PageDTOToJson(
        this,
        toJsonT,
      );
}
