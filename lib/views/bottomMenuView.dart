import 'dart:io';

import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:amore_hris_android/controllers/bottomMenuController.dart';
import 'package:amore_hris_android/views/homeView.dart';
import 'package:amore_hris_android/views/profileView.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

// ignore: must_be_immutable
class BottomMenuView extends GetView<BottomMenuController> {
  const BottomMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller;
    //double wp = MediaQuery.of(context).size.width;
    // double hp = MediaQuery.of(context).size.height;

    return Obx(() => PopScope(
        canPop: false,
        onPopInvoked: (didPop) async {
          if (didPop) {
            return;
          }

          final timegap =
              DateTime.now().toUtc().toLocal().difference(c.preBackpress.value);
          final cantExit = timegap >= const Duration(seconds: 2);
          c.preBackpress(DateTime.now().toUtc().toLocal());

          if (cantExit) {
            Fluttertoast.showToast(
                msg: "tekan sekali lagi untuk keluar",
                toastLength: Toast.LENGTH_LONG,
                gravity: ToastGravity.BOTTOM,
                timeInSecForIosWeb: 1,
                textColor: Colors.white,
                backgroundColor: Colors.black,
                fontSize: 14);
          } else {
            exit(0);
          }
        },
        child: Scaffold(
            backgroundColor: BACKGROUND,
            bottomNavigationBar: Container(
              decoration: const BoxDecoration(
                  color: BACKGROUND,
                  border: Border(top: BorderSide(color: GRAY2, width: 1.0))),
              // /height: fH(Platform.isIOS ? 93 : 65, hp),
              child: Theme(
                  data: ThemeData(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                  ),
                  child: BottomNavigationBar(
                    showUnselectedLabels: true,
                    showSelectedLabels: true,
                    type: BottomNavigationBarType.fixed,
                    onTap: c.changePage,
                    currentIndex: c.tabIndex.value,
                    backgroundColor: GRAY0,
                    unselectedItemColor: GRAY4,
                    selectedItemColor: GRAY9,
                    unselectedLabelStyle: const TextStyle(
                        color: GRAY4, fontFamily: 'web', fontSize: 12),
                    selectedLabelStyle: const TextStyle(
                        color: GRAY9, fontFamily: 'web_bold', fontSize: 12),
                    items: [
                      BottomNavigationBarItem(
                        icon: Container(
                          margin: const EdgeInsets.only(top: 4, bottom: 2),
                          child: const Icon(
                            Icons.home_filled,
                            size: 24,
                          ),
                        ),
                        label: "Beranda",
                      ),
                      BottomNavigationBarItem(
                        icon: Container(
                          margin: const EdgeInsets.only(top: 4, bottom: 2),
                          child: const Icon(
                            Icons.account_circle,
                            size: 24,
                          ),
                        ),
                        label: "Profil",
                      ),
                    ],
                  )),
            ),
            body: Obx(() {
              switch (c.tabIndex.value) {
                case 0:
                  return const HomeView(); // Tidak perlu UniqueKey lagi
                case 1:
                  return const ProfileView();
                default:
                  return const HomeView();
              }
            }))));
  }
}
