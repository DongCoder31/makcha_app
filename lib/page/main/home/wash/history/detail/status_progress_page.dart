import 'package:makcha/base/base_page.dart';
import 'package:makcha/page/main/home/wash/history/detail/review/review_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../../../../components/custom_button.dart';
import '../../../../../../components/custom_button_child_widget.dart';
import '../../../../../../components/custome_textfield_widget.dart';
import '../../../../../../gen/assets.gen.dart';
import '../../../../../../models/history_model.dart';
import '../../../../../../resources/app_color.dart';
import '../../order_wash_page.dart';
import 'status_progress_viewmodel.dart';

enum STATUS { CompleteInstant, CompleteShuedule, CanceledInstant, CanceledShuedule }

class StatusProgressPage extends StatefulWidget {
  final HistoryModel model;

  final STATUS status;

  const StatusProgressPage({super.key, required this.status, required this.model});

  @override
  State<StatusProgressPage> createState() => _OnProgressPageState();
}

class _OnProgressPageState extends State<StatusProgressPage> with MixinBasePage<StatusProgressVM> {
  @override
  Widget build(BuildContext context) {
    return builder(() => Scaffold(
          appBar: AppBar(
            title: widget.status.name == STATUS.CompleteInstant.name
                ? const Text("Car wash information")
                : widget.status.name == STATUS.CompleteShuedule.name
                    ? const Text("Car wash information")
                    : const Text("Cancellation information"),
            backgroundColor: AppColor.hF3F8FF,
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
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
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const CircleAvatar(
                                radius: 30.0,
                                backgroundImage: NetworkImage('https://benthanhford.com.vn/gw-content/images/explorermobilebanner-XhigH.png'),
                                backgroundColor: Colors.transparent,
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.model.employee?.user?.name ?? "---",
                                    style: const TextStyle(fontSize: 16, color: AppColor.h444444, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                                  ),
                                  Row(
                                    children: [
                                      RatingBar.builder(
                                        initialRating: widget.model.employee?.rank ?? 5,
                                        minRating: 1,
                                        direction: Axis.horizontal,
                                        itemSize: 15,
                                        ignoreGestures: true,
                                        allowHalfRating: false,
                                        itemCount: 5,
                                        itemBuilder: (context, _) => const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 2,
                                          opticalSize: 3,
                                          weight: 5,
                                          grade: 5,
                                        ),
                                        onRatingUpdate: (rating) {
                                          print(rating);
                                        },
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      Text(
                                        "level ${widget.model.employee?.level ?? "---"}",
                                        style: const TextStyle(fontSize: 14, color: AppColor.h444444, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                                      ),
                                    ],
                                  )
                                ],
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          const Text(
                            "Scheduled car wash",
                            style: TextStyle(fontSize: 16, color: AppColor.h444444, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          const Text(
                            "105, Namsan Gongwon-gil, Yongsan-gu, Seoul, South Korea",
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
                                      hint: "I look forward to working with you!",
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
                  const SizedBox(
                    height: 10,
                  ),
                  widget.status.name == STATUS.CompleteInstant.name
                      ? Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: CustomButton(
                                  height: 44,
                                  text: 'Review',
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => ReviewPage(
                                                  model: widget.model,
                                                )));
                                  },
                                  backgroundColors: AppColor.hE0E0E0,
                                  colorText: AppColor.h272727,
                                  colorBorder: AppColor.hE0E0E0,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 4, bottom: 10),
                                child: CustomButtonChildWidget(
                                  height: 44,
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => OrderWashPage(type: TYPEPAGE.Instant, carModel: provider.selectedCarModel)));
                                  },
                                  backgroundColors: AppColor.h005FC7,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Assets.icons.icRefresh.svg(),
                                      const SizedBox(
                                        width: 4,
                                      ),
                                      const Text(
                                        "Rescheduling",
                                        style: TextStyle(color: AppColor.hFFFFFF, fontSize: 16, fontWeight: FontWeight.w700),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : widget.status.name == STATUS.CompleteShuedule.name
                          ? Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 4),
                                    child: CustomButton(
                                      height: 44,
                                      text: 'Review',
                                      onPressed: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => ReviewPage(
                                                      model: widget.model,
                                                    )));
                                      },
                                      backgroundColors: AppColor.hE0E0E0,
                                      colorText: AppColor.h272727,
                                      colorBorder: AppColor.hE0E0E0,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 4),
                                    child: CustomButtonChildWidget(
                                      height: 44,
                                      onPressed: () {
                                        Navigator.push(
                                            context, MaterialPageRoute(builder: (context) => OrderWashPage(type: TYPEPAGE.Schedule, carModel: provider.selectedCarModel)));
                                      },
                                      backgroundColors: AppColor.h005FC7,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Assets.icons.icRefresh.svg(),
                                          const SizedBox(
                                            width: 4,
                                          ),
                                          const Text(
                                            "Rescheduling",
                                            style: TextStyle(color: AppColor.hFFFFFF, fontSize: 16, fontWeight: FontWeight.w700),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Padding(
                              padding: const EdgeInsets.only(left: 4),
                              child: CustomButtonChildWidget(
                                height: 44,
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => OrderWashPage(
                                              type: widget.model.type == TYPEPAGE.Schedule.name ? TYPEPAGE.Schedule : TYPEPAGE.Instant, carModel: provider.selectedCarModel)));
                                },
                                backgroundColors: AppColor.h005FC7,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Assets.icons.icRefresh.svg(),
                                    const SizedBox(
                                      width: 4,
                                    ),
                                    const Text(
                                      "Rebooking",
                                      style: TextStyle(color: AppColor.hFFFFFF, fontSize: 16, fontWeight: FontWeight.w700),
                                    )
                                  ],
                                ),
                              ),
                            ),
                  const SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  @override
  StatusProgressVM create() {
    return StatusProgressVM(widget.model);
  }

  @override
  void initialise(BuildContext context) {}
}
