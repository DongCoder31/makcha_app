import 'package:makcha/page/login/login_page.dart';
import 'package:flutter/material.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../resources/app_color.dart';
import '../../../../utils/styles.dart';

class PopupLogin extends StatefulWidget {
  final Function onApprove;

  const PopupLogin({super.key, required this.onApprove});

  static Future<void> showPopModelDialog(parentContext, Function onApprove) {
    return showDialog(
      barrierDismissible: false,
      context: parentContext,
      builder: (context) {
        return PopupLogin(
          onApprove: onApprove,
        );
      },
    );
  }

  @override
  State<PopupLogin> createState() => _PopupLoginState();
}

class _PopupLoginState extends State<PopupLogin> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
        backgroundColor: Colors.transparent,
        child: SizedBox(
          height: 200,
          child: Stack(
            children: [
              Container(
                  padding: const EdgeInsets.only(top: 50),
                  margin: const EdgeInsets.only(top: 20),
                  alignment: Alignment.center,
                  height: 165,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(width: 0.0, color: Colors.white),
                    borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                      const SizedBox(
                        height: 8,
                      ),
                      Text(
                        "To make a car wash reservation ",
                        style: Styles.n16.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColor.h444444,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Text(
                        "Please log in!!!",
                        style: Styles.n14.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColor.h444444,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: InkResponse(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Container(
                                height: 44,
                                width: double.infinity,
                                decoration: const BoxDecoration(
                                  color: AppColor.hE0E0E0,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(5),
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "Cancel",
                                  style: Styles.n14.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppColor.h444444,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: InkResponse(
                              onTap: () {
                                Navigator.pop(context);
                                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LoginPage()));
                              },
                              child: Container(
                                height: 44,
                                width: double.infinity,
                                decoration: const BoxDecoration(
                                  color: AppColor.h005FC7,
                                  borderRadius: BorderRadius.only(
                                    bottomRight: Radius.circular(5),
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "Log in",
                                  style: Styles.n14.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: AppColor.hFFFFFF,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    ]),
                  )),
              Positioned(top: 0, right: 0, left: 0, child: Assets.icons.icLogout.svg())
            ],
          ),
        ));
  }
}
