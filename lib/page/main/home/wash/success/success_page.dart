import 'package:makcha/components/custom_button.dart';
import 'package:makcha/gen/assets.gen.dart';
import 'package:makcha/page/main/main_page.dart';
import 'package:flutter/material.dart';

import '../../../../../resources/app_color.dart';
import '../../../../../utils/styles.dart';

class SuccessWashPage extends StatefulWidget {
  const SuccessWashPage({super.key});

  @override
  State<SuccessWashPage> createState() => _SuccessSignupPageState();
}

class _SuccessSignupPageState extends State<SuccessWashPage> {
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
              "Car wash service has been requested.",
              textAlign: TextAlign.center,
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
                text: "Home",
                colorText: AppColor.hFFFFFF,
                backgroundColors: Color.fromRGBO(255, 114, 117, 1),
                colorBorder: Color.fromRGBO(255, 114, 117, 1),
              ),
            )
          ],
        ),
      ),
    );
  }
}
