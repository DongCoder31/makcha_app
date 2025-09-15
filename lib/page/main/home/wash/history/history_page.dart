import 'package:makcha/base/base_page.dart';
import 'package:flutter/material.dart';

import '../../../../../components/custome_spinner_widget.dart';
import '../../../../../models/history_model.dart';
import '../../../../../resources/app_color.dart';
import 'await/awaiting_progress_page.dart';
import 'accept/on_progress_page.dart';
import 'detail/status_progress_page.dart';
import 'history_viewmodel.dart';
import 'popup/popup_fillter_page.dart';
import 'widget/item_wash_history_widget.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> with MixinBasePage<HistoryVM> {
  @override
  Widget build(BuildContext context) {
    return builder(() => Scaffold(
          appBar: AppBar(
            title: const Text(
              "Car wash history",
              style: TextStyle(color: AppColor.hFFFFFF, fontWeight: FontWeight.w700),
            ),
            backgroundColor: const Color.fromRGBO(255, 114, 117, 1),
          ),
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: provider.refresh,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    CustomSpinnerWidget(
                      hint: "Instant car wash",
                      controller: provider.controllerName,
                      onTap: () {
                        PopupFilterPage.showPopFilterDialog(context, provider.listFilter, 200, (value) {
                          provider.updateName(value);
                        });
                      },
                      onChanged: () {},
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: provider.scrollController,
                        shrinkWrap: true,
                        itemCount: provider.records.length + 1,
                        itemBuilder: (BuildContext context, int index) {
                          if (index < provider.records.length) {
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
                              model: provider.records[index],
                            );
                          } else {
                            return provider.isLoading ? const Center(child: CircularProgressIndicator()) : Container(); // Placeholder for the loading indicator
                          }
                        },
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  @override
  HistoryVM create() {
    return HistoryVM();
  }

  @override
  void initialise(BuildContext context) {}
}
