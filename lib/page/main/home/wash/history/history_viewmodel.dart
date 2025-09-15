import 'package:makcha/base/base_viewmodel.dart';
import 'package:makcha/utils/language_common.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../models/history_model.dart';
import '../../../main_viewmodel.dart';

class HistoryVM extends BaseViewModel {
  final controllerName = TextEditingController();
  ScrollController scrollController = ScrollController();
  bool isLoading = false;
  List<String> listFilter = [];
  List<HistoryModel> records = [];
  String? type;
  int _limit = 10;
  int page = 1;

  int get count => records.length;

  @override
  void onInit() {
    listFilter.add("Instant car wash");
    listFilter.add("Scheduled car wash");
    myRequestHistory(loading: true);
    notifyListeners();

    messageController.stream.listen((event) {
      myRequestHistory(loading: false);
    });
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
      loadMore();
    }
  }

  void updateName(String value) {
    controllerName.text = value;
    if (value.isNotEmpty) {
      type = controllerName.text == "Instant car wash" ? "instant" : "schedule";
    } else {
      type = null;
      controllerName.text == "Clear filter";
    }
    page = 1;
    myRequestHistory(loading: true);
    notifyListeners();
  }

  Future<void> refresh() async {
    await Future.delayed(const Duration(seconds: 0, milliseconds: 100));
    page = 1;
    myRequestHistory(loading: false);
  }

  Future<void> loadMore() async {
    if (!isLoading) {
      isLoading = true;
      notifyListeners();
      print("onLoadMore");
      await Future.delayed(const Duration(seconds: 0, milliseconds: 100));
      page++;
      await myRequestHistory(loading: false, loadmore: true);
    }
  }

  Future<void> myRequestHistory({bool loading = true, bool loadmore = false}) async {
    try {
      if (loading) {
        showLoading();
      }
      final response = await api.dchaServices.getMyRequest(_limit, page, type);

      if (!loadmore) {
        records.clear();
      }
      records.addAll(response.data?.records ?? []);
      isLoading = false;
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

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}
