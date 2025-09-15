import 'package:makcha/base/base_page.dart';
import 'package:makcha/gen/assets.gen.dart';
import 'package:flutter/material.dart';

import '../../components/custom_button.dart';
import '../../components/custome_textfield_widget.dart';
import '../../generated/l10n.dart';
import '../../resources/app_color.dart';
import '../../utils/styles.dart';
import 'signup_viewmodel.dart';
import 'success/success_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> with MixinBasePage<SignUpVM> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return builder(() => Scaffold(
          backgroundColor: AppColor.hFFFFFF,
          appBar: AppBar(
            backgroundColor: AppColor.hFFFFFF,
          ),
          body: Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Assets.icons.logo.image(width: 100, height: 100),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Text(
                        S.of(context).txt_join_membership,
                        style: Styles.n17.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColor.h000000,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Text(
                        S.of(context).txt_enter_membership_regis,
                        style: Styles.n16.copyWith(
                          fontWeight: FontWeight.w300,
                          color: AppColor.h000000,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Text(
                        S.of(context).txt_email,
                        style: Styles.n16.copyWith(
                          fontWeight: FontWeight.w300,
                          color: AppColor.h000000,
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      CustomTextField(
                          errorText: provider.messageErrorEmail,
                          hint: "email@gmail.com",
                          controller: provider.controllerEmail,
                          onChanged: (value) {
                            provider.onChangedEmail(value);
                          }),
                      const SizedBox(
                        height: 24,
                      ),
                      Text(
                        S.of(context).txt_password,
                        style: Styles.n16.copyWith(
                          fontWeight: FontWeight.w300,
                          color: AppColor.h000000,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomTextField(
                        errorText: provider.messageErrorPass,
                        hint: S.of(context).txt_please_enter,
                        obscureText: true,
                        onChanged: (value) {
                          provider.onChangedPass(value);
                        },
                        controller: provider.controllerPassword,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        S.of(context).txt_verfi_password,
                        style: Styles.n16.copyWith(
                          fontWeight: FontWeight.w300,
                          color: AppColor.h000000,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomTextField(
                        errorText: provider.messageErrorConfirmPassword,
                        hint: S.current.txt_please_enter,
                        obscureText: true,
                        onChanged: (value) {
                          provider.onChangedConfirmPass(value);
                        },
                        controller: provider.controllerConfirmPassword,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        S.of(context).txt_name,
                        style: Styles.n16.copyWith(
                          fontWeight: FontWeight.w300,
                          color: AppColor.h000000,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomTextField(
                        errorText: provider.messageErrorName,
                        hint: S.current.txt_please_enter,
                        onChanged: (value) {
                          provider.onChangedName(value);
                        },
                        controller: provider.controllerName,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        S.of(context).txt_phone_number,
                        style: Styles.n16.copyWith(
                          fontWeight: FontWeight.w300,
                          color: AppColor.h000000,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: Colors.white, border: Border.all(color: AppColor.hEFEFEF, width: 1)),
                            child: Center(
                                child: Text(
                              "+82",
                              style: Styles.n16.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColor.h005FC7,
                              ),
                            )),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                            child: CustomTextField(
                              errorText: provider.messageErrorPhone,
                              hint: S.current.txt_please_enter,
                              onChanged: (value) {
                                provider.onChangedPhone(value);
                              },
                              controller: provider.controllerPhone,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Visibility(
                        visible: false,
                        child: Row(
                          children: [
                            Text(
                              S.of(context).txt_certificate_number,
                              style: Styles.n16.copyWith(
                                fontWeight: FontWeight.w300,
                                color: AppColor.h000000,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Expanded(
                              flex: 2,
                              child: CustomTextField(
                                hint: S.current.txt_please_enter,
                                onChanged: (value) {},
                                controller: provider.controllerPassword,
                              ),
                            ),
                            CustomButton(
                              width: 99,
                              height: 44,
                              borderRadius: 5,
                              text: S.of(context).txt_send_auth,
                              onPressed: () {},
                              fontTextSize: 14,
                              colorText: AppColor.hFFFFFF,
                              backgroundColors: AppColor.h005FC7,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Checkbox(
                              splashRadius: 16,
                              checkColor: Colors.black,
                              activeColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              side: MaterialStateBorderSide.resolveWith((states) => const BorderSide(width: 1.0, color: AppColor.hE0E0E0)),
                              value: true,
                              onChanged: (value) {}),
                          Text(
                            S.of(context).txt_agreement,
                            style: Styles.n14.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColor.h000000,
                            ),
                          ),
                        ],
                      ),
                      const Divider(
                        height: 1,
                        color: AppColor.hEFEFEF,
                      ),
                      Row(
                        children: [
                          Checkbox(
                              splashRadius: 16,
                              checkColor: Colors.black,
                              activeColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              side: MaterialStateBorderSide.resolveWith((states) => const BorderSide(width: 1.0, color: AppColor.hE0E0E0)),
                              value: true,
                              onChanged: (value) {}),
                          Text(
                            S.of(context).txt_agree_to_the_service,
                            style: Styles.n14.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColor.h000000,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox(
                              splashRadius: 16,
                              checkColor: Colors.black,
                              activeColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              side: MaterialStateBorderSide.resolveWith((states) => const BorderSide(width: 1.0, color: AppColor.hE0E0E0)),
                              value: true,
                              onChanged: (value) {}),
                          Text(
                            S.of(context).txt_receive_email_of_SMS,
                            style: Styles.n14.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColor.h000000,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      CustomButton(
                        text: 'Register',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {}
                          provider.signup(() {
                            Navigator.of(context).push(MaterialPageRoute(builder: ((context) => const SuccessSignupPage())));
                          });
                        },
                        colorText: AppColor.h005FC7,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ));
  }

  @override
  SignUpVM create() {
    return SignUpVM();
  }

  @override
  void initialise(BuildContext context) {}
}
