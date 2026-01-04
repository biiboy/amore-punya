import 'dart:convert';
import 'dart:math';

import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:url_launcher/url_launcher.dart';

showToast(String message, {bool success = false, String title = "Kesalahan"}) {
  Get.snackbar(title, message,
      backgroundColor: success ? GREEN6 : RED6, colorText: WHITE);
}

tryDelay(int dur) async {
  await Future.delayed(Duration(seconds: dur));
}

String convertToIdr(dynamic number, int decimalDigit) {
  NumberFormat currencyFormatter = NumberFormat.currency(
    locale: 'id',
    symbol: 'Rp ',
    decimalDigits: decimalDigit,
  );

  if (number < 0) {
    return "- ${currencyFormatter.format(number * -1)}";
  }

  return currencyFormatter.format(number);
}

String formatNumber(int number) {
  final formatter =
      NumberFormat.currency(symbol: '', locale: 'id', decimalDigits: 0);
  return formatter.format(number);
}

String convertToIdrForm(dynamic number, int decimalDigit) {
  NumberFormat currencyFormatter = NumberFormat.currency(
    locale: 'id',
    symbol: 'Rp. ',
    decimalDigits: decimalDigit,
  );

  if (number < 0) {
    return "- ${currencyFormatter.format(number * -1)}";
  }

  return currencyFormatter.format(number);
}

hexStringToColor(String hexColor) {
  hexColor = hexColor.toUpperCase().replaceAll("#", "");
  if (hexColor.length == 6) {
    hexColor = "FF$hexColor";
  }
  return Color(int.parse(hexColor, radix: 16));
}

bool equalsIgnoreCase(String? string1, String? string2) {
  return string1?.toLowerCase() == string2?.toLowerCase();
}

String formatDuration(int totalSeconds) {
  final duration = Duration(seconds: totalSeconds);
  final hours = duration.inHours;
  final minutes = duration.inMinutes;
  final seconds = totalSeconds % 60;

  final hoursString = '$hours'.padLeft(2, '0');
  final minutesString = '$minutes'.padLeft(2, '0');
  final secondsString = '$seconds'.padLeft(2, '0');
  return hours == 0
      ? '$minutesString:$secondsString'
      : '$hoursString:$minutesString:$secondsString';
}

String formatDuration2(int totalSeconds) {
  final duration = Duration(seconds: totalSeconds);
  final hours = duration.inHours;
  final minutes = duration.inMinutes;
  final seconds = totalSeconds % 60;

  return hours == 0 && minutes == 0
      ? '$seconds detik'
      : hours == 0
          ? '$minutes menit $seconds detik'
          : '$hours jam $minutes menit $seconds detik';
}

Future<int> showConfirm({required String message}) async {
  var result = await Get.defaultDialog(
    title: 'Konfirmasi',
    middleText: message,
    confirm: ElevatedButton(
      onPressed: () {
        Get.back(result: 1);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: MAIN_COLOR,
        textStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      child: const Text(
        'Ya',
        style: TextStyle(color: WHITE),
      ),
    ),
    cancel: ElevatedButton(
      onPressed: () {
        Get.back(result: 0);
      },
      child: const Text('Tidak'),
    ),
  );

  return result;
}

Future<int> confirmPassword({required String message}) async {
  var result = await Get.defaultDialog(
    title: 'Konfirmasi',
    middleText: message,
    confirm: ElevatedButton(
      onPressed: () {
        Get.back(result: 1);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: MAIN_COLOR,
        textStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      child: const Text(
        'Ya',
        style: TextStyle(color: WHITE),
      ),
    ),
    cancel: ElevatedButton(
      onPressed: () {
        Get.back(result: 0);
      },
      child: const Text('Tidak'),
    ),
  );

  return result;
}

Future<Position> currentPosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return Future.error('Layanan lokasi tidak diaktifkan.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return Future.error('Izin lokasi ditolak.');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    return Future.error('Izin lokasi ditolak secara permanen.');
  }

  return await Geolocator.getCurrentPosition();
}

Future<String> geocodingCoordinate(String lat, String lng) async {
  try {
    String url =
        "https://nominatim.openstreetmap.org/reverse?format=jsonv2&lat=$lat&lon=$lng&zoom=18";

    final response = await http.get(Uri.parse(url));
    var responseData = json.decode(response.body);

    return responseData["display_name"];
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
    return "";
  }
}

double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
  const double radiusOfEarthKm = 6371.0;
  double dLat = _degreesToRadians(lat2 - lat1);
  double dLon = _degreesToRadians(lon2 - lon1);

  double a = sin(dLat / 2) * sin(dLat / 2) +
      cos(_degreesToRadians(lat1)) *
          cos(_degreesToRadians(lat2)) *
          sin(dLon / 2) *
          sin(dLon / 2);

  double c = 2 * atan2(sqrt(a), sqrt(1 - a));

  double distanceKm = radiusOfEarthKm * c;
  return distanceKm * 1000; // Konversi dari kilometer ke meter
}

double _degreesToRadians(double degrees) {
  return degrees * pi / 180;
}

