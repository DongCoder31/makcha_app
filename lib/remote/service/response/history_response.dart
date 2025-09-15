import 'package:json_annotation/json_annotation.dart';

import '../../../models/history_model.dart';

part 'history_response.g.dart';

@JsonSerializable()
class HistoryResponse {
  @JsonKey(name: 'total')
  int? total;

  @JsonKey(name: 'records')
  List<HistoryModel>? records;

  HistoryResponse();

  factory HistoryResponse.fromJson(Map<String, dynamic> json) => _$HistoryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HistoryResponseToJson(this);
}
