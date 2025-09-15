import 'package:makcha/base/base_page.dart';
import 'package:flutter/material.dart';

import '../../../base/di/locator.dart';
import '../../../remote/local/shared_prefs.dart';
import 'home_viewmodel.dart';
import 'widget/home_widget.dart';
import 'widget/non_home_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with MixinBasePage<HomeVM>, AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return builder(
      () => locator<SharedPrefs>().accessToken?.isEmpty ?? true
          ? const NonLoginHomeWidget()
          : HomeWidget(
              listData: provider.listData,
              provider: provider,
              records: provider.records,
            ),
    );
  }

  @override
  HomeVM create() {
    return HomeVM();
  }

  @override
  void initialise(BuildContext context) {}

  @override
  bool get wantKeepAlive => true;
}
