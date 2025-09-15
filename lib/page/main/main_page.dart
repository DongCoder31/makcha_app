import 'package:makcha/base/base_page.dart';
import 'package:makcha/gen/assets.gen.dart';
import 'package:makcha/generated/l10n.dart';
import 'package:makcha/page/main/alert/alert_page.dart';
import 'package:makcha/page/main/home/home_page.dart';
import 'package:makcha/page/main/my_info/my_info_page.dart';
import 'package:makcha/resources/app_color.dart';
import 'package:flutter/material.dart';

import 'home/wash/history/history_page.dart';
import 'main_viewmodel.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with AutomaticKeepAliveClientMixin, MixinBasePage<MainTwoVM> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const AlertPage(),
    const HistoryPage(),
    const MyInfoPage(),
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return builder(() => Stack(
          children: [
            Assets.images.imgBackground.image(
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.fill,
              color: const Color.fromRGBO(255, 114, 117, 1),
            ),
            Scaffold(
              backgroundColor: Colors.transparent,
              body: _pages[_selectedIndex],
              bottomNavigationBar: BottomNavigationBar(
                currentIndex: _selectedIndex,
                onTap: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                selectedItemColor: Colors.white,
                unselectedItemColor: Colors.white70,
                backgroundColor: const Color.fromRGBO(255, 114, 117, 1),
                type: BottomNavigationBarType.fixed,
                items: [
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.home),
                    label: S.of(context).txt_my_car,
                  ),
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.notifications),
                    label: S.of(context).txt_alarm,
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.history),
                    label: 'History',
                  ),
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.person),
                    label: S.of(context).txt_my_info,
                  ),
                ],
              ),
            ),
          ],
        ));
  }

  @override
  bool get wantKeepAlive => true;

  @override
  MainTwoVM create() => MainTwoVM();

  @override
  void initialise(BuildContext context) {
    // Nếu bạn muốn tab đầu tiên khác mặc định:
    // setState(() => _selectedIndex = 0);
  }
}
