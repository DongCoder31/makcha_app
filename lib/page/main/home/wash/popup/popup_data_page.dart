import 'package:makcha/resources/app_color.dart';
import 'package:flutter/material.dart';

import '../../../../../components/custom_button.dart';

class PopupDataPage extends StatefulWidget {
  final ValueChanged<String> onResult;
  final List<String> listData;

  const PopupDataPage({super.key, required this.onResult, required this.listData});

  static Future<void> showPopModelDialog(parentContext, List<String> listData, ValueChanged<String> onResult) {
    return showDialog(
      barrierDismissible: true,
      context: parentContext,
      builder: (context) {
        return PopupDataPage(
          onResult: onResult,
          listData: listData,
        );
      },
    );
  }

  @override
  State<PopupDataPage> createState() => _PopupModelPageState();
}

class _PopupModelPageState extends State<PopupDataPage> {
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
                itemCount: widget.listData.length,
                itemBuilder: (BuildContext context, int index) {
                  return InkResponse(
                    onTap: () {
                      Navigator.pop(context);
                      data = widget.listData[index];
                      widget.onResult.call(data);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 55,
                      color: Colors.white,
                      child: Text(
                        widget.listData[index],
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
              text: "취소",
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
