// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_d_t_o.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageDTO<T> _$PageDTOFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => PageDTO<T>(
  page: (json['page'] as num).toInt(),
  limit: (json['limit'] as num).toInt(),
  total: (json['total'] as num).toInt(),
  items: (json['items'] as List<dynamic>).map(fromJsonT).toList(),
);

Map<String, dynamic> _$PageDTOToJson<T>(
  PageDTO<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'page': instance.page,
  'limit': instance.limit,
  'total': instance.total,
  'items': instance.items.map(toJsonT).toList(),
};
