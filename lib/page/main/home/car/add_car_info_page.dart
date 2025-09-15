import 'package:makcha/base/base_page.dart';
import 'package:makcha/resources/app_color.dart';
import 'package:flutter/material.dart';

import '../../../../components/custom_button_child_widget.dart';
import '../../../../components/custome_spinner_widget.dart';
import '../../../../components/custome_textfield_widget.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../models/car_model.dart';
import 'add_car_viewmodel.dart';
import 'brand/popup_brand_page.dart';
import 'model/popup_model_page.dart';

enum TYPECARPAGE { Instant, Editor }

class AddCarInfPage extends StatefulWidget {
  final TYPECARPAGE typePage;
  final CarModel? carModel;

  const AddCarInfPage({super.key, required this.typePage, this.carModel});

  @override
  State<AddCarInfPage> createState() => _AddCarInfPageState();
}

class _AddCarInfPageState extends State<AddCarInfPage> with MixinBasePage<AddCarInfoVM> {
  @override
  Widget build(BuildContext context) {
    return builder(() => Scaffold(
          appBar: AppBar(
            title: widget.typePage == TYPECARPAGE.Instant
                ? const Text(
                    "Add car",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  )
                : const Text("Edit car number", style: TextStyle(fontWeight: FontWeight.w700)),
            backgroundColor: const Color.fromRGBO(255, 114, 117, 1),
          ),
          body: SafeArea(
            child: Container(
              padding: const EdgeInsets.all(8.0).copyWith(left: 15, right: 15),
              color: AppColor.hFAFAFA,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    "Car number",
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  CustomTextField(
                    hint: "Add vehicle number",
                    obscureText: false,
                    onChanged: (value) {
                      provider.updateName(value);
                    },
                    controller: provider.controllerName,
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  const Text(
                    "Brand",
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  CustomSpinnerWidget(
                    hint: "Add car brand",
                    controller: provider.controllerNameBrad,
                    onTap: () {
                      PopupBrandPage.showPopBrandDialog(context, provider.listBrand, null, (value) {
                        provider.updateNameBrand(value);
                      });
                    },
                    onChanged: () {
                      provider.updateNameBrand(provider.controllerNameBrad.text);
                    },
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  const Text(
                    "Model",
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  CustomSpinnerWidget(
                    hint: "Add car model",
                    onTap: () {
                      PopupModelPage.showPopModelDialog(context, provider.listModel, (value) {
                        provider.updateNameModel(value);
                      });
                    },
                    controller: provider.controllerNameModel,
                    onChanged: () {},
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
                    child: widget.typePage == TYPECARPAGE.Instant
                        ? CustomButtonChildWidget(
                            backgroundColors: provider.statusColor ? AppColor.hDDEBFF : AppColor.hE0E0E0,
                            onPressed: () {
                              if (provider.statusColor) {
                                provider.postCreateCar(() {
                                  Navigator.pop(context, true);
                                });
                              }
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Assets.icons.icPlus.svg(color: const Color.fromRGBO(255, 114, 117, 1)),
                                const SizedBox(
                                  width: 10,
                                ),
                                const Text(
                                  "Register",
                                  style: TextStyle(color: Color.fromRGBO(255, 114, 117, 1), fontSize: 16, fontWeight: FontWeight.w700),
                                )
                              ],
                            ),
                          )
                        : CustomButtonChildWidget(
                            backgroundColors: AppColor.hDDEBFF,
                            border: Border.all(color: AppColor.hDDEBFF, width: 2),
                            onPressed: () {
                              provider.updateCar(() {
                                Navigator.pop(context, true);
                              });
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Assets.icons.icUpdateCar.svg(color: const Color.fromRGBO(255, 114, 117, 1)),
                                const SizedBox(
                                  width: 10,
                                ),
                                const Text(
                                  "Save",
                                  style: TextStyle(color: Color.fromRGBO(255, 114, 117, 1), fontSize: 16, fontWeight: FontWeight.w700),
                                )
                              ],
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  @override
  AddCarInfoVM create() {
    return AddCarInfoVM(widget.carModel);
  }

  @override
  void initialise(BuildContext context) {}
}
