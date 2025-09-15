import 'package:makcha/base/base_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../models/history_model.dart';

class AwaitingVM extends BaseViewModel {
  final HistoryModel model;
  final controllerAddress = TextEditingController();
  final controllerNote = TextEditingController();
  final controllerTime = TextEditingController();
  final controllerTimeWash = TextEditingController();
  final controllerVehicle = TextEditingController();
  final controllerTotal = TextEditingController();

  AwaitingVM(this.model) {
    controllerAddress.text = model.address ?? "";
    controllerNote.text = model.note ?? "";

    int? total = model.total ?? model.car?.model?.type?.price;
    controllerTotal.text = "${total.toString()}₩";
    controllerVehicle.text = model.car?.licenseNumber ?? "";

    controllerTime.text = model.date;

    controllerTimeWash.text = model.formatAppointmentTime;
    notifyListeners();
  }

  @override
  void onInit() {}
}
