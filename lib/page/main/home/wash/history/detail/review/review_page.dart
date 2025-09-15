import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../../../../../components/custom_button.dart';
import '../../../../../../../components/custome_textfield_widget.dart';
import '../../../../../../../gen/assets.gen.dart';
import '../../../../../../../models/history_model.dart';
import '../../../../../../../resources/app_color.dart';

class ReviewPage extends StatefulWidget {
  final HistoryModel model;

  const ReviewPage({super.key, required this.model});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  final controllerNote = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Review"),
        backgroundColor: AppColor.hF3F8FF,
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.all(6.0),
            child: Assets.icons.icPhone.svg(),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: 40,
            ),
            const CircleAvatar(
              radius: 40.0,
              backgroundImage: NetworkImage('https://benthanhford.com.vn/gw-content/images/explorermobilebanner-XhigH.png'),
              backgroundColor: Colors.transparent,
            ),
            const SizedBox(
              height: 8,
            ),
            Text(
              widget.model.employee?.user?.name ?? "---",
              style: const TextStyle(fontSize: 16, color: AppColor.h444444, fontWeight: FontWeight.w700, fontFamily: "Inter"),
            ),
            const SizedBox(
              height: 8,
            ),
            RatingBar.builder(
              initialRating: widget.model.employee?.rank ?? 5,
              minRating: 1,
              direction: Axis.horizontal,
              itemSize: 15,
              allowHalfRating: false,
              ignoreGestures: true,
              itemCount: 5,
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: Colors.amber,
                size: 2,
                opticalSize: 3,
                weight: 5,
                grade: 5,
              ),
              onRatingUpdate: (rating) {
                print(rating);
              },
            ),
            const SizedBox(
              height: 8,
            ),
            Text(
              "Level : ${widget.model.employee?.level}",
              style: const TextStyle(fontSize: 14, color: AppColor.h444444, fontWeight: FontWeight.w500, fontFamily: "Inter"),
            ),
            const SizedBox(
              height: 8,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Car wash",
                    style: TextStyle(fontSize: 16, color: AppColor.h444444, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  RatingBar.builder(
                    initialRating: 3,
                    minRating: 1,
                    direction: Axis.horizontal,
                    itemSize: 15,
                    allowHalfRating: false,
                    ignoreGestures: true,
                    itemCount: 5,
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 2,
                      opticalSize: 3,
                      weight: 5,
                      grade: 5,
                    ),
                    onRatingUpdate: (rating) {
                      print(rating);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Car washer",
                    style: TextStyle(fontSize: 16, color: AppColor.h444444, fontWeight: FontWeight.w700, fontFamily: "Inter"),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  RatingBar.builder(
                    initialRating: 3,
                    minRating: 1,
                    direction: Axis.horizontal,
                    itemSize: 15,
                    allowHalfRating: false,
                    itemCount: 5,
                    ignoreGestures: true,
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 2,
                      opticalSize: 3,
                      weight: 5,
                      grade: 5,
                    ),
                    onRatingUpdate: (rating) {
                      print(rating);
                    },
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: AppColor.hFFFFFF,
                borderRadius: BorderRadius.circular(5.0),
              ),
              child: CustomTextField(
                readOnly: true,
                hint: "I look forward to your support!",
                obscureText: false,
                maxLines: 10,
                onChanged: (value) {},
                controller: controllerNote,
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomButton(
                height: 50,
                text: 'Leave a review',
                onPressed: () {},
                backgroundColors: AppColor.h005FC7,
                colorText: AppColor.hFFFFFF,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
