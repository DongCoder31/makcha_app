import 'package:makcha/base/base_page.dart';
import 'package:makcha/generated/l10n.dart';
import 'package:makcha/page/login/login_viewmodel.dart';
import 'package:makcha/page/web_view/web_view_screen.dart';
import 'package:flutter/material.dart';

import '../../components/custom_button.dart';
import '../../components/custome_textfield_widget.dart';
import '../../gen/assets.gen.dart';
import '../../resources/app_color.dart';
import '../../utils/styles.dart';
import '../main/main_page.dart';
import '../signup/signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with MixinBasePage<LoginVM> {
  @override
  Widget build(BuildContext context) {
    return builder(() => Scaffold(
          backgroundColor: AppColor.hFFFFFF,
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
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).padding.top + 30,
                  ),
                  Text(
                    'Makcha',
                    style: Styles.n18.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 34,
                      color: AppColor.h000000,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0).copyWith(left: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.of(context).txt_login,
                          style: Styles.n17.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColor.h000000,
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        Text(
                          S.of(context).txt_please_login,
                          style: Styles.n16.copyWith(
                            fontWeight: FontWeight.w300,
                            color: AppColor.h000000,
                          ),
                        ),
                        const SizedBox(
                          height: 12,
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
                            hint: S.of(context).txt_please_enter,
                            controller: provider.controllerEmail,
                            inputType: TextInputType.emailAddress,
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
                          height: 8,
                        ),
                        CustomTextField(
                            errorText: provider.messageErrorPass,
                            hint: S.of(context).txt_please_enter,
                            controller: provider.controllerPassword,
                            obscureText: true,
                            onChanged: (value) {
                              provider.onChangedPass(value);
                            }),
                        const SizedBox(
                          height: 20,
                        ),
                        CustomButton(
                          colorBorder: const Color.fromRGBO(255, 63, 111, 1),
                          text: S.of(context).txt_login,
                          onPressed: () {
                            provider.login(() {
                              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const MainPage()), (Route<dynamic> route) => false);
                            });
                          },
                          colorText: const Color.fromRGBO(255, 63, 111, 1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          S.of(context).txt_would_you_like_member,
                          style: Styles.n14v4.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColor.h444444,
                          ),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        InkResponse(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: ((context) => const SignUpPage())));
                          },
                          child: Text(
                            S.of(context).txt_join_membership,
                            style: Styles.n14.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColor.h444444,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const WebViewScreen(
                            initialUrl: 'https://sites.google.com/view/makcha-app/trang-ch%E1%BB%A7',
                            titlePage: '',
                            linkHome: '',
                            linkLogin: '',
                            isShowPopup: false,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 0.5),
                      child: RichText(
                        text: TextSpan(
                          text: 'Signing in means you agree to my policy',
                          style: Styles.n14v4.copyWith(
                            color: Colors.black,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  @override
  LoginVM create() {
    return LoginVM();
  }

  @override
  void initialise(BuildContext context) {}
}
