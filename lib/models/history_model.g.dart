// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoryModel _$HistoryModelFromJson(Map<String, dynamic> json) => HistoryModel()
  ..id = json['id'] as String?
  ..status = json['status'] as String?
  ..type = json['type'] as String?
  ..address = json['address'] as String?
  ..isDeleted = json['is_deleted'] as bool?
  ..lat = (json['lat'] as num?)?.toDouble()
  ..lng = (json['lng'] as num?)?.toDouble()
  ..total = (json['total'] as num?)?.toInt()
  ..note = json['note'] as String?
  ..appointmentTime = json['appointment_time'] as String?
  ..createdAt = json['created_at'] as String?
  ..car = json['car'] == null ? null : CarModel.fromJson(json['car'] as Map<String, dynamic>)
  ..user = json['user'] == null ? null : UserModel.fromJson(json['user'] as Map<String, dynamic>)
  ..employee = json['employee'] == null ? null : EmployeeModel.fromJson(json['employee'] as Map<String, dynamic>);

Map<String, dynamic> _$HistoryModelToJson(HistoryModel instance) => <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'type': instance.type,
      'address': instance.address,
      'is_deleted': instance.isDeleted,
      'lat': instance.lat,
      'lng': instance.lng,
      'total': instance.total,
      'note': instance.note,
      'appointment_time': instance.appointmentTime,
      'created_at': instance.createdAt,
      'car': instance.car,
      'user': instance.user,
      'employee': instance.employee,
    };
