import 'package:makcha/base/base_viewmodel.dart';
import 'package:makcha/utils/language_common.dart';
import 'package:dio/dio.dart';

import '../../../models/car_model.dart';
import '../../../models/history_model.dart';
import '../main_viewmodel.dart';

class HomeVM extends BaseViewModel {
  List<CarModel> listData = [];
  List<HistoryModel> records = [];
  CarModel? selectedCarModel;

  @override
  void onInit() {
    if (prefs.accessToken?.isNotEmpty ?? false) {
      getDataCar();
    }
    myRequestHistory(loading: false);

    messageController.stream.listen((event) {
      myRequestHistory(loading: false);
    });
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

  Future<void> deleteCar(String id) async {
    try {
      final response = await api.authServices.deleteCar(id);
      getDataCar();
      notifyListeners();
    } on DioException catch (e) {
      print(e.message);
      print(e.response?.data['error_message']["message"]?.toString());
      showError(e.response?.data['error_message']["message"]!.toString() ?? LanguageCommon.network);
    }
  }

  Future<void> myRequestHistory({bool loading = true}) async {
    try {
      if (loading) {
        showLoading();
      }
      final response = await api.dchaServices.getMyRequest(5, null, null);
      records.clear();
      records.addAll(response.data?.records ?? []);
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

  Future<void> pullRefresh() async {
    getDataCar();
    myRequestHistory();
  }
}
