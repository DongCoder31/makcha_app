import 'package:makcha/base/base_page.dart';
import 'package:makcha/gen/assets.gen.dart';
import 'package:flutter/material.dart';

import '../../../../../components/custom_button.dart';
import '../../../../../components/custome_textfield_widget.dart';
import '../../../../../models/car_model.dart';
import '../../../../../remote/service/body/wash_body.dart';
import '../../../../../resources/app_color.dart';
import '../order_wash_page.dart';
import '../popup/popup_confirm_post_page.dart';
import '../success/success_page.dart';
import 'checkout_viewmodel.dart';

class CheckoutPage extends StatefulWidget {
  final TYPEPAGE type;
  final WashBody body;
  final CarModel? carModel;

  const CheckoutPage({super.key, required this.type, required this.body, this.carModel});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> with MixinBasePage<CheckOutVM> {
  @override
  Widget build(BuildContext context) {
    return builder(() => Scaffold(
          appBar: AppBar(
            title: widget.type.name == TYPEPAGE.Instant.name ? const Text("Check information") : const Text("Check information"),
            backgroundColor: AppColor.hF3F8FF,
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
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
                            height: 16,
                          ),
                          const Text(
                            "Instant car wash",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          const Text(
                            "105 Namsan Park Road, Yongsan-gu, Seoul, South Korea",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                          ),
                          const SizedBox(
                            height: 12,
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
                                      readOnly: true,
                                      hint: "105 Namsan Park Road, Yongsan-gu, Seoul",
                                      obscureText: false,
                                      onChanged: (value) {},
                                      controller: provider.controllerName,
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Flexible(
                                  flex: 1,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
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
                                      hint: "Please enter your request",
                                      obscureText: false,
                                      onChanged: (value) {},
                                      maxLines: 7,
                                      controller: provider.controllerNote,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Visibility(
                            visible: widget.type.name != TYPEPAGE.Instant.name,
                            child: const SizedBox(
                              height: 8,
                            ),
                          ),
                          Visibility(
                            visible: widget.type.name != TYPEPAGE.Instant.name,
                            child: Container(
                              decoration: BoxDecoration(color: AppColor.hEFEFEF, borderRadius: BorderRadius.circular(5.0), border: Border.all(color: AppColor.hEFEFEF, width: 2)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Flexible(
                                    flex: 1,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                      child: Text(
                                        "Booking time",
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: CustomTextField(
                                      hint: "23.07.21 \n 9:30am - 10:00am",
                                      obscureText: false,
                                      onChanged: (value) {},
                                      maxLines: 3,
                                      controller: provider.controllerTime,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Text(
                            widget.carModel?.licenseNumber ?? "",
                            style: const TextStyle(fontSize: 32, color: AppColor.h444444, fontWeight: FontWeight.w600, fontFamily: "Inter"),
                          ),
                          Text(
                            widget.carModel?.model?.name ?? "",
                            style: const TextStyle(color: AppColor.h444444, fontSize: 14, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          const Divider(
                            height: 1,
                            color: AppColor.hE0E0E0,
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Total amount  ",
                                style: TextStyle(color: AppColor.h444444, fontSize: 14, fontWeight: FontWeight.w500, fontFamily: "Inter"),
                              ),
                              Text(
                                "${provider.price}₩",
                                style: const TextStyle(color: AppColor.h005FC7, fontSize: 32, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 80,
                          ),
                          const Text(
                            "Payment method",
                            style: TextStyle(color: AppColor.h444444, fontSize: 16, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Assets.images.imgBannerCheckout.svg(),
                          const SizedBox(
                            height: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                  CustomButton(
                    height: 50,
                    text: 'Make payment',
                    onPressed: () {
                      PopupPostDataPage.showPopModelDialog(context, () {
                        provider.postWash(() {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const SuccessWashPage()));
                        }, loading: true);
                      });
                    },
                    colorBorder: Color.fromRGBO(255, 114, 117, 1),
                    backgroundColors: Color.fromRGBO(255, 114, 117, 1),
                    colorText: AppColor.hFFFFFF,
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  @override
  CheckOutVM create() {
    return CheckOutVM(widget.body, widget.carModel);
  }

  @override
  void initialise(BuildContext context) {}
}
