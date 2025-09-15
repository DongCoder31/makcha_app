import 'package:makcha/base/base_page.dart';
import 'package:makcha/gen/assets.gen.dart';
import 'package:makcha/generated/l10n.dart';
import 'package:makcha/page/main/alert/alert_page.dart';
import 'package:makcha/page/main/home/home_page.dart';
import 'package:makcha/page/main/my_info/my_info_page.dart';
import 'package:makcha/resources/app_color.dart';
import 'package:flutter/material.dart';

import 'main_viewmodel.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with AutomaticKeepAliveClientMixin, TickerProviderStateMixin, MixinBasePage<MainTwoVM> {
  late TabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return builder(() => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          child: DefaultTabController(
            length: 3,
            child: Stack(
              children: [
                Assets.images.imgBackground.image(width: double.infinity, height: double.infinity, fit: BoxFit.fill, color: Colors.green),
                Scaffold(
                  backgroundColor: Colors.transparent,
                  body: Column(
                    children: [
                      Expanded(
                        child: TabBarView(
                          controller: _controller,
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: const [AlertPage(), HomePage(), MyInfoPage()],
                        ),
                      ),
                      Container(
                        color: Colors.white,
                        height: 1.5,
                        width: MediaQuery.of(context).size.width,
                      ),
                      Container(
                        color: AppColor.h29B014,
                        child: TabBar(
                          controller: _controller,
                          onTap: (index) {
                            // _pageViewController.animateToPage(
                            //     index, duration: const Duration(milliseconds: 500),
                            //     curve: Curves.ease);
                          },
                          isScrollable: false,
                          indicatorWeight: 3,
                          unselectedLabelColor: Colors.white,
                          indicatorColor: Colors.white,
                          indicatorSize: TabBarIndicatorSize.tab,
                          labelPadding: const EdgeInsets.all(10),
                          labelStyle: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                          tabs: [
                            Tab(child: Text(S.of(context).txt_alarm)),
                            Tab(child: Text(S.of(context).txt_my_car)),
                            Tab(child: Text(S.of(context).txt_my_info)),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ));
  }

  @override
  bool get wantKeepAlive => true;

  @override
  MainTwoVM create() {
    return MainTwoVM();
  }

  @override
  void initialise(BuildContext context) {
    _controller.animateTo(1, duration: const Duration(milliseconds: 500), curve: Curves.ease);
  }
}
