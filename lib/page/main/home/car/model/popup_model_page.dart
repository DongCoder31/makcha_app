import 'dart:ffi';

import 'package:makcha/resources/app_color.dart';
import 'package:flutter/material.dart';

import '../../../../../components/custom_button.dart';
import '../../../../../models/mode_model.dart';

class PopupModelPage extends StatefulWidget {
  final ValueChanged<ModeModel> onResult;
  final List<ModeModel> listModel;

  const PopupModelPage({super.key, required this.onResult, required this.listModel});

  static Future<void> showPopModelDialog(parentContext, List<ModeModel> listModel, ValueChanged<ModeModel> onResult) {
    return showDialog(
      barrierDismissible: true,
      context: parentContext,
      builder: (context) {
        return PopupModelPage(
          listModel: listModel,
          onResult: onResult,
        );
      },
    );
  }

  @override
  State<PopupModelPage> createState() => _PopupModelPageState();
}

class _PopupModelPageState extends State<PopupModelPage> {
  late ModeModel data;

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
        height: MediaQuery.of(context).size.height / 1.5,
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
                itemCount: widget.listModel.length,
                itemBuilder: (BuildContext context, int index) {
                  return InkResponse(
                    onTap: () {
                      Navigator.pop(context);
                      data = widget.listModel[index];
                      widget.onResult.call(data);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 55,
                      color: Colors.white,
                      child: Text(
                        widget.listModel[index].name ?? "",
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
              text: "Waiting",
              onPressed: () {
                Navigator.pop(context);
              },
              colorBorder: AppColor.h9A9A9A,
              colorText: AppColor.h444444,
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
