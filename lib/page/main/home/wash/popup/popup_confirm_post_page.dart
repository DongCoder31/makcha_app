import 'package:makcha/resources/app_color.dart';
import 'package:flutter/material.dart';

import '../../../../../components/custom_button.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../utils/styles.dart';

class PopupPostDataPage extends StatefulWidget {
  final Function approve;

  const PopupPostDataPage({super.key, required this.approve});

  static Future<void> showPopModelDialog(parentContext, Function approve) {
    return showDialog(
      barrierDismissible: true,
      context: parentContext,
      builder: (context) {
        return PopupPostDataPage(
          approve: approve,
        );
      },
    );
  }

  @override
  State<PopupPostDataPage> createState() => _PopupModelPageState();
}

class _PopupModelPageState extends State<PopupPostDataPage> {
  String data = "";

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
        backgroundColor: Colors.transparent,
        child: SizedBox(
          height: 170,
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
                        "Reservation completed. \n Please check!",
                        style: Styles.n14.copyWith(fontWeight: FontWeight.w700, color: AppColor.h444444, letterSpacing: 2, wordSpacing: 2),
                        textAlign: TextAlign.center,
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
                                  "Home",
                                  style: Styles.n14.copyWith(
                                    fontWeight: FontWeight.w700,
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
                                widget.approve.call();
                              },
                              child: Container(
                                height: 44,
                                width: double.infinity,
                                decoration: const BoxDecoration(
                                  color: Color.fromRGBO(255, 114, 117, 1),
                                  borderRadius: BorderRadius.only(
                                    bottomRight: Radius.circular(5),
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "Confirm",
                                  style: Styles.n14.copyWith(
                                    fontWeight: FontWeight.w700,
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
              Positioned(top: 0, right: 0, left: 0, child: Assets.icons.icConfirm.svg())
            ],
          ),
        ));
  }
}
