import 'package:makcha/base/base_page.dart';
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
          backgroundColor: const Color.fromRGBO(255, 63, 111, 1),
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromRGBO(255, 138, 120, 1),
                  Color.fromRGBO(255, 114, 117, 1),
                  Color.fromRGBO(255, 63, 111, 1),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            padding: const EdgeInsets.all(12.0),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).padding.top + 30,
                    ),
                    Center(
                      child: Text(
                        'Makcha',
                        style: Styles.n18.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 34,
                          color: AppColor.h000000,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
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
                      height: 20,
                    ),
                    CustomButton(
                      text: 'Register',
                      colorBorder: const Color.fromRGBO(255, 63, 111, 1),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {}
                        provider.signup(() {
                          Navigator.of(context).push(MaterialPageRoute(builder: ((context) => const SuccessSignupPage())));
                        });
                      },
                      colorText: const Color.fromRGBO(255, 63, 111, 1),
                    ),
                  ],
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
