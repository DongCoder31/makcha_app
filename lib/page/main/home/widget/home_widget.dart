import 'package:geolocator/geolocator.dart';
import 'package:makcha/gen/assets.gen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../components/custom_button_child_widget.dart';
import '../../../../models/car_model.dart';
import '../../../../models/history_model.dart';
import '../../../../resources/app_color.dart';
import '../../../../utils/styles.dart';
import '../car/add_car_info_page.dart';
import '../home_viewmodel.dart';
import '../popup/popup_confirm_add_car.dart';
import '../popup/popup_remove_car.dart';
import '../wash/history/widget/item_wash_history_widget.dart';
import '../wash/order_wash_page.dart';
import 'car_wash_detail_data.dart';
import 'car_wash_detail_no_data.dart';

class HomeWidget extends StatefulWidget {
  final List<CarModel> listData;
  final HomeVM provider;
  final List<HistoryModel> records;

  const HomeWidget({super.key, required this.listData, required this.provider, required this.records});

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  @override
  void initState() {
    super.initState();
  }

  Future<bool> handleLocationPermission(BuildContext context) async {
    var status = await Permission.location.status;

    if (status.isGranted) {
      return true;
    }

    if (status.isPermanentlyDenied) {
      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Request location permission'),
          content: const Text('The app needs location access to function properly. Please grant permission in settings.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await openAppSettings();
              },
              child: const Text('Setting'),
            ),
          ],
        ),
      );
      return false;
    }

    status = await Permission.location.request();
    return status.isGranted;
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        widget.provider.pullRefresh();
      },
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 20,
              ),
              widget.listData.isEmpty
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 20, top: 20),
                          child: Text(
                            "Vehicle registration",
                            textAlign: TextAlign.left,
                            style: Styles.n24.copyWith(fontWeight: FontWeight.w600, color: AppColor.hFFFFFF, fontSize: 32, overflow: TextOverflow.ellipsis),
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Text(
                            "Experience more convenient services through it!",
                            textAlign: TextAlign.left,
                            style: Styles.n16.copyWith(fontWeight: FontWeight.w600, color: AppColor.hF3F8FF, overflow: TextOverflow.ellipsis),
                          ),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: CustomButtonChildWidget(
                              width: 171,
                              height: 40,
                              backgroundColors: AppColor.hDDEBFF,
                              onPressed: () {
                                _navigatorCreateCarPost(context, TYPECARPAGE.Instant, null);
                              },
                              border: Border.all(color: AppColor.hDDEBFF, width: 2),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Text(
                                    "Register",
                                    style: TextStyle(color: AppColor.h005FC7, fontSize: 14, fontWeight: FontWeight.w700),
                                  ),
                                  Assets.icons.icPlus.svg()
                                ],
                              )),
                        ),
                      ],
                    )
                  : Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          GestureDetector(
                            onTap: () {
                              showMenu(
                                  elevation: 2,
                                  context: context,
                                  position: RelativeRect.fromLTRB(20.0, MediaQuery.of(context).size.height / 5 + 20, MediaQuery.of(context).size.width / 4, 0),
                                  items: widget.listData
                                      .map((e) => PopupMenuItem(
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () {
                                                        widget.provider.selectedCarModel = e;
                                                        setState(() {});
                                                        Navigator.pop(context);
                                                      },
                                                      child: Text(
                                                        e.licenseNumber ?? "",
                                                        maxLines: 1,
                                                        style: const TextStyle(
                                                            color: AppColor.h444444,
                                                            overflow: TextOverflow.ellipsis,
                                                            fontSize: 16,
                                                            fontFamily: "Inter",
                                                            fontWeight: FontWeight.w500),
                                                      ),
                                                    ),
                                                    const Spacer(),
                                                    InkResponse(
                                                        onTap: () {
                                                          Navigator.pop(context);
                                                          PopupRemoveCar.showPopModelDialog(context, () {
                                                            widget.provider.deleteCar(e.id ?? "");
                                                          });
                                                        },
                                                        child: Assets.icons.icRemove.svg()),
                                                    const SizedBox(
                                                      width: 8,
                                                    ),
                                                    InkResponse(
                                                        onTap: () {
                                                          Navigator.pop(context);
                                                          _navigatorCreateCarPost(context, TYPECARPAGE.Editor, e);
                                                        },
                                                        child: Assets.icons.icEdit.svg())
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                                const Divider(
                                                  height: 2,
                                                  color: AppColor.hE0E0E0,
                                                )
                                              ],
                                            ),
                                          ))
                                      .toList()
                                    ..add(PopupMenuItem(
                                      child: InkResponse(
                                        onTap: () {
                                          Navigator.pop(context);
                                          _navigatorCreateCarPost(context, TYPECARPAGE.Instant, null);
                                        },
                                        child: Row(
                                          children: [
                                            Assets.icons.icPlus.svg(color: AppColor.h444444, width: 25, height: 25),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            const SizedBox(
                                              width: 70,
                                              child: Text(
                                                "Add vehicle",
                                                maxLines: 1,
                                                style: TextStyle(
                                                    color: AppColor.h444444, overflow: TextOverflow.ellipsis, fontSize: 16, fontFamily: "Inter", fontWeight: FontWeight.w500),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )));
                            },
                            child: Row(
                              children: [
                                Text(
                                  widget.provider.selectedCarModel?.licenseNumber ?? "",
                                  style: const TextStyle(color: AppColor.hFFFFFF, fontSize: 32, fontFamily: "Inter", fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Assets.icons.icArrowDownSvg.svg(color: AppColor.hFFFFFF, width: 25, height: 25)
                              ],
                            ),
                          ),
                          Text(
                            widget.provider.selectedCarModel?.model?.name ?? "",
                            style: const TextStyle(color: AppColor.hFFFFFF, fontSize: 14, fontFamily: "Inter", fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          const Text(
                            "Car wash before work the day after snow ",
                            style: TextStyle(color: AppColor.hF3F8FF, fontSize: 16, fontFamily: "Inter", fontWeight: FontWeight.w500),
                          ),
                          const Text(
                            "Call us, and it's done! The easiest car wash in the world!",
                            style: TextStyle(color: AppColor.hFFCB46, fontSize: 16, fontFamily: "Inter", fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
              const SizedBox(
                height: 40,
              ),
              Expanded(
                  child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5))),
                      child: Column(children: [
                        const SizedBox(
                          height: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: CustomButtonChildWidget(
                            height: 44,
                            backgroundColors: Colors.green,
                            border: Border.all(color: Colors.green, width: 2),
                            onPressed: () async {
                              if (widget.provider.listData.isEmpty) {
                                PopupConfirmAddCar.showPopModelDialog(context, () {
                                  _navigatorCreateCarPost(context, TYPECARPAGE.Instant, null);
                                });
                                return;
                              }

                              final hasPermission = await handleLocationPermission(context);
                              if (!hasPermission) {
                                print('Quyền vị trí bị từ chối. Sử dụng vị trí ngẫu nhiên.');
                                return;
                              }

                              Navigator.push(context, MaterialPageRoute(builder: (context) => OrderWashPage(type: TYPEPAGE.Instant, carModel: widget.provider.selectedCarModel)));
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Assets.icons.icP.svg(),
                                const SizedBox(
                                  width: 10,
                                ),
                                const Text(
                                  "Immediate car wash",
                                  style: TextStyle(color: AppColor.hFFFFFF, fontSize: 16, fontWeight: FontWeight.w700),
                                )
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: CustomButtonChildWidget(
                            height: 44,
                            backgroundColors: AppColor.hFFCB46,
                            onPressed: () {
                              if (widget.provider.listData.isEmpty) {
                                PopupConfirmAddCar.showPopModelDialog(context, () {
                                  _navigatorCreateCarPost(context, TYPECARPAGE.Instant, null);
                                });
                                return;
                              }
                              Navigator.push(context, MaterialPageRoute(builder: (context) => OrderWashPage(type: TYPEPAGE.Schedule, carModel: widget.provider.selectedCarModel)));
                            },
                            border: Border.all(color: AppColor.hFFCB46, width: 2),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Assets.icons.icClock.svg(),
                                const SizedBox(
                                  width: 10,
                                ),
                                const Text(
                                  "Scheduled car wash",
                                  style: TextStyle(color: AppColor.h000000, fontSize: 16, fontWeight: FontWeight.w700),
                                )
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        widget.records.isEmpty
                            ? const CarWashDetailNoData()
                            : Expanded(
                                child: CarWashDetailData(
                                  records: widget.records,
                                ),
                              )
                      ])))
            ],
          ),
          Positioned(top: MediaQuery.of(context).size.height / 7, right: 20, child: Assets.icons.icConnectHome.image(width: 70))
        ],
      ),
    );
  }

  Future<void> _navigatorCreateCarPost(BuildContext context, TYPECARPAGE typecarpage, CarModel? carModel) async {
    // Navigator.push returns a Future that completes after calling
    // Navigator.pop on the Selection Screen.
    final result = await Navigator.of(context).push(MaterialPageRoute(
        builder: (context) => AddCarInfPage(
              typePage: typecarpage,
              carModel: carModel,
            )));

    // When a BuildContext is used from a StatefulWidget, the mounted property
    // must be checked after an asynchronous gap.
    if (!context.mounted) return;
    if (kDebugMode) {
      print(result);
    }
    widget.provider.getDataCar(loading: false);
  }
}
