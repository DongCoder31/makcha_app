import 'dart:io';

import 'package:flutter/material.dart';

class Styles {
  static const String hiraginoKakuGothicPro = 'Hiragino Kaku Gothic Pro W3';
  static const String notoSans = 'NotoSans';

  static TextStyle buttonLabel = TextStyle(fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro, fontWeight: FontWeight.bold, fontSize: 18.0, color: Colors.white);

  static TextStyle msgBadgeLabel = TextStyle(fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro, fontWeight: FontWeight.bold, fontSize: 8.0, color: Colors.white);

  static TextStyle n08 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 8.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n09 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 9.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n10 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.bold,
    fontSize: 10.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n10v2 = const TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 10.0,
    color: Colors.black,
  );

  static TextStyle n11 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w600,
    fontSize: 11.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n12 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 12.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n12v2 = const TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 12.0,
    color: Colors.black,
  );

  static TextStyle b12 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w900,
    fontSize: 12.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n13 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 13.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n14 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 14.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n14v2 = const TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 14.0,
    color: Colors.black,
  );

  static TextStyle n14v4 = const TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14.0,
    color: Colors.black,
  );

  static TextStyle n18 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w600,
    fontSize: 18.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle b14 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w900,
    fontSize: 14.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n15 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 15.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n16 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 16.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );
  static TextStyle n145 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 14.5,
    color: Colors.black,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle n16v2 = const TextStyle(
    fontWeight: FontWeight.w300,
    fontSize: 16.0,
    color: Colors.black,
  );

  static TextStyle n17 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 17.0,
    color: Colors.black,
    letterSpacing: 0,
  );

  static TextStyle b16V2 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 16.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 1,
  );

  static TextStyle b16 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w600,
    fontSize: 16.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 1,
  );

  static TextStyle n20 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 20.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 1,
  );

  static TextStyle n24 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 24.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 1,
  );

  static TextStyle n42 = TextStyle(
    fontFamily: Platform.isAndroid ? notoSans : hiraginoKakuGothicPro,
    fontWeight: FontWeight.w300,
    fontSize: 42.0,
    color: Colors.black,
    height: 1,
    letterSpacing: 1,
  );
}
