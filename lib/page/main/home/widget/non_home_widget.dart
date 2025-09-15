import 'package:flutter/material.dart';

import '../../../../../base/di/locator.dart';
import '../../../../../components/custom_button_child_widget.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../remote/local/shared_prefs.dart';
import '../../../../../resources/app_color.dart';
import '../../../../../utils/styles.dart';
import '../../../signup/signup_page.dart';
import '../popup/popup_login.dart';
import '../wash/order_wash_page.dart';

class NonLoginHomeWidget extends StatefulWidget {
  const NonLoginHomeWidget({super.key});

  @override
  State<NonLoginHomeWidget> createState() => _NonLoginHomeWidgetState();
}

class _NonLoginHomeWidgetState extends State<NonLoginHomeWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 20),
                child: Text(
                  "Car wash process",
                  textAlign: TextAlign.left,
                  style: Styles.n24.copyWith(fontWeight: FontWeight.w600, color: AppColor.hFFFFFF, overflow: TextOverflow.ellipsis),
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  "Car wash before work the day after snow ",
                  textAlign: TextAlign.left,
                  style: Styles.n16.copyWith(fontWeight: FontWeight.w600, color: AppColor.hF3F8FF, overflow: TextOverflow.ellipsis),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 50),
                child: Text(
                  "Log in now",
                  textAlign: TextAlign.left,
                  style: Styles.n16.copyWith(fontWeight: FontWeight.w600, color: AppColor.hFDD956, overflow: TextOverflow.ellipsis),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5))),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 20,
                        ),
                        Assets.images.imgAds.image(),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: CustomButtonChildWidget(
                            backgroundColors: AppColor.h005FC7,
                            height: 44,
                            border: Border.all(color: AppColor.h005FC7, width: 2),
                            onPressed: () {
                              if (locator<SharedPrefs>().accessToken?.isEmpty ?? true) {
                                PopupLogin.showPopModelDialog(context, () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => const OrderWashPage(
                                                type: TYPEPAGE.Instant,
                                              )));
                                });
                              } else {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const OrderWashPage(
                                              type: TYPEPAGE.Instant,
                                            )));
                              }
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Assets.icons.icP.svg(),
                                const SizedBox(
                                  width: 10,
                                ),
                                const Text(
                                  "Instant car wash",
                                  style: TextStyle(color: AppColor.hFFFFFF, fontSize: 16, fontWeight: FontWeight.w700),
                                )
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: CustomButtonChildWidget(
                            height: 44,
                            backgroundColors: AppColor.hFFCB46,
                            onPressed: () {
                              if (locator<SharedPrefs>().accessToken?.isEmpty ?? true) {
                                PopupLogin.showPopModelDialog(context, () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => const OrderWashPage(
                                                type: TYPEPAGE.Schedule,
                                              )));
                                });
                              } else {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const OrderWashPage(
                                              type: TYPEPAGE.Schedule,
                                            )));
                              }
                            },
                            border: Border.all(color: AppColor.hFFCB46, width: 2),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Assets.icons.icClock.svg(),
                                const SizedBox(
                                  width: 10,
                                ),
                                const Text(
                                  "Scheduled car wash",
                                  style: TextStyle(color: AppColor.h000000, fontSize: 16, fontWeight: FontWeight.w700),
                                )
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        Container(
                          height: 229,
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Stack(
                            children: [
                              Assets.images.imgBanner.image(fit: BoxFit.fill, height: double.infinity),
                              Positioned.fill(
                                  child: Align(
                                alignment: Alignment.center,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      "Get a 10% discount coupon upon signing up",
                                      style: TextStyle(color: AppColor.hFFFFFF, fontSize: 14, fontWeight: FontWeight.w700),
                                    ),
                                    const Text(
                                      "Would you like to become a member?",
                                      style: TextStyle(color: AppColor.hFFFFFF, fontSize: 10, fontWeight: FontWeight.w500),
                                    ),
                                    const SizedBox(
                                      height: 20,
                                    ),
                                    CustomButtonChildWidget(
                                        width: 184,
                                        height: 40,
                                        backgroundColors: AppColor.hFFFFFF,
                                        onPressed: () {
                                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => const SignUpPage()));
                                        },
                                        border: Border.all(color: AppColor.h9A9A9A, width: 2),
                                        child: const Text(
                                          "Register",
                                          style: TextStyle(color: AppColor.h005FC7, fontSize: 14, fontWeight: FontWeight.w700),
                                        )),
                                  ],
                                ),
                              ))
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 50,
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
          Positioned(top: 60, right: 10, child: Assets.images.imgConnect.image(width: 127, height: 165))
        ],
      ),
    );
    ;
  }
}
