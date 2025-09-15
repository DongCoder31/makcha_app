import 'package:makcha/page/login/login_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../base/di/locator.dart';
import '../../../../components/custom_button.dart';
import '../../../../components/error_popup.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../models/user_model.dart';
import '../../../../remote/local/shared_prefs.dart';
import '../../../../resources/app_color.dart';
import '../../../../utils/styles.dart';
import '../my_info_viewmodel.dart';
import 'popup_change_name.dart';
import 'popup_change_password.dart';
import 'popup_logout.dart';

class MyInfoWidget extends StatefulWidget {
  final UserModel? userModel;
  final MyInfoVM provider;

  const MyInfoWidget({super.key, this.userModel, required this.provider});

  @override
  State<MyInfoWidget> createState() => _MyInfoWidgetState();
}

class _MyInfoWidgetState extends State<MyInfoWidget> {
  final ImagePicker imagePicker = ImagePicker();

  _imgFromCamera() async {
    final XFile? image = await imagePicker.pickImage(source: ImageSource.camera, imageQuality: 70);
    List<XFile> images = [];
    if (image != null) {
      images.add(image);
      widget.provider.uploadImage(images);
    }
  }

  _imgFromGallery() async {
    final XFile? image = await imagePicker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    List<XFile> images = [];
    if (image != null) {
      images.add(image);
      widget.provider.uploadImage(images);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height - 210,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ],
              borderRadius: BorderRadius.circular(10.0),
              color: AppColor.hFFFFFF,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0).copyWith(top: 20),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 80,
                        height: 80,
                        child: Stack(
                          children: [
                            CachedNetworkImage(
                              imageUrl: widget.userModel?.avatar ?? "",
                              imageBuilder: (context, imageProvider) => Container(
                                width: 80.0,
                                height: 80.0,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
                                ),
                              ),
                              placeholder: (context, url) => const CircularProgressIndicator(),
                              errorWidget: (context, url, error) => Container(
                                  width: 80.0,
                                  height: 80.0,
                                  decoration: const BoxDecoration(shape: BoxShape.circle, color: Color.fromRGBO(255, 114, 117, 1)),
                                  child: Center(
                                      child: Text(
                                    (widget.userModel?.name ?? 'O').substring(0, 1),
                                    style: Styles.n42.copyWith(fontWeight: FontWeight.w700, color: AppColor.hFCFCFF, overflow: TextOverflow.ellipsis),
                                  ))),
                            ),
                            Positioned(
                              bottom: 1,
                              right: 1,
                              child: InkResponse(
                                onTap: () {
                                  _showPicker(context);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        width: 3,
                                        color: Colors.white,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(
                                          50,
                                        ),
                                      ),
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          offset: const Offset(2, 4),
                                          color: Colors.black.withOpacity(
                                            0.3,
                                          ),
                                          blurRadius: 3,
                                        ),
                                      ]),
                                  child: Assets.icons.icChangeAvatar.svg(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.userModel?.name ?? "",
                                    style: Styles.n16.copyWith(fontWeight: FontWeight.w700, color: AppColor.h444444, overflow: TextOverflow.ellipsis),
                                    maxLines: 1,
                                  ),
                                ),
                                InkResponse(
                                  onTap: () {
                                    PopupChangeName.showPopModelDialog(context, widget.provider, widget.userModel?.name ?? "");
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Assets.icons.icEdit.svg(),
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.userModel?.email ?? "",
                                    style: Styles.n14.copyWith(fontWeight: FontWeight.w500, color: AppColor.h444444, overflow: TextOverflow.ellipsis),
                                    maxLines: 1,
                                  ),
                                ),
                                // Padding(
                                //   padding: const EdgeInsets.all(8.0),
                                //   child: Assets.icons.icEdit.svg(),
                                // )
                              ],
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Divider(
                    height: 1,
                    color: AppColor.hE0E0E0,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Phone number",
                        style: Styles.n14.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColor.h444444,
                        ),
                      ),
                      Text(
                        widget.userModel?.phone ?? "000",
                        style: Styles.n14.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColor.h005FC7,
                        ),
                      ),
                    ],
                  ),
                ),
                // const Padding(
                //   padding: EdgeInsets.all(12.0),
                //   child: Divider(
                //     height: 1,
                //     color: AppColor.hE0E0E0,
                //   ),
                // ),
                // Padding(
                //   padding: const EdgeInsets.all(12.0),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //     children: [
                //       Text(
                //         "Receive notifications",
                //         style: Styles.n14.copyWith(
                //           fontWeight: FontWeight.w500,
                //           color: AppColor.h444444,
                //         ),
                //       ),
                //       CupertinoSwitch(
                //         activeColor: AppColor.h005FC7,
                //         value: widget.provider.switchBother,
                //         onChanged: (bool value) {
                //           ErrorPopup.show(context, " This feature is not available yet.");
                //           widget.provider.onChanged(value);
                //         },
                //       ),
                //     ],
                //   ),
                // ),
                const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Divider(
                    height: 1,
                    color: AppColor.hE0E0E0,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: InkResponse(
                    onTap: () {
                      PopupChangePassword.showPopModelDialog(context, widget.provider);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Change password",
                          style: Styles.n14.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColor.h444444,
                          ),
                        ),
                        const Icon(
                          Icons.navigate_next,
                          color: AppColor.h2C1F19,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(20.0).copyWith(bottom: 10),
            child: CustomButton(
              onPressed: () {
                PopupLogout.showPopModelDialog(context, () {
                  widget.provider.logout(() {
                    locator<SharedPrefs>().accessToken = null;
                    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const LoginPage()), (route) => false);
                  });
                });
              },
              text: "Log out",
              colorText: const Color.fromRGBO(255, 114, 117, 1),
              backgroundColors: AppColor.hFFFFFF,
              colorBorder: const Color.fromRGBO(255, 114, 117, 1),
            ),
          )
        ],
      ),
    );
  }

  void _showPicker(context) {
    showModalBottomSheet(
        context: context,
        builder: (context) {
          return SafeArea(
            child: Wrap(
              children: <Widget>[
                ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: const Text('Album'),
                    onTap: () {
                      setState(() {
                        _imgFromGallery();
                      });

                      Navigator.of(context).pop();
                    }),
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title: const Text('Camera'),
                  onTap: () async {
                    await _imgFromCamera();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          );
        });
  }
}
