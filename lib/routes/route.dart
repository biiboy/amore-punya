import 'dart:developer';

import 'package:amore_hris_android/controllers/attendanceCaptureController.dart';
import 'package:amore_hris_android/controllers/attendanceController.dart';
import 'package:amore_hris_android/controllers/attendanceForgotController.dart';
import 'package:amore_hris_android/controllers/attendanceRecordController.dart';
import 'package:amore_hris_android/controllers/bottomMenuController.dart';
import 'package:amore_hris_android/controllers/document/documentFormController.dart';
import 'package:amore_hris_android/controllers/document/documentListController.dart';
import 'package:amore_hris_android/controllers/education/educationFormController.dart';
import 'package:amore_hris_android/controllers/education/educationListController.dart';
import 'package:amore_hris_android/controllers/family/familyFormController.dart';
import 'package:amore_hris_android/controllers/family/familyListController.dart';
import 'package:amore_hris_android/controllers/finance/loan/loanDetailController.dart';
import 'package:amore_hris_android/controllers/finance/loan/loanFormController.dart';
import 'package:amore_hris_android/controllers/finance/loan/loanListController.dart';
import 'package:amore_hris_android/controllers/finance/reimbursement/reimbursementDetailController.dart';
import 'package:amore_hris_android/controllers/finance/reimbursement/reimbursementFormController.dart';
import 'package:amore_hris_android/controllers/finance/reimbursement/reimbursementListController.dart';
import 'package:amore_hris_android/controllers/loginController.dart';
import 'package:amore_hris_android/controllers/overtime/overtimeFormController.dart';
import 'package:amore_hris_android/controllers/overtime/overtimeListController.dart';
import 'package:amore_hris_android/controllers/password/changePasswordController.dart';
import 'package:amore_hris_android/controllers/password/emailPasswordController.dart';
import 'package:amore_hris_android/controllers/password/otpPasswordController.dart';
import 'package:amore_hris_android/controllers/password/resetPasswordController.dart';
import 'package:amore_hris_android/controllers/payslip/payslipDetailController.dart';
import 'package:amore_hris_android/controllers/payslip/payslipListController.dart';
import 'package:amore_hris_android/controllers/pdfController.dart';
import 'package:amore_hris_android/controllers/pinController.dart';
import 'package:amore_hris_android/controllers/profile/contactFormController.dart';
import 'package:amore_hris_android/controllers/profile/personalFormController.dart';
import 'package:amore_hris_android/controllers/reschedule/EmployeeSelectController.dart';
import 'package:amore_hris_android/controllers/reschedule/rescheduleFormController.dart';
import 'package:amore_hris_android/controllers/reschedule/rescheduleListController.dart';
import 'package:amore_hris_android/controllers/shiftadd/shiftAddDetailController.dart';
import 'package:amore_hris_android/controllers/shiftadd/shiftAddFormController.dart';
import 'package:amore_hris_android/controllers/shiftadd/shiftAddListController.dart';
import 'package:amore_hris_android/controllers/takeSelfieController.dart';
import 'package:amore_hris_android/controllers/timeOff/timeOffDetailController.dart';
import 'package:amore_hris_android/controllers/timeOff/timeOffFormController.dart';
import 'package:amore_hris_android/controllers/timeOff/timeOffListController.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:amore_hris_android/provider/normal.provider.dart';
import 'package:amore_hris_android/views/attendanceCaptureView.dart';
import 'package:amore_hris_android/views/attendanceForgotView.dart';
import 'package:amore_hris_android/views/attendanceRecordView.dart';
import 'package:amore_hris_android/views/attendanceView.dart';
import 'package:amore_hris_android/views/bottomMenuView.dart';
import 'package:amore_hris_android/views/document/documentFormView.dart';
import 'package:amore_hris_android/views/document/documentListView.dart';
import 'package:amore_hris_android/views/education/educationFormView.dart';
import 'package:amore_hris_android/views/education/educationListView.dart';
import 'package:amore_hris_android/views/family/familyFormView.dart';
import 'package:amore_hris_android/views/family/familyListView.dart';
import 'package:amore_hris_android/views/finance/financeView.dart';
import 'package:amore_hris_android/views/finance/loan/loanDetailView.dart';
import 'package:amore_hris_android/views/finance/loan/loanFormView.dart';
import 'package:amore_hris_android/views/finance/loan/loanListView.dart';
import 'package:amore_hris_android/views/finance/reimbursement/reimbursementDetailView.dart';
import 'package:amore_hris_android/views/finance/reimbursement/reimbursementFormView.dart';
import 'package:amore_hris_android/views/finance/reimbursement/reimbursementListView.dart';
import 'package:amore_hris_android/views/loginView.dart';
import 'package:amore_hris_android/views/overtime/overtimeDetailView.dart';
import 'package:amore_hris_android/views/overtime/overtimeFormView.dart';
import 'package:amore_hris_android/views/overtime/overtimeListView.dart';
import 'package:amore_hris_android/views/password/changePasswordView.dart';
import 'package:amore_hris_android/views/password/emailPasswordView.dart';
import 'package:amore_hris_android/views/password/otpPasswordView.dart';
import 'package:amore_hris_android/views/password/resetPasswordView.dart';
import 'package:amore_hris_android/views/payslip/PayslipDetailView.dart';
import 'package:amore_hris_android/views/payslip/PayslipListView.dart';
import 'package:amore_hris_android/views/pdfView.dart';
import 'package:amore_hris_android/views/pinView.dart';
import 'package:amore_hris_android/views/profile/contactFormView.dart';
import 'package:amore_hris_android/views/profile/personalFormView.dart';
import 'package:amore_hris_android/views/reschedule/EmployeeSelectView.dart';
import 'package:amore_hris_android/views/reschedule/rescheduleFormView.dart';
import 'package:amore_hris_android/views/reschedule/rescheduleListView.dart';
import 'package:amore_hris_android/views/shiftadd/shiftaddDetailView.dart';
import 'package:amore_hris_android/views/shiftadd/shiftaddFormView.dart';
import 'package:amore_hris_android/views/shiftadd/shiftaddListView.dart';
import 'package:amore_hris_android/views/takeSelfieView.dart';
import 'package:amore_hris_android/views/timeOff/timeOffDetailView.dart';
import 'package:amore_hris_android/views/timeOff/timeOffFormView.dart';
import 'package:amore_hris_android/views/timeOff/timeOffListView.dart';
import 'package:amore_hris_android/views/timeOff/timeOffView.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../controllers/overtime/overtimeDetailController.dart';

