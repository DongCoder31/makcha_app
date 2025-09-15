import 'package:makcha/base/base_viewmodel.dart';
import 'package:makcha/utils/language_common.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../models/car_model.dart';
import '../../../../../../models/history_model.dart';

class StatusProgressVM extends BaseViewModel {
  final HistoryModel model;
  final controllerAddress = TextEditingController();
  final controllerNote = TextEditingController();
  final controllerTime = TextEditingController();
  final controllerTimeWash = TextEditingController();
  final controllerVehicle = TextEditingController();
  final controllerTotal = TextEditingController();
  List<CarModel> listData = [];
  CarModel? selectedCarModel;

  StatusProgressVM(this.model) {
    controllerAddress.text = model.address ?? "";
    controllerNote.text = model.note ?? "";
    int? total = model.total ?? model.car?.model?.type?.price;
    controllerVehicle.text = model.car?.licenseNumber ?? "";

    controllerTotal.text = "${total.toString()}₩";
    controllerTime.text = model.date;

    controllerTimeWash.text = model.formatAppointmentTime;
    notifyListeners();
  }

  @override
  void onInit() {
    getDataCar();
  }

  Future<void> getDataCar({bool loading = true}) async {
    try {
      if (loading) {
        showLoading();
      }

      final response = await api.authServices.getListCar();
      listData.clear();
      listData.addAll(response.data ?? []);
      if (listData.isNotEmpty) {
        selectedCarModel = listData.first;
      }
      notifyListeners();
      if (loading) {
        hideLoading();
      }
    } on DioException catch (e) {
      print(e.message);
      if (loading) {
        showError(e.response?.data['error_message']["message"]!.toString() ?? LanguageCommon.network);
      }
    }
  }
}
