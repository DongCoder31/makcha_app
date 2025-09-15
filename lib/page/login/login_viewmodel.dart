import 'package:makcha/base/base_viewmodel.dart';
import 'package:makcha/remote/service/body/sub_body.dart';
import 'package:makcha/utils/language_common.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../remote/service/body/login_body.dart';

class LoginVM extends BaseViewModel {
  final controllerEmail = TextEditingController();
  final controllerPassword = TextEditingController();
  String? messageErrorEmail;
  String? messageErrorPass;

  @override
  void onInit() {}

  Future<void> login(Function onSuccess) async {
    if (controllerEmail.text.toString().isEmpty || controllerPassword.text.toString().isEmpty) {
      onChangedEmail(controllerEmail.text);
      onChangedPass(controllerPassword.text);
      return;
    }

    print(messageErrorEmail);
    print(messageErrorPass);

    if (messageErrorPass != null || messageErrorEmail != null) {
      return;
    }

    showLoading();
    try {
      final body = LoginBody()
        ..email = controllerEmail.text.toString()
        ..password = controllerPassword.text.toString();
      final response = await api.authServices.loginAccount(body);
      if (response.success ?? false) {
        prefs.accessToken = response.data?.token ?? "";

        final requestToken = await api.authServices.postToken(SubBody()..token = prefs.deviceToken);
        hideLoading();
        onSuccess.call();
      } else {
        showSuccess(response.errorMessage?.message ?? "");
      }
    } on DioException catch (e) {
      print(e.response?.data['error_message']["message"]?.toString());
      showError(e.response?.data['error_message']["message"]!.toString() ?? LanguageCommon.network);
    }
  }

  void onChangedEmail(String? value) {
    print(value);
    messageErrorEmail = validateEmail(value);
    notifyListeners();
  }

  void onChangedPass(String value) {
    print(value);
    messageErrorPass = validatePassword(value);
    notifyListeners();
  }

  String? validatePassword(String value) {
    if (value.isEmpty) {
      return "Please enter your password";
    }
    if (!(value.length > 5) && value.isNotEmpty) {
      return "Must include at least 5 characters.";
    }
    return null;
  }

  String? validateEmail(String? value) {
    const pattern = r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
        r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
        r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
        r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
        r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
        r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
        r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])';
    final regex = RegExp(pattern);

    if (value?.isEmpty ?? true) {
      return "Please enter your email";
    }

    return value!.isNotEmpty && !regex.hasMatch(value) ? 'Please enter a valid email' : null;
  }
}
