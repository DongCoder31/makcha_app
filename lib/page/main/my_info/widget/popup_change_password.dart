import 'package:makcha/page/login/login_page.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../components/custome_textfield_widget.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/l10n.dart';
import '../../../../resources/app_color.dart';
import '../../../../utils/styles.dart';
import '../my_info_viewmodel.dart';

class PopupChangePassword extends StatefulWidget {
  final MyInfoVM provider;

  const PopupChangePassword({super.key, required this.provider});

  static Future<void> showPopModelDialog(parentContext, MyInfoVM provider) {
    return showDialog(
      barrierDismissible: false,
      context: parentContext,
      builder: (context) {
        return Material(
          type: MaterialType.transparency,
          child: PopupChangePassword(
            provider: provider,
          ),
        );
      },
    );
  }

  @override
  State<PopupChangePassword> createState() => _PopupChangePasswordState();
}

class _PopupChangePasswordState extends State<PopupChangePassword> {
  String? messageErrorPass;
  String? messageErrorNewPass;
  String? messageErrorNewConfirmPass;

  final controllerPassword = TextEditingController();
  final controllerNewPassword = TextEditingController();
  final controllerNewConfirmPassword = TextEditingController();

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
                height: MediaQuery.of(context).size.height / 2 + 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(width: 0.0, color: Colors.white),
                  borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        "Would you like to receive the password to your registered email?",
                        textAlign: TextAlign.center,
                        style: Styles.n16.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColor.h444444,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    Text(
                      "Password",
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
                        errorText: messageErrorPass,
                        hint: S.of(context).txt_please_enter,
                        controller: controllerPassword,
                        obscureText: true,
                        onChanged: (value) {
                          onChangedPass(value);
                        }),
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      "New password",
                      textAlign: TextAlign.start,
                      style: Styles.n16.copyWith(
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Inter',
                        color: AppColor.h444444,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    CustomTextField(
                        errorText: messageErrorNewPass,
                        hint: S.of(context).txt_please_enter,
                        controller: controllerNewPassword,
                        obscureText: true,
                        onChanged: (value) {
                          onChangedNewPass(value);
                        }),
                    const SizedBox(
                      height: 8,
                    ),
                    CustomTextField(
                        errorText: messageErrorNewConfirmPass,
                        hint: S.of(context).txt_please_enter,
                        controller: controllerNewConfirmPassword,
                        obscureText: true,
                        onChanged: (value) {
                          onChangedNewConfirmPass(value);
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
                              if (controllerPassword.text.isEmpty || controllerNewPassword.text.isEmpty || controllerNewConfirmPassword.text.isEmpty) {
                                return;
                              }
                              if (messageErrorNewPass == null && messageErrorPass == null && messageErrorNewConfirmPass == null) {
                                widget.provider.changePass(controllerPassword.text, controllerNewPassword.text, () {
                                  Fluttertoast.showToast(
                                      msg: "Change password the successful",
                                      toastLength: Toast.LENGTH_SHORT,
                                      gravity: ToastGravity.BOTTOM,
                                      timeInSecForIosWeb: 1,
                                      backgroundColor: AppColor.h005FC7,
                                      textColor: Colors.white,
                                      fontSize: 16.0);
                                  Navigator.pop(context);
                                });
                              }
                            },
                            child: Container(
                              height: 44,
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(
                                color: Color.fromRGBO(255, 114, 117, 1),
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(5),
                                ),
                              ),
                              child: Text(
                                "Confirm",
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

  void onChangedPass(String value) {
    print(value);
    messageErrorPass = validatePassword(value);
    setState(() {});
  }

  void onChangedNewPass(String value) {
    print(value);
    messageErrorNewPass = validateOnPassword(value);
    setState(() {});
  }

  void onChangedNewConfirmPass(String value) {
    print(value);
    messageErrorNewConfirmPass = validateNewPassword(value);
    setState(() {});
  }

  String? validateNewPassword(String value) {
    if (value.isEmpty) {
      return "Enter a password";
    }
    if (!(value.length > 5) && value.isNotEmpty) {
      return "Password should contain more than 5 characters";
    }

    if (controllerNewPassword.text.toString() != controllerNewConfirmPassword.text.toString()) {
      return "Password do not match";
    }
    return null;
  }

  String? validateOnPassword(String value) {
    if (value.isEmpty) {
      return "Enter a password";
    }
    if (!(value.length > 5) && value.isNotEmpty) {
      return "Password should contain more than 5 characters";
    }
    return null;
  }

  String? validatePassword(String value) {
    if (value.isEmpty) {
      return "Enter a password";
    }
    if (!(value.length > 5) && value.isNotEmpty) {
      return "Password should contain more than 5 characters";
    }
    return null;
  }
}
