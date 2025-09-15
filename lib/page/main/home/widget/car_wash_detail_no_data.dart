import 'package:flutter/material.dart';

import '../../../../resources/app_color.dart';
import '../wash/history/history_page.dart';

class CarWashDetailNoData extends StatelessWidget {
  const CarWashDetailNoData({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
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
              Visibility(
                visible: false,
                child: InkResponse(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const HistoryPage()));
                  },
                  child: const Text(
                    "See more",
                    style: TextStyle(color: AppColor.h444444, fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 50,
          ),
          const Text(
            "No service history available",
            style: TextStyle(color: AppColor.h9A9A9A, fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const Text(
            "Try the car wash service right now!",
            style: TextStyle(color: AppColor.h9A9A9A, fontSize: 10, fontWeight: FontWeight.w500),
          )
        ],
      ),
    );
  }
}
