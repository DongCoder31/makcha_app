import 'package:makcha/resources/app_color.dart';
import 'package:makcha/utils/styles.dart';
import 'package:flutter/material.dart';

import 'widget/item_content_widget.dart';
import 'widget/item_expansion_title_card.dart';

class AlertPage extends StatefulWidget {
  const AlertPage({super.key});

  @override
  State<AlertPage> createState() => _AlertPageState();
}

class _AlertPageState extends State<AlertPage> {
  final List<ItemCardData> itemCardDataList = [
    ItemCardData(
      message: "(Ad) 🚗 Big Promotion: Get 30% OFF for all motorbike repair services this weekend only!\nHurry up and book your spot now.",
      time: "08:00",
      date: "21.04.2025",
    ),
    ItemCardData(
      message: "(Ad) 🔧 Free oil change for the first 50 customers of the day!\nCome and experience our fast, reliable repair service.",
      time: "09:30",
      date: "20.04.2025",
    ),
    ItemCardData(
      message: "(Ad) 🛠️ Combo Offer: Full vehicle check-up + Brake maintenance only 199,000đ.\nValid until end of this month.",
      time: "10:15",
      date: "19.04.2025",
    ),
    ItemCardData(
      message: "(Ad) 🎁 Loyalty Bonus: Get a free gift when using our service 3 times within a month!\nTrack your visits in the app.",
      time: "11:00",
      date: "18.04.2025",
    ),
    ItemCardData(
      message: "(Ad) ⚙️ Express Repair Service is now available.\nFix your vehicle in under 30 minutes or it’s FREE!",
      time: "14:20",
      date: "17.04.2025",
    ),
    ItemCardData(
      message: "(Ad) 🧽 Free Car Wash: Book any repair service and get a free car wash voucher.\nOffer valid this week only.",
      time: "15:30",
      date: "16.04.2025",
    ),
    ItemCardData(
      message: "(Ad) 💡 Electrical System Diagnostics for only 99,000đ!\nEnsure your vehicle’s lights and wiring are safe.",
      time: "16:45",
      date: "15.04.2025",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).padding.top,
        ),
        const Text(
          'Notification',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          height: 16,
        ),
        Expanded(
          child: Container(
            color: AppColor.hFFFFFF,
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: 7,
              shrinkWrap: true,
              physics: const AlwaysScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                return ItemCardWidget(
                  data: itemCardDataList[index],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
