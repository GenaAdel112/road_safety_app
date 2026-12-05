import 'package:flutter/material.dart';
import 'package:road_safety_app/state/app_state.dart';

class AppStrings {
  const AppStrings._();

  static bool isAr(BuildContext context) => AppStateScope.of(context).isArabicHint;

  static String t(BuildContext context, String en, String ar) =>
      isAr(context) ? ar : en;

  static String byBool(bool isArabic, String en, String ar) =>
      isArabic ? ar : en;

  // Navigation & App Bar
  static String road(bool ar) => ar ? 'سلامة ' : 'Road ';
  static String safety(bool ar) => ar ? 'الطريق' : 'Safety';
  static String navCommunity(bool ar) => ar ? 'المجتمع' : 'Community';
  static String navMap(bool ar) => ar ? 'الخريطة' : 'Map';
  static String navDashboard(bool ar) => ar ? 'لوحة التحكم' : 'Dashboard';
  static String navProfile(bool ar) => ar ? 'حسابي' : 'Profile';

  // Welcome & Auth
  static String login(bool ar) => ar ? 'تسجيل الدخول' : 'Login';
  static String signUp(bool ar) => ar ? 'إنشاء حساب' : 'Sign Up';
  static String newAccount(bool ar) => ar ? 'حساب جديد' : 'New Account';
  static String hello(bool ar) => ar ? 'مرحبًا!' : 'Hello!';
  static String welcome(bool ar) => ar ? 'أهلًا بك' : 'Welcome';
  static String fullName(bool ar) => ar ? 'الاسم الكامل' : 'Full name';
  static String password(bool ar) => ar ? 'كلمة المرور' : 'Password';
  static String email(bool ar) => ar ? 'البريد الإلكتروني' : 'Email';
  static String emailOrPhone(bool ar) =>
      ar ? 'البريد الإلكتروني أو رقم الهاتف' : 'Email or Phone Number';
  static String phoneNumber(bool ar) => ar ? 'رقم الهاتف' : 'Phone Number';
  static String dateOfBirth(bool ar) => ar ? 'تاريخ الميلاد' : 'Date Of Birth';
  static String city(bool ar) => ar ? 'المدينة' : 'City';
  static String forgetPassword(bool ar) =>
      ar ? 'نسيت كلمة المرور؟' : 'Forget Password?';
  static String forgetPasswordTitle(bool ar) =>
      ar ? 'نسيت كلمة المرور' : 'Forget Password';
  static String resetPassword(bool ar) =>
      ar ? 'إعادة تعيين كلمة المرور' : 'Reset Password';
  static String oldPassword(bool ar) =>
      ar ? 'كلمة المرور القديمة' : 'Old Password';
  static String newPassword(bool ar) =>
      ar ? 'كلمة المرور الجديدة' : 'New Password';
  static String confirmNewPassword(bool ar) =>
      ar ? 'تأكيد كلمة المرور الجديدة' : 'Confirm New Password';
  static String yourEmail(bool ar) => ar ? 'بريدك الإلكتروني' : 'Your Email';
  static String sendEmailVerification(bool ar) =>
      ar ? 'إرسال رمز التحقق' : 'Send Email Verification';
  static String orContinueWith(bool ar) =>
      ar ? 'أو المتابعة باستخدام' : 'or continue with';
  static String alreadyHaveAccount(bool ar) =>
      ar ? 'لديك حساب بالفعل؟ ' : 'already have an account? ';
  static String dontHaveAccount(bool ar) =>
      ar ? 'ليس لديك حساب؟ ' : "Don't have an account? ";
  static String rememberedPassword(bool ar) =>
      ar ? 'تذكرت كلمة المرور؟ ' : 'Remembered your password? ';
  static String checkInbox(bool ar) =>
      ar ? 'تحقق من بريدك الوارد' : 'Check your inbox';
  static String otpSubtitle(bool ar) => ar
      ? 'أرسلنا رسالة تحقق إلى بريدك الإلكتروني\nأدخل الرمز المكون من 6 أرقام للتأكيد\nتنتهي الصلاحية خلال 15 دقيقة.'
      : 'We sent a verification message to your Email\nType the 6 Digits Code to confirm\nExpires in 15 minutes.';
  static String resendCode(bool ar) =>
      ar ? 'إعادة إرسال الرمز!' : 'Resend Code!';
  static String codeSuccess(bool ar) => ar ? 'تم التحقق بنجاح!' : 'Code Success!';
  static String codeFailed(bool ar) => ar ? 'فشل التحقق!' : 'Code Failed!';

  // Community
  static String nearbyUpdates(bool ar) =>
      ar ? 'التحديثات القريبة' : 'NEARBY UPDATES';
  static String postButton(bool ar) => ar ? '+ منشور' : '+ Post';
  static String searchHazards(bool ar) =>
      ar ? 'ابحث عن المخاطر أو المواقع' : 'Search hazards or locations';
  static String createPost(bool ar) => ar ? 'إنشاء منشور' : 'Create Post';
  static String topic(bool ar) => ar ? 'الموضوع' : 'Topic';
  static String shareRoadUpdate(bool ar) =>
      ar ? 'شارك تحديثًا عن الطريق' : 'Share a road update';
  static String addPhotoGallery(bool ar) =>
      ar ? 'إضافة صورة من المعرض' : 'Add Photo from Gallary';
  static String openCamera(bool ar) => ar ? 'فتح الكاميرا' : 'Open Camera';
  static String publishPost(bool ar) => ar ? 'نشر المنشور' : 'Publish Post';
  static String postSubmitted(bool ar) =>
      ar ? 'تم إرسال المنشور' : 'Post Submitted';
  static String hazardRecordCreated(bool ar) =>
      ar ? 'تم إنشاء سجل الخطر' : 'Hazard Record Created';
  static String returnToMap(bool ar) =>
      ar ? 'العودة إلى الخريطة' : 'Return to Map';

