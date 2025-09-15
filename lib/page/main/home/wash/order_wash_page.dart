import 'package:makcha/base/base_page.dart';
import 'package:makcha/remote/service/body/wash_body.dart';
import 'package:makcha/resources/app_color.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../components/custom_button_child_widget.dart';
import '../../../../components/custome_spinner_widget.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../models/car_model.dart';
import 'checkout/checkout_page.dart';
import 'order_wash_viewmodel.dart';

enum TYPEPAGE { Instant, Schedule }

class OrderWashPage extends StatefulWidget {
  final TYPEPAGE type;
  final CarModel? carModel;

  const OrderWashPage({super.key, required this.type, this.carModel});

  @override
  State<OrderWashPage> createState() => _OrderWashPageState();
}

class _OrderWashPageState extends State<OrderWashPage> with MixinBasePage<OrderWashVM> {
  @override
  Widget build(BuildContext context) {
    return builder(() => Scaffold(
          appBar: AppBar(
            title: widget.type.name == TYPEPAGE.Instant.name ? const Text("Instant car wash") : const Text("Scheduled car wash"),
            backgroundColor: AppColor.hF3F8FF,
          ),
          body: SafeArea(
            child: Column(children: [
              Expanded(
                child: Stack(children: [
                  FutureBuilder(
                      future: provider.getInitialCameraPosition(),
                      builder: (BuildContext context, AsyncSnapshot<CameraPosition> snapshot) {
                        if (snapshot.hasData) {
                          return GoogleMap(
                            zoomControlsEnabled: false,
                            minMaxZoomPreference: const MinMaxZoomPreference(12, 20),
                            mapType: MapType.normal,
                            markers: provider.markers.values.toSet(),
                            initialCameraPosition: snapshot.data!,
                            onMapCreated: provider.onMapCreated,
                          );
                        }
                        return const Center(
                          child: SizedBox(
                            width: 60,
                            height: 60,
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Opacity(
                            opacity: 0,
                            child: Card(
                                elevation: 0.0,
                                color: Colors.white,
                                shape: const RoundedRectangleBorder(
                                  side: BorderSide(color: AppColor.hEFEFEF, width: 1.0),
                                  borderRadius: BorderRadius.all(Radius.circular(30.0)),
                                ),
                                child: SizedBox(
                                    height: 50,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                        Expanded(
                                          child: TextFormField(
                                            decoration: const InputDecoration(
                                                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                                border: InputBorder.none,
                                                hintText: "Search ",
                                                hintStyle: TextStyle(color: AppColor.h9A9A9A, fontSize: 14, fontWeight: FontWeight.w500, fontFamily: "Inter")),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(4.0).copyWith(right: 8),
                                          child: Assets.icons.icMic.svg(),
                                        ),
                                      ]),
                                    ))),
                          ),
                        ),
                        InkResponse(
                          onTap: () {
                            provider.goToCurrentLocation();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0).copyWith(top: 12),
                            child: Assets.icons.icLocation.svg(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.symmetric(horizontal: 15).copyWith(bottom: 10),
                decoration: const BoxDecoration(color: AppColor.hEFEFEF, borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 8,
                    ),
                    const Text(
                      "Search",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Card(
                        elevation: 0.0,
                        color: Colors.white,
                        shape: const RoundedRectangleBorder(
                          side: BorderSide(color: AppColor.hEFEFEF, width: 1.0),
                          borderRadius: BorderRadius.all(Radius.circular(10.0)),
                        ),
                        child: SizedBox(
                          height: 55,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(left: 16, top: 8, bottom: 8, right: 16),
                                child: Text(
                                  "Address",
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: 30,
                                color: AppColor.h444444,
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  child: TextFormField(
                                    controller: provider.controllerAddress,
                                    readOnly: true,
                                    decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        hintText: "Please enter your address",
                                        hintStyle: TextStyle(color: AppColor.h9A9A9A, fontSize: 14, fontWeight: FontWeight.w500, fontFamily: "Inter")),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                    const SizedBox(
                      height: 8,
                    ),
                    Card(
                        elevation: 0.0,
                        color: Colors.white,
                        shape: const RoundedRectangleBorder(
                          side: BorderSide(color: AppColor.hEFEFEF, width: 1.0),
                          borderRadius: BorderRadius.all(Radius.circular(10.0)),
                        ),
                        child: SizedBox(
                          height: 55,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(left: 16, top: 8, bottom: 8, right: 16),
                                child: Text(
                                  "Note",
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: 30,
                                color: AppColor.h444444,
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  child: TextFormField(
                                    controller: provider.controllerNote,
                                    onChanged: (value) {
                                      provider.checkValidator();
                                    },
                                    decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        hintText: "Please enter your request",
                                        hintStyle: TextStyle(color: AppColor.h9A9A9A, fontSize: 14, fontWeight: FontWeight.w500, fontFamily: "Inter")),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Assets.icons.icEdit.svg(),
                              )
                            ],
                          ),
                        )),
                    Visibility(
                      visible: widget.type.name != TYPEPAGE.Instant.name,
                      child: const SizedBox(
                        height: 8,
                      ),
                    ),
                    Visibility(
                      visible: widget.type.name != TYPEPAGE.Instant.name,
                      child: Row(
                        children: [
                          Flexible(
                            flex: 2,
                            child: CustomSpinnerWidget(
                              hint: "",
                              onTap: () {
                                provider.showDateDialog(context);
                              },
                              controller: provider.controllerPickDate,
                              onChanged: () {},
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: CustomSpinnerWidget(
                              hint: "Time",
                              onTap: () {
                                provider.showTimeDialog(context);
                              },
                              controller: provider.controllerTime,
                              onChanged: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              provider.listenName ?? "",
                              style: const TextStyle(color: AppColor.h005FC7, fontSize: 20, fontWeight: FontWeight.w600, fontFamily: "Inter"),
                            ),
                            Text(
                              provider.model ?? "",
                              style: const TextStyle(color: AppColor.h444444, fontSize: 14, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                            ),
                          ],
                        ),
                        Text(
                          "${provider.price}₩",
                          style: const TextStyle(color: AppColor.h005FC7, fontSize: 32, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    CustomButtonChildWidget(
                      backgroundColors: provider.statusEnable ? Color.fromRGBO(255, 114, 117, 1) : AppColor.hA9A9A9,
                      border: Border.all(color: provider.statusEnable ? const Color.fromRGBO(255, 114, 117, 1) : AppColor.hA9A9A9, width: 2),
                      onPressed: () {
                        if (!provider.statusEnable) {
                          return;
                        }
                        var body = WashBody();
                        body.address = provider.controllerAddress.text;
                        body.lat = provider.currentPosition?.latitude ?? 0.0;
                        body.lng = provider.currentPosition?.longitude ?? 0.0;
                        body.note = provider.controllerNote.text;

                        body.appointmentTime =
                            "${provider.currentTime.year}/${provider.currentTime.month}/${provider.currentTime.day} ${provider.currentTime.hour}:${provider.currentTime.minute}";
                        body.type = widget.type.name == TYPEPAGE.Instant.name ? "instant" : "schedule";
                        body.carId = widget.carModel?.id;

                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => CheckoutPage(
                                      type: widget.type,
                                      body: body,
                                      carModel: widget.carModel,
                                    )));
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Assets.icons.icP.svg(),
                          const SizedBox(
                            width: 10,
                          ),
                          widget.type.name == TYPEPAGE.Instant.name
                              ? const Text(
                                  "Booking",
                                  style: TextStyle(color: AppColor.hFFFFFF, fontSize: 16, fontWeight: FontWeight.w700),
                                )
                              : const Text(
                                  "Scheduled car wash",
                                  style: TextStyle(color: AppColor.hFFFFFF, fontSize: 16, fontWeight: FontWeight.w700),
                                ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ));
  }

  @override
  OrderWashVM create() {
    return OrderWashVM(widget.carModel, widget.type);
  }

  @override
  void initialise(BuildContext context) {}
}
