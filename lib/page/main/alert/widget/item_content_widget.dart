import 'package:makcha/gen/assets.gen.dart';
import 'package:flutter/material.dart';

import '../../../../resources/app_color.dart';
import '../../../../utils/styles.dart';

class ItemCardWidget extends StatelessWidget {
  final ItemCardData data;

  const ItemCardWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(width: 3.0, color: Colors.white),
        borderRadius: const BorderRadius.all(Radius.circular(5.0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Assets.icons.icNotification.image(width: 20, height: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.message,
                  style: Styles.n14v2.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColor.h444444,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      data.time,
                      style: Styles.n10.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColor.h9A9A9A,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      data.date,
                      style: Styles.n10.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColor.h9A9A9A,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class ItemCardData {
  final String message;
  final String time;
  final String date;

  ItemCardData({
    required this.message,
    required this.time,
    required this.date,
  });
}
