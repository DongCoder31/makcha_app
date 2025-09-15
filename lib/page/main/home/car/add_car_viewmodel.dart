import 'package:makcha/base/base_viewmodel.dart';
import 'package:makcha/utils/language_common.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../models/car_model.dart';
import '../../../../models/mode_model.dart';
import '../../../../remote/service/body/car_body.dart';

class AddCarInfoVM extends BaseViewModel {
  final controllerName = TextEditingController();
  final controllerNameBrad = TextEditingController();
  final controllerNameModel = TextEditingController();
  List<ModeModel> listModel = [];
  List<String> listBrand = [];
  bool statusColor = false;
  late ModeModel dataModel;
  final CarModel? carModel;

  AddCarInfoVM(this.carModel) {
    if (carModel != null) {
      controllerName.text = carModel?.licenseNumber ?? "";
      controllerNameBrad.text = carModel?.model?.brand ?? "";
      controllerNameModel.text = carModel?.model?.name ?? "";
      dataModel = carModel?.model ?? ModeModel()
        ..id = carModel?.model?.id ?? "";
    }
  }

  @override
  void onInit() {
    getListBrand();
    if (carModel != null) {
      getListModel(controllerNameBrad.text, status: false);
    }
  }

  void updateName(String value) {
    controllerName.text = value;
    checkStatusFlag();
    notifyListeners();
  }

  void updateNameBrand(String value) {
    if (controllerNameBrad.text != value) {
      controllerNameBrad.text = value;
      getListModel(value, status: true);
      controllerNameModel.text = "";
      checkStatusFlag();
    }
    notifyListeners();
  }

  void updateNameModel(ModeModel value) {
    dataModel = value;
    controllerNameModel.text = value.name ?? "";
    checkStatusFlag();
    notifyListeners();
  }

  void checkStatusFlag() {
    if (controllerName.text.isEmpty) {
      statusColor = false;
    } else if (controllerNameBrad.text.isEmpty) {
      statusColor = false;
    } else if (controllerNameModel.text.isEmpty) {
      statusColor = false;
    } else {
      statusColor = true;
    }
    notifyListeners();
  }

  Future<void> getListModel(String branch, {bool status = true}) async {
    try {
      if (status) {
        showLoading();
      }
      final response = await api.authServices.getListModel(branch);
      listModel.clear();
      listModel.addAll(response.data ?? []);
      notifyListeners();
      if (status) {
        hideLoading();
      }
    } on DioException catch (e) {
      print(e.message);
      if (status) {
        showError(e.response?.data['error_message']["message"]!.toString() ?? LanguageCommon.network);
      }
    }
  }

  Future<void> getListBrand() async {
    try {
      final response = await api.authServices.getListBrand();
      listBrand.clear();
      listBrand.addAll(response.data ?? []);
      notifyListeners();
    } on DioException catch (e) {
      showNonPopError(e.response?.data['error_message']["message"]!.toString() ?? LanguageCommon.network);
    }
  }

  Future<void> postCreateCar(Function onSuccess) async {
    try {
      showLoading();
      CarBody body = CarBody();
      body.licenseNumber = controllerName.text;
      body.modelId = dataModel.id;
      await api.authServices.createCar(body);
      hideLoading();
      onSuccess.call();
      Fluttertoast.showToast(
          msg: "Registration completed",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
      notifyListeners();
    } on DioException catch (e) {
      print(e.response?.data['error_message']["message"]?.toString());
      showError(e.response?.data['error_message']["message"]!.toString() ?? LanguageCommon.network);
    }
  }

  Future<void> updateCar(Function onSuccess) async {
    try {
      showLoading();
      CarBody body = CarBody();
      body.licenseNumber = controllerName.text;
      body.modelId = dataModel.id;
      await api.authServices.putCar(carModel?.id ?? "", body);
      hideLoading();
      onSuccess.call();
      Fluttertoast.showToast(
          msg: "Update completed",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0);
      notifyListeners();
    } on DioException catch (e) {
      print(e.response?.data['error_message']["message"]?.toString());
      showError(e.response?.data['error_message']["message"]!.toString() ?? LanguageCommon.network);
    }
  }
}
