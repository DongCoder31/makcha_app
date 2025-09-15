import 'package:card_swiper/card_swiper.dart';
import 'package:makcha/components/image_cache.dart';
import 'package:makcha/gen/assets.gen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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
  final List<Map<String, String>> vehicleNews = [
    {
      'title': 'Toyota unveils new electric vehicle in Vietnam',
      'image':
          'https://static-images.vnncdn.net/vps_images_publish/000001/000003/2025/7/21/xe-dien-ngap-tran-duong-pho-quoc-gia-nay-da-lam-gi-de-dat-duoc-dieu-do-2444.jpg?width=260&s=zuOUb9hp3EV4VDbv7zCM5Q',
      'description': 'Toyota officially launches a new electric vehicle featuring smart technologies, promising to transform the Vietnamese auto market.',
      'date': '07/20/2025',
      'category': 'Electric Car',
    },
    {
      'title': 'Honda announces 2025 SH model with new design',
      'image':
          'https://static-images.vnncdn.net/vps_images_publish/000001/000003/2025/7/20/loat-xe-sang-chay-dien-danh-cho-dai-gia-viet-neu-cam-xe-xang-tai-ha-noi-1993.jpg?width=260&s=2aoQ2G6xTRFZ15CQqtTbaw',
      'description': 'The 2025 SH comes with significant updates in design, engine, and phone connectivity features.',
      'date': '07/19/2025',
      'category': 'Motorbike',
    },
    {
      'title': 'Mercedes tests self-driving cars on Hanoi streets',
      'image':
          'https://static-images.vnncdn.net/vps_images_publish/000001/000003/2025/7/17/toyota-fortuner-cu-doi-2017-do-thanh-land-cruiser-lc300-chat-lu-112977.jpeg?width=260&s=PaC3RxLUMYzKMEhNHjigGg',
      'description': 'The German automaker has conducted level 3 autonomous driving system tests on several central routes.',
      'date': '07/18/2025',
      'category': 'Self-driving',
    },
  ];

  @override
  void initState() {
    super.initState();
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
                                    style: TextStyle(color: Color.fromRGBO(255, 114, 117, 1), fontSize: 14, fontWeight: FontWeight.w700),
                                  ),
                                  Assets.icons.icPlus.svg(color: const Color.fromRGBO(255, 114, 117, 1))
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
                          const SizedBox(
                            height: 20,
                          ),
                          GestureDetector(
                            onTap: () {
                              showMenu(
                                  elevation: 2,
                                  context: context,
                                  position: RelativeRect.fromLTRB(20.0, 80, MediaQuery.of(context).size.width / 4, 0),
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
                        ],
                      ),
                    ),
              const SizedBox(
                height: 10,
              ),
              Expanded(
                  child: SingleChildScrollView(
                child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(5), topRight: Radius.circular(5))),
                    child: Column(children: [
                      const SizedBox(
                        height: 2,
                      ),
                      const BannerWidget(),
                      const SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: CustomButtonChildWidget(
                          height: 44,
                          backgroundColors: const Color.fromRGBO(255, 114, 117, 1),
                          border: Border.all(color: const Color.fromRGBO(255, 114, 117, 1), width: 2),
                          onPressed: () {
                            if (widget.provider.listData.isEmpty) {
                              PopupConfirmAddCar.showPopModelDialog(context, () {
                                _navigatorCreateCarPost(context, TYPECARPAGE.Instant, null);
                              });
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
                        height: 20,
                      ),
                      const Padding(
                        padding: EdgeInsets.only(left: 12.0),
                        child: Text('Tin tức', style: TextStyle(fontSize: 18, color: Color.fromRGBO(255, 63, 111, 1), fontWeight: FontWeight.w700)),
                      ),
                      Column(
                        children: vehicleNews.map((news) {
                          return Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Card(
                              shadowColor: const Color.fromRGBO(255, 114, 117, 1),
                              color: AppColor.hFFFFFF,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                    child: Image.network(
                                      news['image']!,
                                      height: 180,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          news['title']!,
                                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          news['description']!,
                                          style: TextStyle(color: Colors.grey[700]),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text('📅 ${news['date']}'),
                                            Text('📍 ${news['category']}'),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ])),
              ))
            ],
          ),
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

class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key});

  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Không thể mở URL $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: MediaQuery.of(context).size.width,
      child: Row(
        children: [
          Expanded(
              child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(2.0)),
            child: Swiper(
              itemBuilder: (BuildContext context, int index) {
                return Align(
                  alignment: Alignment.topCenter,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      alignment: Alignment.center,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(Radius.circular(2.0)),
                        child: ImageCached(
                          height: double.infinity,
                          width: double.infinity,
                          imageUrl: index == 0
                              ? 'https://vnn-imgs-f.vgcloud.vn/2021/10/25/12/gara-sua-xe-o-my-lao-dao-vi-thieu-phu-tung-sua-xe-cho-khach.jpeg?width=0&s=CbgBstboFfw0PA5O0EdlRg'
                              : 'https://static.automotor.vn/w640/images/upload/2023/02/21/catl-pin-xe-dien-vneconomyautomotive5.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                );
              },
              autoplay: true,
              loop: true,
              itemCount: 2,
              scrollDirection: Axis.horizontal,
              pagination: SwiperPagination(
                margin: EdgeInsets.zero,
                builder: SwiperCustomPagination(
                  builder: (BuildContext context, SwiperPluginConfig config) {
                    return Stack(
                      children: <Widget>[
                        Row(
                          children: [
                            Expanded(
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: const DotSwiperPaginationBuilder(
                                  color: Colors.transparent,
                                  activeColor: Colors.transparent,
                                  size: 6.0,
                                  activeSize: 6.0,
                                ).build(context, config),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          )),
        ],
      ),
    );
  }
}
