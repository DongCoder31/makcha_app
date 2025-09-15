import 'package:makcha/components/custom_button.dart';
import 'package:makcha/gen/assets.gen.dart';
import 'package:makcha/page/main/main_page.dart';
import 'package:flutter/material.dart';

import '../../../resources/app_color.dart';
import '../../../utils/styles.dart';

class SuccessSignupPage extends StatefulWidget {
  const SuccessSignupPage({super.key});

  @override
  State<SuccessSignupPage> createState() => _SuccessSignupPageState();
}

class _SuccessSignupPageState extends State<SuccessSignupPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              height: 150,
            ),
            Text(
              "Registration complete",
              style: Styles.n24.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColor.h444444,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              "You have successfully signed up!",
              style: Styles.n20.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColor.h444444,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Assets.images.imgSignupScc.image(),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: CustomButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const MainPage()), (route) => false);
                },
                text: "Get started",
                colorText: AppColor.hFFFFFF,
                backgroundColors: AppColor.h005FC7,
              ),
            )
          ],
        ),
      ),
    );
  }
}