Future<String> convertImageUrlToBase64(String imageUrl) async {
  print(imageUrl);
  final response = await http.get(Uri.parse(imageUrl));

  if (response.statusCode == 200) {
    final bytes = response.bodyBytes;
    String base64Image = base64Encode(bytes);
    return base64Image;
  } else {
    return "";
  }
}

bool isDateInThePast(String inputDate) {
  DateTime input = DateTime.parse(inputDate);
  DateTime now = DateTime.now();
  DateTime today = DateTime(now.year, now.month, now.day);

  return input.isBefore(today);
}

String formatDate(String dateString) {
  try {
    DateTime date = DateTime.parse(dateString);
    return DateFormat('d MMMM y', 'id').format(date);
  } catch (e) {
    return "-";
  }
}

String formatDate2(String date) {
  DateTime parsedDate = DateFormat('yyyy-MM-dd').parse(date);
  return DateFormat('dd-MMM-yy').format(parsedDate);
}

Future<void> openUrl(String url) async {
  try {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  } catch (e) {
    showToast(e.toString());
  }
}

Future<void> downloadFile(String url) async {
  Dio dio = Dio();
  try {
    final dir = await getApplicationDocumentsDirectory();
    String fileExtension = getFileExtension(url);
    String randomFileName = generateTimestampFileName(fileExtension);
    String savePath = "${dir.path}/$randomFileName";

    await dio.download(
      url,
      savePath,
      onReceiveProgress: (received, total) {
        if (kDebugMode) {
          print(received / total);
        }
      },
    );

    showToast("File diunduh ke $savePath",
        success: true, title: "Unduhan berhasil");
  } catch (e) {
    showToast("Gagal mengunduh file: $e");
  }
}

String generateTimestampFileName(String extension) {
  var timestamp =
      DateTime.now().toUtc().toLocal().millisecondsSinceEpoch.toString();
  return "$timestamp$extension";
}

String getFileExtension(String url) {
  return ".${url.split('.').last.split('?').first}";
}

String _capitalizeEachWord(String text) {
  return text
      .split(' ')
      .map((word) =>
          word.isNotEmpty ? word[0].toUpperCase() + word.substring(1) : '')
      .join(' ');
}

String formatTime(String time) {
  // Memisahkan string berdasarkan karakter ':'
  List<String> parts = time.split(':');

  // Memastikan memiliki setidaknya 2 bagian (jam dan menit)
  if (parts.length >= 2) {
    return '${parts[0]}:${parts[1]}'; // Menggabungkan jam dan menit
  }

  // Jika format input tidak valid, kembalikan string asli
  return time;
}

Map<String, dynamic> extractDateAndMonth(String isoDateString) {
  // Parse ISO8601 string menjadi DateTime
  DateTime dateTime = DateTime.parse(isoDateString).toLocal();

  // Ambil tanggal sebagai integer
  int dateAsInteger = int.parse(DateFormat('d').format(dateTime));

  // Format bulan dalam 3 huruf bahasa Indonesia
  var indonesianLocale = 'id_ID';
  String monthInIndonesian = DateFormat.MMM(indonesianLocale).format(dateTime);

  return {
    'dateAsInteger': dateAsInteger,
    'monthInIndonesian': monthInIndonesian,
  };
}

String calculateTimeDifference(String start, String end) {
  // Parsing string ke dalam format TimeOfDay
  List<int> startParts = start.split(':').map(int.parse).toList();
  List<int> endParts = end.split(':').map(int.parse).toList();

  Duration startDuration = Duration(
      hours: startParts[0], minutes: startParts[1], seconds: startParts[2]);
  Duration endDuration =
      Duration(hours: endParts[0], minutes: endParts[1], seconds: endParts[2]);

  // Hitung selisih waktu
  Duration difference = endDuration - startDuration;

  int hours = difference.inHours;
  int minutes = difference.inMinutes.remainder(60);
  int seconds = difference.inSeconds.remainder(60);

  // Format output
  List<String> parts = [];
  if (hours > 0) parts.add('$hours jam');
  if (minutes > 0) parts.add('$minutes menit');
  if (seconds > 0 || parts.isEmpty) parts.add('$seconds detik');

  return parts.join(' ');
}

String htmlToText(String htmlString) {
  var document = html_parser.parse(htmlString);
  return document.body?.text ?? "";
}

String formatDateTime(String dateTimeString, {int addition = 0}) {
  // Parse string ke DateTime
  DateTime dateTime = DateTime.parse(dateTimeString);

  // Tambahkan offset waktu (seperti UTC offset)
  dateTime = dateTime.add(Duration(hours: addition));

  // Daftar nama bulan dalam bahasa Indonesia
  List<String> bulan = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember'
  ];

  // Format tanggal: DD Bulan YYYY
  String tanggal = dateTime.day.toString().padLeft(2, '0');
  String namaBulan = bulan[dateTime.month - 1]; // Index dimulai dari 0
  String tahun = dateTime.year.toString();

  // Format waktu: HH:MM
  String jam = dateTime.hour.toString().padLeft(2, '0');
  String menit = dateTime.minute.toString().padLeft(2, '0');

  // Gabungkan format tanggal dan waktu
  return "$tanggal $namaBulan $tahun $jam:$menit";
}
