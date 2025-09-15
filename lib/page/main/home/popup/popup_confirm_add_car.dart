import 'package:flutter/material.dart';

import '../../../../resources/app_color.dart';
import '../../../../utils/styles.dart';

class PopupConfirmAddCar extends StatefulWidget {
  final Function onApprove;

  const PopupConfirmAddCar({super.key, required this.onApprove});

  static Future<void> showPopModelDialog(parentContext, Function onApprove) {
    return showDialog(
      barrierDismissible: false,
      context: parentContext,
      builder: (context) {
        return PopupConfirmAddCar(
          onApprove: onApprove,
        );
      },
    );
  }

  @override
  State<PopupConfirmAddCar> createState() => _PopupLoginState();
}

class _PopupLoginState extends State<PopupConfirmAddCar> {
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
                        "No car found. Please add one.",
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
                                widget.onApprove.call();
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
                                  "Create",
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
            ],
          ),
        ));
  }
}