route() {
  var box = GetStorage();
  var token = box.read('_token');

  return [
    GetPage(
      name: '/splash',
      page: () => AnimatedSplashScreen(
        duration: 3000,
        splash: 'images/amore.png',
        splashIconSize: 225,
        nextRoute: token != null ? '/pin' : '/login',
        splashTransition: SplashTransition.fadeTransition,
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        nextScreen: Container(),
      ),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
        name: '/login',
        page: () => const LoginView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => NormalProvider());
          Get.put(LoginController(
            apiProvider: Get.find(),
          ));
        })),
    GetPage(
        name: '/password/email',
        page: () => const EmailPasswordView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => NormalProvider());
          Get.put(EmailPasswordController(
            normalProvider: Get.find(),
          ));
        })),
    GetPage(
        name: '/password/otp',
        page: () => const OtpPasswordView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => NormalProvider());
          Get.put(OtpPasswordController(
            normalProvider: Get.find(),
          ));
        })),
    GetPage(
        name: '/password/reset',
        page: () => const ResetPasswordView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => NormalProvider());
          Get.put(ResetPasswordController(
            normalProvider: Get.find(),
          ));
        })),
    GetPage(
        name: '/password/change',
        page: () => const ChangePasswordView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => NormalProvider());
          Get.put(ChangePasswordController(
            apiProvider: Get.find(),
          ));
        })),
    GetPage(
        name: '/pin',
        page: () => const PinView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(PinController(
            apiProvider: Get.find(),
          ));
        })),
    GetPage(
        name: '/home',
        page: () => const BottomMenuView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.put(BottomMenuController());
        })),
    GetPage(
        name: '/attendance',
        page: () => const AttendanceView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(AttendanceController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/attendance/capture',
        page: () => const AttendanceCaptureView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.put(AttendanceCaptureController());
        })),
    GetPage(
        name: '/attendance/record',
        page: () => const AttendanceRecordView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(AttendanceRecordController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/attendance/forgot',
        page: () => const AttendanceForgotView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(AttendanceForgotController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/profile/personal-details',
        page: () => const PersonalFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(PersonalFormController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/profile/contact-details',
        page: () => const ContactFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(ContactFormController(apiProvider: Get.find()));
        })),
    GetPage(
      name: '/time-off',
      page: () => const TimeOffView(),
      transition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
        name: '/time-off/list',
        page: () => const TimeOffListView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(TimeOffListController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/time-off/form',
        page: () => const TimeOffFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(TimeOffFormController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/time-off/detail',
        page: () => const TimeOffDetailView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.put(TimeOffDetailController());
        })),
    GetPage(
      name: '/finance',
      page: () => const FinanceView(),
      transition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
        name: '/reimbursement/list',
        page: () => const ReimbursementListView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(ReimbursementListController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/reimbursement/detail',
        page: () => const ReimbursementDetailView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.put(ReimbursementDetailController());
        })),
    GetPage(
        name: '/reimbursement/form',
        page: () => const ReimbursementFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(ReimbursementFormController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/overtime/list',
        page: () => const OvertimeListView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(OvertimeListController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/overtime/detail',
        page: () => const OvertimeDetailView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.put(OvertimeDetailController());
        })),
    GetPage(
        name: '/overtime/form',
        page: () => const OvertimeFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(OvertimeFormController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/shift-add/list',
        page: () => const ShiftAddListView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(ShiftAddListController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/shift-add/detail',
        page: () => const ShiftAddDetailView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.put(ShiftAddDetailController());
        })),
    GetPage(
        name: '/shift-add/form',
        page: () => const ShiftAddFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(ShiftAddFormController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/loan/list',
        page: () => const LoanListView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(LoanListController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/loan/detail',
        page: () => const LoanDetailView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.put(LoanDetailController());
        })),
    GetPage(
        name: '/loan/form',
        page: () => const LoanFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(LoanFormController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/payslip/list',
        page: () => const PayslipListView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(PayslipListController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/payslip/detail',
        page: () => const PayslipDetailView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.put(PayslipDetailController());
        })),
    GetPage(
        name: '/take-selfie',
        page: () => const TakeSelfieView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(TakeSelfieController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/document/list',
        page: () => const DocumentListView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(DocumentListController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/document/form',
        page: () => const DocumentFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(DocumentFormController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/family/list',
        page: () => const FamilyListView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(FamilyListController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/family/form',
        page: () => const FamilyFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(FamilyFormController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/education/list',
        page: () => const EducationListView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(EducationListController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/education/form',
        page: () => const EducationFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(EducationFormController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/reschedule/list',
        page: () => const RescheduleListView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(RescheduleListController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/reschedule/form',
        page: () => const RescheduleFormView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(RescheduleFormController(apiProvider: Get.find()));
        })),
    GetPage(
        name: '/employee/select',
        page: () => const EmployeeSelectView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.lazyPut(() => ApiProvider());
          Get.put(EmployeeSelectController(
            apiProvider: Get.find(),
          ));
        })),
    GetPage(
        name: '/pdf',
        page: () => PdfView(),
        transition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 500),
        binding: BindingsBuilder(() {
          Get.put(PdfController());
        })),
  ];
}

class MyMiddelware extends GetMiddleware {
  @override
  GetPage? onPageCalled(GetPage? page) {
    log(page!.name.toString());
    return super.onPageCalled(page);
  }
}
