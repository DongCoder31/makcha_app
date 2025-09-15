import 'package:makcha/resources/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../../../../models/history_model.dart';

enum WashStatus { waiting_accepted, accepted, cancelled, completed, pending, processing }

enum WashType { schedule, instant }

class ItemHistoryWidget extends StatelessWidget {
  final ValueChanged<HistoryModel> onTap;
  final HistoryModel model;

  const ItemHistoryWidget({super.key, required this.onTap, required this.model});

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: () {
        onTap.call(model);
      },
      child: Card(
        elevation: 2,
        color: AppColor.hEFEFEF,
        child: SizedBox(
          height: 60,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${model.date} | ${model.car?.model?.brand ?? "----"} | ${model.car?.licenseNumber ?? "-----"} ",
                      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.only(top: 4, bottom: 4, left: 8, right: 8),
                          decoration: BoxDecoration(
                            border: Border.all(color: model.type == "instant" ? const Color.fromRGBO(255, 114, 117, 1) :const Color.fromRGBO(255, 114, 117, 1), width: 1.0, style: BorderStyle.solid),
                            borderRadius: BorderRadius.circular(5),
                            color: model.type == "instant" ? const Color.fromRGBO(255, 114, 117, 1) : AppColor.h29B014,
                          ),
                          child: Text(
                            model.type == "instant" ? "Instant" : "Scheduled",
                            style: const TextStyle(fontSize: 10, color: AppColor.hFFFFFF, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                          ),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: model.status == WashStatus.processing.name
                                    ? AppColor.hA235F6
                                    : model.status == WashStatus.pending.name
                                        ? AppColor.h1BD164
                                        : model.status == WashStatus.accepted.name
                                            ? AppColor.h75B2F5
                                            : model.status == WashStatus.cancelled.name
                                                ? AppColor.h9A9A9A
                                                : model.status == WashStatus.waiting_accepted.name
                                                    ? AppColor.h2C1F19
                                                    : AppColor.hFFCB46,
                                width: 1.0,
                                style: BorderStyle.solid),
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.white,
                          ),
                          child: Padding(
                              padding: const EdgeInsets.only(top: 4, bottom: 4, left: 8, right: 8),
                              child: Text(
                                model.status == WashStatus.processing.name
                                    ? "In progress"
                                    : model.status == WashStatus.pending.name
                                        ? "Waiting"
                                        : model.status == WashStatus.accepted.name
                                            ? 'Approval'
                                            : model.status == WashStatus.cancelled.name
                                                ? "Cancel"
                                                : model.status == WashStatus.waiting_accepted.name
                                                    ? "Pending approval"
                                                    : "Completed",
                                style: TextStyle(
                                    fontSize: 10,
                                    color: model.status == WashStatus.processing.name
                                        ? AppColor.hA235F6
                                        : model.status == WashStatus.pending.name
                                            ? AppColor.h1BD164
                                            : model.status == WashStatus.accepted.name
                                                ? AppColor.h005FC7
                                                : model.status == WashStatus.cancelled.name
                                                    ? AppColor.h9A9A9A
                                                    : model.status == WashStatus.waiting_accepted.name
                                                        ? AppColor.h2C1F19
                                                        : AppColor.hFFCB46,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Inter"),
                              )),
                        )
                      ],
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 20.0,
                      backgroundImage: NetworkImage(
                          (model.user?.avatar ?? "").isEmpty ? 'https://benthanhford.com.vn/gw-content/images/explorermobilebanner-XhigH.png' : model.user?.avatar ?? ""),
                      backgroundColor: Colors.transparent,
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 5,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            model.employee?.user?.name ?? "---",
                            maxLines: 1,
                            style: const TextStyle(fontSize: 10, color: AppColor.h444444, overflow: TextOverflow.ellipsis, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                          ),
                          RatingBar.builder(
                            initialRating: model.employee?.rank ?? 5,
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
                        ],
                      ),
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
