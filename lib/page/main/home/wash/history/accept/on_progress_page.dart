import 'package:makcha/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../../../../models/history_model.dart';
import '../../../../../../resources/app_color.dart';

class OnProgressPage extends StatefulWidget {
  final HistoryModel model;

  const OnProgressPage({super.key, required this.model});

  @override
  State<OnProgressPage> createState() => _OnProgressPageState();
}

class _OnProgressPageState extends State<OnProgressPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Car wash information"),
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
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
                      backgroundImage: NetworkImage('https://via.placeholder.com/150'),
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
                              allowHalfRating: false,
                              ignoreGestures: true,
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
                              "Level : ${widget.model.employee?.level}",
                              style: const TextStyle(fontSize: 14, color: AppColor.h444444, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 30,
                ),
                const Text(
                  "The car wash is starting",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 36, color: AppColor.h444444, fontWeight: FontWeight.w600, fontFamily: "Inter"),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Text(
                  "The car wash staff is washing your car. ",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: AppColor.h444444, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                ),
                Column(
                  children: [
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 16.0,
                        thumbColor: Colors.blueAccent,
                        overlayColor: Colors.red.withAlpha(16),
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12.0),
                        overlayShape: const RoundSliderOverlayShape(overlayRadius: 28.0),
                      ),
                      child: Slider.adaptive(
                        min: 0.0,
                        max: 100.0,
                        activeColor: AppColor.h005FC7,
                        inactiveColor: AppColor.hEFEFEF,
                        thumbColor: AppColor.h005FC7,
                        value: 30,
                        onChanged: (value) {
                          setState(() {});
                        },
                      ),
                    ),
                    const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(
                        "Start",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: AppColor.h444444, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                      ),
                      Text(
                        "Completed",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: AppColor.h444444, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                      )
                    ]),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                const Divider(
                  height: 1,
                  color: AppColor.hE0E0E0,
                ),
                const SizedBox(
                  height: 20,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Instant car wash",
                    textAlign: TextAlign.left,
                    style: TextStyle(fontSize: 16, color: AppColor.h444444, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  "Estimated completion time",
                  style: TextStyle(fontSize: 36, color: AppColor.h444444, fontWeight: FontWeight.w600, fontFamily: "Inter"),
                ),
                const Text(
                  "20 minutes",
                  textAlign: TextAlign.left,
                  style: TextStyle(fontSize: 128, color: AppColor.h005FC7, fontWeight: FontWeight.w600, fontFamily: "Inter"),
                ),
                const Divider(
                  height: 1,
                  color: AppColor.hE0E0E0,
                ),
                const SizedBox(
                  height: 40,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${widget.model.car?.licenseNumber}",
                          style: const TextStyle(fontSize: 32, color: AppColor.h444444, fontWeight: FontWeight.w600, fontFamily: "Inter"),
                        ),
                        Text(
                          "${widget.model.car?.model?.brand}",
                          style: const TextStyle(fontSize: 14, color: AppColor.h444444, fontWeight: FontWeight.w600, fontFamily: "Inter"),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          "Total amount",
                          style: TextStyle(fontSize: 14, color: AppColor.h444444, fontWeight: FontWeight.w600, fontFamily: "Inter"),
                        ),
                        Text(
                          "${widget.model.car?.model?.type?.price} 원",
                          style: const TextStyle(fontSize: 32, color: AppColor.h005FC7, fontWeight: FontWeight.w600, fontFamily: "Inter"),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
