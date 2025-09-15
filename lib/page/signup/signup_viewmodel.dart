import 'package:makcha/base/base_viewmodel.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../remote/service/body/signup_body.dart';

class SignUpVM extends BaseViewModel {
  final controllerEmail = TextEditingController();
  final controllerPassword = TextEditingController();
  final controllerConfirmPassword = TextEditingController();
  final controllerName = TextEditingController();
  final controllerPhone = TextEditingController();

  String? messageErrorEmail;
  String? messageErrorPass;
  String? messageErrorConfirmPassword;
  String? messageErrorName;
  String? messageErrorPhone;

  @override
  void onInit() {}

  Future<void> signup(Function onSuccess) async {
    if (controllerEmail.text.toString().isEmpty ||
        controllerConfirmPassword.text.toString().isEmpty ||
        controllerName.text.toString().isEmpty ||
        controllerPhone.text.toString().isEmpty ||
        controllerPassword.text.toString().isEmpty) {
      onChangedEmail(controllerEmail.text);
      onChangedPass(controllerPassword.text);
      onChangedConfirmPass(controllerConfirmPassword.text);
      onChangedName(controllerName.text);
      onChangedPhone(controllerPhone.text);
      return;
    }

    if (messageErrorPass != null || messageErrorEmail != null || messageErrorPhone != null || messageErrorName != null || messageErrorConfirmPassword != null) {
      return;
    }

    showLoading();
    try {
      final body = SignupBody()
        ..email = controllerEmail.text.toString()
        ..password = controllerPassword.text.toString()
        ..fullName = controllerName.text.toString()
        ..phone = int.parse(controllerPhone.text.toString());
      final response = await api.authServices.signupAccount(body);
      print(response.data?.token ?? "");
      if (response.success ?? false) {
        prefs.accessToken = response.data?.token ?? "";
        hideLoading();
        onSuccess.call();
      } else {
        showSuccess(response.errorMessage?.message ?? "");
      }
    } on DioException catch (e) {
      print(e.response?.data['error_message']["message"]?.toString());
      showError(e.response?.data['error_message']["message"]!.toString() ?? "Please check the connection again.");
    }
  }

  void onChangedEmail(String? value) {
    print(value);
    messageErrorEmail = validateEmail(value);
    notifyListeners();
  }

  void onChangedName(String value) {
    print(value);
    messageErrorName = validateName(value);
    notifyListeners();
  }

  void onChangedPhone(String value) {
    print(value);
    messageErrorPhone = validateMobile(value);
    notifyListeners();
  }

  void onChangedPass(String value) {
    print(value);
    messageErrorPass = validateOnPassword(value);
    notifyListeners();
  }

  void onChangedConfirmPass(String value) {
    print(value);
    messageErrorConfirmPassword = validatePassword(value);
    // messageErrorPass = validatePassword(value);
    notifyListeners();
  }

  String? validatePassword(String value) {
    if (value.isEmpty) {
      return "Please enter your password";
    }
    if (!(value.length > 5) && value.isNotEmpty) {
      return "Must include at least 5 characters";
    }

    if (controllerPassword.text.toString() != controllerConfirmPassword.text.toString()) {
      return "The passwords do not match.";
    }
    return null;
  }

  String? validateOnPassword(String value) {
    if (value.isEmpty) {
      return "Please enter your password";
    }
    if (!(value.length > 5) && value.isNotEmpty) {
      return "Must include at least 5 characters";
    }
    return null;
  }

  String? validateName(String value) {
    if (value.isEmpty) {
      return 'Please enter your name';
    }
    return null;
  }

  String? validateMobile(String value) {
    String patttern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
    RegExp regExp = RegExp(patttern);
    if (value.isEmpty) {
      return 'Please enter your phone number';
    } else if (!regExp.hasMatch(value)) {
      return 'Please enter a valid phone number';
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
