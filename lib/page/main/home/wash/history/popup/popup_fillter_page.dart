import 'dart:ffi';

import 'package:makcha/resources/app_color.dart';
import 'package:flutter/material.dart';
import '../../../../../../components/custom_button.dart';

class PopupFilterPage extends StatefulWidget {
  final ValueChanged<String> onResult;
  final List<String> listBrand;
  final double? height;

  const PopupFilterPage({super.key, required this.onResult, required this.listBrand, this.height});

  static Future<void> showPopFilterDialog(parentContext, List<String> listBrand, double? height, ValueChanged<String> onResult) {
    return showDialog(
      barrierDismissible: true,
      context: parentContext,
      builder: (context) {
        return PopupFilterPage(listBrand: listBrand, height: height, onResult: onResult);
      },
    );
  }

  @override
  State<PopupFilterPage> createState() => _PopupBrandPageState();
}

class _PopupBrandPageState extends State<PopupFilterPage> {
  String data = "";

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        height: widget.height ?? MediaQuery.of(context).size.height / 1.5,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(width: 3.0, color: Colors.white),
          borderRadius: const BorderRadius.all(Radius.circular(5.0)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: ListView.separated(
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: widget.listBrand.length,
                itemBuilder: (BuildContext context, int index) {
                  return InkResponse(
                    onTap: () {
                      Navigator.pop(context);
                      data = widget.listBrand[index];
                      widget.onResult.call(data);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 55,
                      color: Colors.white,
                      child: Text(
                        widget.listBrand[index],
                        style: const TextStyle(fontSize: 14, color: AppColor.h444444),
                      ),
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return const Divider(
                    height: 1,
                    color: AppColor.hE0E0E0,
                  );
                },
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            CustomButton(
              height: 44,
              text: "Clear filter",
              onPressed: () {
                widget.onResult.call("");
                Navigator.pop(context);
              },
              backgroundColors: AppColor.h005FC7,
              colorBorder: AppColor.h005FC7,
              colorText: AppColor.hFFFFFF,
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
