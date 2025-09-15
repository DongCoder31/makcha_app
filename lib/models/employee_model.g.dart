// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeeModel _$EmployeeModelFromJson(Map<String, dynamic> json) => EmployeeModel()
  ..id = json['id'] as String?
  ..user = json['user'] == null ? null : UserModel.fromJson(json['user'] as Map<String, dynamic>)
  ..rank = (json['rank'] as num?)?.toDouble()
  ..level = json['level'] as String?;

Map<String, dynamic> _$EmployeeModelToJson(EmployeeModel instance) => <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'rank': instance.rank,
      'level': instance.level,
    };
