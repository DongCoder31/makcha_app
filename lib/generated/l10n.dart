// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null, 'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false) ? locale.languageCode : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null, 'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Login`
  String get txt_login {
    return Intl.message(
      'Login',
      name: 'txt_login',
      desc: '',
      args: [],
    );
  }

  /// `Please log in!`
  String get txt_please_login {
    return Intl.message(
      'Please log in!',
      name: 'txt_please_login',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get txt_name {
    return Intl.message(
      'Name',
      name: 'txt_name',
      desc: '',
      args: [],
    );
  }

  /// `Please enter`
  String get txt_please_enter {
    return Intl.message(
      'Please enter',
      name: 'txt_please_enter',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get txt_join_membership {
    return Intl.message(
      'Sign Up',
      name: 'txt_join_membership',
      desc: '',
      args: [],
    );
  }

  /// `Would you like to sign up?`
  String get txt_would_you_like_member {
    return Intl.message(
      'Would you like to sign up?',
      name: 'txt_would_you_like_member',
      desc: '',
      args: [],
    );
  }

  /// `Easy Sign Up`
  String get txt_easy_membership {
    return Intl.message(
      'Easy Sign Up',
      name: 'txt_easy_membership',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get txt_password {
    return Intl.message(
      'Password',
      name: 'txt_password',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get txt_email {
    return Intl.message(
      'Email',
      name: 'txt_email',
      desc: '',
      args: [],
    );
  }

  /// `Find Password`
  String get txt_find_to_password {
    return Intl.message(
      'Find Password',
      name: 'txt_find_to_password',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your registration information!`
  String get txt_enter_membership_regis {
    return Intl.message(
      'Please enter your registration information!',
      name: 'txt_enter_membership_regis',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get txt_verfi_password {
    return Intl.message(
      'Confirm Password',
      name: 'txt_verfi_password',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get txt_phone_number {
    return Intl.message(
      'Phone Number',
      name: 'txt_phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Numbers only`
  String get txt_number_only {
    return Intl.message(
      'Numbers only',
      name: 'txt_number_only',
      desc: '',
      args: [],
    );
  }

  /// `Send Verification Code`
  String get txt_send_auth {
    return Intl.message(
      'Send Verification Code',
      name: 'txt_send_auth',
      desc: '',
      args: [],
    );
  }

  /// `Verification Code`
  String get txt_certificate_number {
    return Intl.message(
      'Verification Code',
      name: 'txt_certificate_number',
      desc: '',
      args: [],
    );
  }

  /// `Enter Verification Code`
  String get txt_certificate_input {
    return Intl.message(
      'Enter Verification Code',
      name: 'txt_certificate_input',
      desc: '',
      args: [],
    );
  }

  /// `Verify Code`
  String get txt_check_au {
    return Intl.message(
      'Verify Code',
      name: 'txt_check_au',
      desc: '',
      args: [],
    );
  }

  /// `Agreement`
  String get txt_agreement {
    return Intl.message(
      'Agreement',
      name: 'txt_agreement',
      desc: '',
      args: [],
    );
  }

  /// `I agree to the terms of service. (required)`
  String get txt_agree_to_the_service {
    return Intl.message(
      'I agree to the terms of service. (required)',
      name: 'txt_agree_to_the_service',
      desc: '',
      args: [],
    );
  }

  /// `Receive promotional emails or SMS (Optional)`
  String get txt_receive_email_of_SMS {
    return Intl.message(
      'Receive promotional emails or SMS (Optional)',
      name: 'txt_receive_email_of_SMS',
      desc: '',
      args: [],
    );
  }

  /// `Notification`
  String get txt_alarm {
    return Intl.message(
      'Notification',
      name: 'txt_alarm',
      desc: '',
      args: [],
    );
  }

  /// `My Car`
  String get txt_my_car {
    return Intl.message(
      'My Car',
      name: 'txt_my_car',
      desc: '',
      args: [],
    );
  }

  /// `My Information`
  String get txt_my_info {
    return Intl.message(
      'My Information',
      name: 'txt_my_info',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'vi'),
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ko'),
      Locale.fromSubtags(languageCode: 'vn'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
