import 'package:flutter/material.dart';

import '../../../../resources/app_color.dart';
import '../../../../utils/styles.dart';

class ItemContentCard extends StatelessWidget {
  const ItemContentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            width: 6,
            height: 6,
            color: AppColor.h000000,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(
                  thickness: 1.0,
                  height: 1.0,
                ),
                Text("Lorem ipsum dolor sit amet, consectetur",
                    maxLines: 1, textAlign: TextAlign.start, style: Styles.n14v2.copyWith(fontWeight: FontWeight.w700, color: AppColor.h000000), overflow: TextOverflow.ellipsis),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo.",
                  textAlign: TextAlign.left,
                  maxLines: 4,
                  style: Styles.n14v2.copyWith(fontWeight: FontWeight.w500, color: AppColor.h000000, overflow: TextOverflow.ellipsis),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
