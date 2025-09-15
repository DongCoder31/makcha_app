import 'dart:convert';
import 'dart:io';

import 'package:makcha/base/base_viewmodel.dart';
import 'package:makcha/remote/service/body/avatar_body.dart';
import 'package:makcha/remote/service/body/change_password_body.dart';
import 'package:makcha/remote/service/body/name_body.dart';
import 'package:dio/dio.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import '../../../models/user_model.dart';
import '../../../remote/service/body/file_body.dart';
import '../../../remote/service/body/signup_body.dart';
import '../../../remote/service/body/sub_body.dart';
import '../../../remote/service/response/file_response.dart';

class MyInfoVM extends BaseViewModel {
  UserModel? userModel;
  bool switchBother = false;

  @override
  void onInit() {
    if (prefs.accessToken?.isNotEmpty ?? false) {
      getProfile();
    }
  }

  Future<void> getProfile() async {
    try {
      final response = await api.authServices.getProfile();
      userModel = response.data;
      notifyListeners();
    } on DioException catch (e) {
      print(e.message);
    }
  }

  Future<void> changePass(String oldPass, String newPass, Function onSuccess) async {
    try {
      showLoading();
      final response = await api.authServices.changePass(ChangePasswordBody()
        ..password = oldPass
        ..newPassword = newPass);
      hideLoading();
      if (response.success ?? false) {
        onSuccess.call();
      } else {
        showSuccess(response.errorMessage?.message ?? "");
      }
    } on DioException catch (e) {
      hideLoading();
      print(e.response?.data['error_message']["message"]?.toString());
      showError(e.response?.data['error_message']["message"]!.toString() ?? "Please check the connection again.");
    }
  }

  Future<void> changeProfile(String name, Function onSuccess) async {
    showLoading();
    try {
      final response = await api.authServices.changeName(NameBody()..fullName = name);
      if (response.success ?? false) {
        userModel = response.data;
        notifyListeners();
        hideLoading();
        onSuccess.call();
      } else {
        showSuccess(response.errorMessage?.message ?? "");
      }
    } on DioException catch (e) {
      hideLoading();
      print(e.response?.data['error_message']["message"]?.toString());
      showError(e.response?.data['error_message']["message"]!.toString() ?? "Please check the connection again.");
    }
  }

  Future<void> uploadImage(List<XFile> listPickedImage) async {
    showLoading();
    print('========= START UPLOAD IMAGE (CLOUDINARY) ========');

    try {
      List<String> uploadedUrls = [];

      for (XFile imageFile in listPickedImage) {
        final url = Uri.parse('https://api.imgur.com/3/image');

        final request = http.MultipartRequest('POST', url)
          ..headers['Authorization'] = 'Client-ID 034d925c46bde1f'
          ..files.add(await http.MultipartFile.fromPath('image', imageFile.path));

        final response = await request.send();
        final responseData = await response.stream.bytesToString();

        if (response.statusCode == 200) {
          var jsonData = json.decode(responseData);
          if (jsonData['success'] == true && jsonData['data']['link'] != null) {
            String imageUrl = jsonData['data']['link'];
            uploadedUrls.add(imageUrl);
            Logger().i("✅ Link ảnh: $imageUrl");
          }
          Logger().i("✅ Upload thành công: $responseData");
        } else {
          Logger().e("❌ Upload thất bại: $responseData");
        }
      }

      if (uploadedUrls.isNotEmpty) {
        changeAvatarProfile(uploadedUrls.first, () {});
      }

      hideLoading();
    } catch (e) {
      Logger().e("❌ Lỗi upload: $e");
      hideLoading();
    }
  }

  Future<void> changeAvatarProfile(String avatar, Function onSuccess) async {
    try {
      final response = await api.authServices.changeAvatar(AvatarBody()..avatar = avatar);
      if (response.success ?? false) {
        userModel = response.data;
        notifyListeners();
        onSuccess.call();
      } else {
        showSuccess(response.errorMessage?.message ?? "");
      }
      notifyListeners();
    } on DioException catch (e) {
      print(e.response?.data['error_message']["message"]?.toString());
      showError(e.response?.data['error_message']["message"]!.toString() ?? "Please check the connection again.");
    }
  }

  Future<void> logout(Function onSuccess) async {
    try {
      final response = await api.authServices.unPostToken(SubBody()..token = prefs.deviceToken);
      if (response.success ?? false) {
        onSuccess.call();
      } else {
        showSuccess(response.errorMessage?.message ?? "");
      }
      notifyListeners();
    } on DioException catch (e) {
      print(e.response?.data['error_message']["message"]?.toString());
      showError(e.response?.data['error_message']["message"]!.toString() ?? "Please check the connection again.");
    }
  }

  Future<void> onChanged(bool value) async {
    switchBother = value;
    notifyListeners();
  }
}
