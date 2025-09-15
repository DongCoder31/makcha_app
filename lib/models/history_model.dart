import 'package:intl/intl.dart';
import 'package:json_annotation/json_annotation.dart';

import 'car_model.dart';
import 'employee_model.dart';
import 'type_model.dart';
import 'user_model.dart';

part 'history_model.g.dart';

@JsonSerializable()
class HistoryModel {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'status')
  String? status;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'address')
  String? address;

  @JsonKey(name: 'is_deleted')
  bool? isDeleted;

  @JsonKey(name: 'lat')
  double? lat;

  @JsonKey(name: 'lng')
  double? lng;

  @JsonKey(name: 'total')
  int? total;

  @JsonKey(name: 'note')
  String? note;

  @JsonKey(name: 'appointment_time')
  String? appointmentTime;

  @JsonKey(name: 'created_at')
  String? createdAt;

  @JsonKey(name: 'car')
  CarModel? car;

  @JsonKey(name: 'user')
  UserModel? user;

  @JsonKey(name: 'employee')
  EmployeeModel? employee;

  String get date {
    String timeZone = DateTime.now().timeZoneName;
    DateTime tempDate = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(createdAt!).toLocal();
    return DateFormat('MM.dd.yyyy').format(tempDate);
  }

  String get formatAppointmentTime {
    String timeZone = DateTime.now().timeZoneName; // time zone +07
    String time = appointmentTime ?? DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").format(DateTime.now());
    DateTime tempDate = DateTime.parse(time).toLocal();
    return DateFormat('MM.dd.yyyy HH:mm').format(tempDate);
  }

  HistoryModel();

  factory HistoryModel.fromJson(Map<String, dynamic> json) => _$HistoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$HistoryModelToJson(this);
}
