import 'package:makcha/base/base_viewmodel.dart';
import 'package:makcha/utils/language_common.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../models/car_model.dart';
import '../../../../../remote/service/body/wash_body.dart';

class CheckOutVM extends BaseViewModel {
  final controllerName = TextEditingController();
  final controllerNote = TextEditingController();
  final controllerTime = TextEditingController();
  final WashBody body;
  final CarModel? carModel;
  String model = "";
  String price = "0.0";
  final oCcy = NumberFormat("#,###,###", "ko-KR");

  CheckOutVM(this.body, this.carModel);

  @override
  void onInit() {
    model = carModel?.model?.name ?? "";
    price = oCcy.format(carModel?.model?.type?.price ?? 0);
    controllerNote.text = body.note ?? "";
    controllerName.text = body.address ?? "";
    controllerTime.text = body.appointmentTime ?? "";
    notifyListeners();
  }

  Future<void> postWash(Function onSuccess, {bool loading = true}) async {
    try {
      if (loading) {
        showLoading();
      }
      final response = await api.dchaServices.postWash(body);
      notifyListeners();
      if (loading) {
        hideLoading();
      }
      onSuccess.call();
    } on DioException catch (e) {
      print(e.message);
      if (loading) {
        showError(e.response?.data['error_message']["message"]!.toString() ?? LanguageCommon.network);
      }
    }
  }
}
