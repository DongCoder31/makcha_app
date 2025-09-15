import 'package:makcha/page/login/login_page.dart';
import 'package:flutter/material.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../generated/l10n.dart';
import '../../../../resources/app_color.dart';
import '../../../../utils/styles.dart';

class PopupLogout extends StatefulWidget {
  final Function onApprove;

  const PopupLogout({super.key, required this.onApprove});

  static Future<void> showPopModelDialog(parentContext, Function onApprove) {
    return showDialog(
      barrierDismissible: false,
      context: parentContext,
      builder: (context) {
        return PopupLogout(
          onApprove: onApprove,
        );
      },
    );
  }

  @override
  State<PopupLogout> createState() => _PopupLogoutState();
}

class _PopupLogoutState extends State<PopupLogout> {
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
                        "See you soon!",
                        style: Styles.n16.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColor.h444444,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Text(
                        "Do you want to log out?",
                        style: Styles.n14.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColor.h444444,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: InkResponse(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Container(
                                height: 44,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  color: AppColor.hE0E0E0,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(5),
                                  ),
                                ),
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
                                widget.onApprove.call();
                              },
                              child: Container(
                                height: 44,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  color: AppColor.h29B014,
                                  borderRadius: BorderRadius.only(
                                    bottomRight: Radius.circular(5),
                                  ),
                                ),
                                child: Text(
                                  "Log out",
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
