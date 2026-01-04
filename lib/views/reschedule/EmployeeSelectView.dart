import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/attendanceRecordController.dart';
import 'package:amore_hris_android/controllers/reschedule/EmployeeSelectController.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class EmployeeSelectView extends GetView<EmployeeSelectController> {
  const EmployeeSelectView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller; // Inisialisasi controller

    return Obx(() => Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            title: const Text(
              'Pilih Karyawan',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 16.0), // Padding di sekeliling body
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  child: TextField(
                    cursorColor: MAIN_COLOR,
                    style: TextStyle(
                      fontFamily: "web_bold",
                      fontSize: 15,
                      color: GRAY6,
                    ),
                    autofocus: true,
                    decoration: InputDecoration(
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: MAIN_COLOR),
                      ),
                      hintText: ' Cari karyawan disini...',
                      hintStyle: TextStyle(
                        fontFamily: "web",
                        fontSize: 14,
                        color: GRAY6,
                      ),
                    ),
                    onChanged: c.onSearchChanged,
                  ),
                ),
                const SizedBox(height: 16), // Jarak antara tombol dan daftar
                Expanded(
                  child: SmartRefresher(
                      controller: controller.refreshController,
                      enablePullDown: true,
                      enablePullUp:
                          controller.currentPage.value < c.totalPage.value,
                      onRefresh: controller.onRefresh,
                      onLoading: controller.onLoading,
                      child: c.oLoading.value
                          ? Center(
                              child: SpinKitCircle(
                              color: MAIN_COLOR,
                              size: 30,
                            ))
                          : c.employeeList.isEmpty && !c.oLoading.value
                              ? Center(child: Text("Tidak ada pegawai di sini"))
                              : ListView.builder(
                                  itemCount: c.employeeList.length,
                                  itemBuilder: (context, index) {
                                    final item = c.employeeList[index];
                                    return item['id'].toString() ==
                                            c.userId.value
                                        ? Container()
                                        : Container(
                                            decoration: const BoxDecoration(
                                                border: Border(
                                                    bottom: BorderSide(
                                                        color: GRAY2,
                                                        width: 1.0))),
                                            child: ListTile(
                                              onTap: () => {
                                                Get.back(result: {
                                                  'branch': item['branch'],
                                                  'employee': item['name'],
                                                  'id': item['id']
                                                })
                                              },
                                              title: Text(item['name']),
                                              subtitle: item['branch'] != ''
                                                  ? Text(item['branch'])
                                                  : null,
                                              trailing:
                                                  Icon(Icons.arrow_forward_ios),
                                            ));
                                  },
                                )),
                ),
              ],
            ),
          ),
        ));
  }
}
