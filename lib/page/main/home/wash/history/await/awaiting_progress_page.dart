import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../../../../base/base_page.dart';
import '../../../../../../components/custom_button.dart';
import '../../../../../../components/custome_textfield_widget.dart';
import '../../../../../../gen/assets.gen.dart';
import '../../../../../../models/history_model.dart';
import '../../../../../../resources/app_color.dart';
import '../widget/item_wash_history_widget.dart';
import 'awaiting_viewmodel.dart';

class AwaitingProgressPage extends StatefulWidget {
  final HistoryModel model;
  final WashType type;

  const AwaitingProgressPage({super.key, required this.type, required this.model});

  @override
  State<AwaitingProgressPage> createState() => _AwaitingProgressPageState();
}

class _AwaitingProgressPageState extends State<AwaitingProgressPage> with MixinBasePage<AwaitingVM> {
  @override
  Widget build(BuildContext context) {
    return builder(() => Scaffold(
        appBar: AppBar(
          title: widget.type.name == WashType.instant.name
              ? const Text("Please wait a moment.", style: TextStyle(fontSize: 16, color: AppColor.h444444, fontWeight: FontWeight.w700, fontFamily: "Inter"))
              : const Text("Please wait a moment", style: TextStyle(fontSize: 16, color: AppColor.h444444, fontWeight: FontWeight.w700, fontFamily: "Inter")),
          backgroundColor: AppColor.hF3F8FF,
          actions: <Widget>[
            // Padding(
            //   padding: const EdgeInsets.all(6.0),
            //   child: Assets.icons.icPhone.svg(),
            // ),
            // Padding(
            //   padding: const EdgeInsets.all(6.0),
            //   child: Assets.icons.icHome.svg(),
            // ),
          ],
        ),
        body: SafeArea(
          child: Column(children: [
            const SizedBox(
              height: 15,
            ),
            const Text(
              "The car wash request has been made.",
              style: TextStyle(fontSize: 16, color: AppColor.h444444, fontWeight: FontWeight.w700, fontFamily: "Inter"),
            ),
            const SizedBox(
              height: 12,
            ),
            Center(
              child: LoadingAnimationWidget.staggeredDotsWave(
                color: AppColor.h005FC7,
                size: 50,
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0).copyWith(right: 16, left: 16),
              child: const Text(
                "The staff is checking. Please wait a moment.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColor.h444444, fontWeight: FontWeight.w500, fontFamily: "Inter"),
              ),
            ),
            Expanded(
                child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 3), // changes position of shadow
                    ),
                  ],
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 15,
                            ),
                            const Text(
                              "Instant car wash",
                              style: TextStyle(fontSize: 16, color: AppColor.h444444, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            const Text(
                              "105 Namsan Park Road, Yongsan-gu, Seoul, South Korea",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 14, color: AppColor.h444444, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Container(
                              decoration: BoxDecoration(color: AppColor.hEFEFEF, borderRadius: BorderRadius.circular(5.0), border: Border.all(color: AppColor.hEFEFEF, width: 2)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Flexible(
                                    flex: 1,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 12),
                                      child: Text(
                                        "Address",
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.hFFFFFF,
                                        borderRadius: BorderRadius.circular(5.0),
                                      ),
                                      child: CustomTextField(
                                        hint: "105, Namsan Gongwon-gil, Yongsan-gu, Seoul, South Korea",
                                        obscureText: false,
                                        onChanged: (value) {},
                                        controller: provider.controllerAddress,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Container(
                              decoration: BoxDecoration(color: AppColor.hEFEFEF, borderRadius: BorderRadius.circular(5.0), border: Border.all(color: AppColor.hEFEFEF, width: 2)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Flexible(
                                    flex: 1,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 12),
                                      child: Text(
                                        "Note",
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.hFFFFFF,
                                        borderRadius: BorderRadius.circular(5.0),
                                      ),
                                      child: CustomTextField(
                                        readOnly: true,
                                        hint: "I look forward to your kind cooperation!",
                                        obscureText: false,
                                        maxLines: 5,
                                        onChanged: (value) {},
                                        controller: provider.controllerNote,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Visibility(
                              visible: widget.model.type == "schedule",
                              child: const SizedBox(
                                height: 8,
                              ),
                            ),
                            Visibility(
                              visible: widget.model.type == "schedule",
                              child: Container(
                                decoration: BoxDecoration(color: AppColor.hEFEFEF, borderRadius: BorderRadius.circular(5.0), border: Border.all(color: AppColor.hEFEFEF, width: 2)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Flexible(
                                      flex: 1,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 12),
                                        child: Text(
                                          "Booking time",
                                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColor.hFFFFFF,
                                          borderRadius: BorderRadius.circular(5.0),
                                        ),
                                        child: CustomTextField(
                                          readOnly: true,
                                          hint: "2023.06.20 10:00am",
                                          obscureText: false,
                                          onChanged: (value) {},
                                          controller: provider.controllerTime,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Visibility(
                              visible: widget.model.type == "schedule",
                              child: const SizedBox(
                                height: 8,
                              ),
                            ),
                            Visibility(
                              visible: widget.model.type == "schedule",
                              child: Container(
                                decoration: BoxDecoration(color: AppColor.hEFEFEF, borderRadius: BorderRadius.circular(5.0), border: Border.all(color: AppColor.hEFEFEF, width: 2)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Flexible(
                                      flex: 1,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 12),
                                        child: Text(
                                          "Car wash time",
                                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColor.hFFFFFF,
                                          borderRadius: BorderRadius.circular(5.0),
                                        ),
                                        child: CustomTextField(
                                          readOnly: true,
                                          hint: "2023.06.20 10:00am",
                                          obscureText: false,
                                          onChanged: (value) {},
                                          controller: provider.controllerTimeWash,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Container(
                              decoration: BoxDecoration(color: AppColor.hEFEFEF, borderRadius: BorderRadius.circular(5.0), border: Border.all(color: AppColor.hEFEFEF, width: 2)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Flexible(
                                    flex: 1,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 12),
                                      child: Text(
                                        "Car",
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.hFFFFFF,
                                        borderRadius: BorderRadius.circular(5.0),
                                      ),
                                      child: CustomTextField(
                                        hint: "34G8073",
                                        readOnly: true,
                                        obscureText: false,
                                        onChanged: (value) {},
                                        controller: provider.controllerVehicle,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Container(
                              decoration: BoxDecoration(color: AppColor.hEFEFEF, borderRadius: BorderRadius.circular(5.0), border: Border.all(color: AppColor.hEFEFEF, width: 2)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Flexible(
                                    flex: 1,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 12),
                                      child: Text(
                                        "Payment method",
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      alignment: Alignment.centerLeft,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        color: AppColor.hFFFFFF,
                                        borderRadius: BorderRadius.circular(5.0),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Assets.icons.icTossPng.image(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Container(
                              decoration: BoxDecoration(color: AppColor.hEFEFEF, borderRadius: BorderRadius.circular(5.0), border: Border.all(color: AppColor.hEFEFEF, width: 2)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Flexible(
                                    flex: 1,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 12),
                                      child: Text(
                                        "Total amount",
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.hFFFFFF,
                                        borderRadius: BorderRadius.circular(5.0),
                                      ),
                                      child: CustomTextField(
                                        hint: "1,000",
                                        readOnly: true,
                                        obscureText: false,
                                        onChanged: (value) {},
                                        controller: provider.controllerTotal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      child: CustomButton(
                        height: 44,
                        text: 'Cancel',
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        backgroundColors: AppColor.hE0E0E0,
                        colorText: AppColor.h272727,
                        colorBorder: AppColor.hE0E0E0,
                      ),
                    ),
                  ],
                ),
              ),
            ))
          ]),
        )));
  }

  @override
  AwaitingVM create() {
    return AwaitingVM(widget.model);
  }

  @override
  void initialise(BuildContext context) {}
}
