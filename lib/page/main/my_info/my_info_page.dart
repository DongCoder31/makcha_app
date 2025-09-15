import 'package:makcha/base/base_page.dart';
import 'package:makcha/page/login/login_page.dart';
import 'package:makcha/resources/app_color.dart';
import 'package:flutter/material.dart';

import '../../../base/di/locator.dart';
import '../../../components/custom_button_child_widget.dart';
import '../../../remote/local/shared_prefs.dart';
import 'my_info_viewmodel.dart';
import 'widget/my_infor_widget.dart';

class MyInfoPage extends StatefulWidget {
  const MyInfoPage({super.key});

  @override
  State<MyInfoPage> createState() => _MyInfoPageState();
}

class _MyInfoPageState extends State<MyInfoPage> with MixinBasePage<MyInfoVM>, AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return builder(() => Container(
          height: double.infinity,
          color: AppColor.hFFFFFF,
          child: Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height / 3,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Colors.greenAccent, Colors.green]),
                  borderRadius: BorderRadius.vertical(bottom: Radius.elliptical(MediaQuery.of(context).size.width, 120.0)),
                ),
              ),
              locator<SharedPrefs>().accessToken?.isEmpty ?? true
                  ? Positioned(
                      top: 55,
                      right: 0,
                      left: 0,
                      child: Container(
                        alignment: Alignment.center,
                        height: MediaQuery.of(context).size.height / 1.8,
                        margin: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          color: AppColor.hE0E0E0,
                        ),
                        child: CustomButtonChildWidget(
                            width: 184,
                            height: 40,
                            backgroundColors: AppColor.hFFFFFF,
                            onPressed: () {
                              Navigator.of(context).push(MaterialPageRoute(builder: (context) => const LoginPage()));
                            },
                            border: Border.all(color: AppColor.h9A9A9A, width: 2),
                            child: const Text(
                              "Register",
                              style: TextStyle(color: AppColor.h005FC7, fontSize: 14, fontWeight: FontWeight.w700),
                            )),
                      ),
                    )
                  : Positioned(
                      top: 40,
                      right: 0,
                      left: 0,
                      child: MyInfoWidget(
                        userModel: provider.userModel,
                        provider: provider,
                      )),
            ],
          ),
        ));
  }

  @override
  MyInfoVM create() {
    return MyInfoVM();
  }

  @override
  void initialise(BuildContext context) {}

  @override
  bool get wantKeepAlive => true;
}
