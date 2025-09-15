import 'package:flutter/material.dart';

import '../../../../models/history_model.dart';
import '../../../../resources/app_color.dart';
import '../wash/history/await/awaiting_progress_page.dart';
import '../wash/history/accept/on_progress_page.dart';
import '../wash/history/detail/status_progress_page.dart';
import '../wash/history/history_page.dart';
import '../wash/history/widget/item_wash_history_widget.dart';

class CarWashDetailData extends StatelessWidget {
  final List<HistoryModel> records;

  const CarWashDetailData({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "Car wash history",
                  style: TextStyle(color: AppColor.h444444, fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
              InkResponse(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const HistoryPage()));
                },
                child: const Text(
                  "See more",
                  style: TextStyle(color: AppColor.h444444, fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 8),
              shrinkWrap: true,
              itemCount: records.length,
              itemBuilder: (BuildContext context, int index) {
                return ItemHistoryWidget(
                  onTap: (HistoryModel value) {
                    value.status == WashStatus.waiting_accepted.name || value.status == WashStatus.pending.name
                        ? Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AwaitingProgressPage(
                                      model: value,
                                      type: value.type == WashType.instant.name ? WashType.instant : WashType.schedule,
                                    )))
                        : value.status == WashStatus.accepted.name || value.status == WashStatus.processing.name
                            ? Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => OnProgressPage(
                                          model: value,
                                        )))
                            : Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => StatusProgressPage(
                                          status: value.status == WashStatus.completed.name && value.type == WashType.instant.name
                                              ? STATUS.CompleteInstant
                                              : value.status == WashStatus.cancelled.name && value.type == WashType.instant.name
                                                  ? STATUS.CanceledInstant
                                                  : value.status == WashStatus.cancelled.name && value.type == WashType.schedule.name
                                                      ? STATUS.CanceledShuedule
                                                      : STATUS.CompleteShuedule,
                                          model: value,
                                        )));
                  },
                  model: records[index],
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
