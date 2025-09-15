import 'package:makcha/models/user_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'employee_model.g.dart';

@JsonSerializable()
class EmployeeModel {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'user')
  UserModel? user;

  @JsonKey(name: 'rank')
  double? rank;

  @JsonKey(name: 'level')
  String? level;

  EmployeeModel();

  factory EmployeeModel.fromJson(Map<String, dynamic> json) => _$EmployeeModelFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeModelToJson(this);
}
