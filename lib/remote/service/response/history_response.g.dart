// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoryResponse _$HistoryResponseFromJson(Map<String, dynamic> json) => HistoryResponse()
  ..total = (json['total'] as num?)?.toInt()
  ..records = (json['records'] as List<dynamic>?)?.map((e) => HistoryModel.fromJson(e as Map<String, dynamic>)).toList();

Map<String, dynamic> _$HistoryResponseToJson(HistoryResponse instance) => <String, dynamic>{
      'total': instance.total,
      'records': instance.records,
    };
