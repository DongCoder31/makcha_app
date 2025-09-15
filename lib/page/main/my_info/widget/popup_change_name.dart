import 'package:makcha/page/login/login_page.dart';
import 'package:flutter/material.dart';

import '../../../../components/custome_textfield_widget.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/l10n.dart';
import '../../../../resources/app_color.dart';
import '../../../../utils/styles.dart';
import '../my_info_viewmodel.dart';

class PopupChangeName extends StatefulWidget {
  final MyInfoVM provider;
  final String name;

  const PopupChangeName({super.key, required this.provider, required this.name});

  static Future<void> showPopModelDialog(parentContext, MyInfoVM provider, String name) {
    return showDialog(
      barrierDismissible: false,
      context: parentContext,
      builder: (context) {
        return Material(
          type: MaterialType.transparency,
          child: PopupChangeName(provider: provider, name: name),
        );
      },
    );
  }

  @override
  State<PopupChangeName> createState() => _PopupChangePasswordState();
}

class _PopupChangePasswordState extends State<PopupChangeName> {
  String? messageError;
  final controllerName = TextEditingController();

  @override
  void initState() {
    super.initState();
    controllerName.text = widget.name;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
        insetPadding: const EdgeInsets.all(10),
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            Container(
                padding: const EdgeInsets.only(top: 50),
                margin: const EdgeInsets.only(top: 20),
                alignment: Alignment.center,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height / 3,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(width: 0.0, color: Colors.white),
                  borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Name",
                      textAlign: TextAlign.start,
                      style: Styles.n16.copyWith(
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Inter',
                        color: AppColor.h444444,
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomTextField(
                        errorText: messageError,
                        hint: S.of(context).txt_please_enter,
                        controller: controllerName,
                        obscureText: false,
                        onChanged: (value) {
                          onChangedName(value);
                        }),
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
                              if (messageError == null) {
                                widget.provider.changeProfile(controllerName.text, () {
                                  Navigator.pop(context);
                                });
                              }
                            },
                            child: Container(
                              height: 44,
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(
                                color: AppColor.h005FC7,
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(5),
                                ),
                              ),
                              child: Text(
                                "Agree",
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
            Positioned(top: 0, right: 0, left: 0, child: Assets.icons.icChangePass.svg())
          ],
        ));
  }

  void onChangedName(String value) {
    messageError = validateName(value);
    setState(() {});
  }

  String? validateName(String value) {
    if (value.isEmpty) {
      return "Please enter your name.";
    }
    return null;
  }
}
