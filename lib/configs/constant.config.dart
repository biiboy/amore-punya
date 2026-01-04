// ignore_for_file: constant_identifier_names

library constants;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const LOADING = 0;
const SUCCESS = 1;
const ERROR = 2;
const EMPTY = 3;

const GMT = 7;
const LIMIT_FILE_SIZE = 5;

const MAIN_COLOR = Color.fromARGB(255, 104, 25, 38);
const LIMIT_DIST = 100;

const BACKGROUND = Color(0xffffffff);

// ignore: non_constant_identifier_names
SystemUiOverlayStyle STYLE_DARK = SystemUiOverlayStyle.dark.copyWith(
    statusBarColor: BACKGROUND, systemNavigationBarColor: Colors.white);

// ignore: non_constant_identifier_names
SystemUiOverlayStyle STYLE_DARK_MAIN = SystemUiOverlayStyle.dark.copyWith(
    statusBarColor: Colors.transparent, systemNavigationBarColor: Colors.white);

// ignore: non_constant_identifier_names
SystemUiOverlayStyle STYLE_LIGHT = SystemUiOverlayStyle.light.copyWith(
    statusBarColor: MAIN_COLOR, systemNavigationBarColor: Colors.white);