  // Map & Reports
  static String reportHazard(bool ar) =>
      ar ? 'الإبلاغ عن خطر' : 'Report hazard';
  static String viewCommunity(bool ar) =>
      ar ? 'عرض المجتمع' : 'View Community';
  static String confirmed(bool ar) => ar ? 'تم التأكيد' : 'Confirmed';
  static String confirm(bool ar) => ar ? 'تأكيد' : 'Confirm';
  static String liveDetectionResult(bool ar) =>
      ar ? 'نتيجة الكشف المباشر' : 'Live Detection Result';
  static String selectDirectionRoute(bool ar) =>
      ar ? 'اختر مسار الاتجاه' : 'Select Direction Route';
  static String slowDown(bool ar) => ar ? 'تمهّل!!!' : 'SLOW DOWN!!!';
  static String hazardDetected(bool ar) => ar
      ? 'تم رصد خطر.\nعلى بعد 60 مترًا.'
      : 'Hazard detected.\nComing in 60m.';

  // Profile, Dashboard, Notifications, About
  static String myProfile(bool ar) => ar ? 'ملفي الشخصي' : 'My Profile';
  static String editProfile(bool ar) => ar ? 'تعديل الملف الشخصي' : 'Edit Profile';
  static String profilePhoto(bool ar) => ar ? 'الصورة الشخصية' : 'Profile Photo';
  static String favorites(bool ar) => ar ? 'المفضلة' : 'Favorites';
  static String privacyPolicy(bool ar) =>
      ar ? 'سياسة الخصوصية' : 'Privacy Policy';
  static String settings(bool ar) => ar ? 'الإعدادات' : 'Settings';
  static String help(bool ar) => ar ? 'المساعدة' : 'Help';
  static String logout(bool ar) => ar ? 'تسجيل الخروج' : 'Logout';
  static String notifications(bool ar) => ar ? 'الإشعارات' : 'Notifications';
  static String aboutRoadSafety(bool ar) =>
      ar ? 'عن سلامة الطريق' : 'About RoadSafety';


  static String hazardType(bool ar, String raw) {
    if (!ar) return raw;
    return switch (raw.trim().toLowerCase()) {
      'pothole' || 'pothole alert' => 'حفرة',
      'speed bump' || 'speed_bump' => 'مطب صناعي',
      'ai verified' => 'موثق بالذكاء',
      'others' => 'أخرى',
      _ => raw,
    };
  }

  static String severityLabel(bool ar, String raw) {
    if (!ar) return raw;
    return switch (raw.trim().toUpperCase()) {
      'HIGH SEVERITY' => 'خطورة عالية',
      'MODERATE' => 'خطورة متوسطة',
      _ => raw,
    };
  }

  static String resolutionStatus(bool ar, String raw) {
    if (!ar) return raw;
    return switch (raw.trim().toLowerCase()) {
      'active · unresolved' => 'نشط · قيد المعالجة',
      'approved' => 'معتمد',
      'pending' => 'قيد الانتظار',
      'pending review' => 'قيد المراجعة',
      _ => raw,
    };
  }

  static String verificationSource(bool ar, String raw) {
    if (!ar) return raw;
    return switch (raw.trim().toLowerCase()) {
      'cnn + motion verified' => 'موثق بالرؤية الحاسوبية والحركة',
      'community report · pending review' => 'بلاغ مجتمعي · قيد المراجعة',
      _ => raw,
    };
  }

  static String distanceText(bool ar, String raw) {
    if (!ar) return raw;
    return raw.replaceAll(RegExp(r'\s*m\b'), ' م');
  }

  static String locationLabel(bool ar, String raw) {
    if (!ar) return raw;
    return switch (raw.trim()) {
      'Aswan' => 'أسوان',
      'Abbas Fareed St, Aswan' => 'شارع عباس فريد، أسوان',
      'Nagaa Al Karur, Aswan' => 'نجع الكرور، أسوان',
      'Corniche El Nil, Aswan' => 'كورنيش النيل، أسوان',
      'El - Safa · nearby' => 'الصفا · قريب منك',
      'Nasr Road' => 'طريق النصر',
      'Makram Ebeid' => 'مكرم عبيد',
      'Abbas El Akkad' => 'عباس العقاد',
      'Nagaa Al Karur' => 'نجع الكرور',
      'Abbas Fareed' => 'عباس فريد',
      _ => raw,
    };
  }

  static String timeAgoLabel(bool ar, String raw) {
    if (!ar) return raw;
    return switch (raw.trim().toLowerCase()) {
      'just now' => 'الآن',
      '8 min ago' => 'منذ 8 دقائق',
      '24 min ago' => 'منذ 24 دقيقة',
      _ => raw,
    };
  }
}
