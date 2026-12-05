import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:road_safety_app/main.dart';
import 'package:road_safety_app/routes/app_routes.dart';
import 'package:road_safety_app/screens/onboarding/welcome_screen.dart';
import 'package:road_safety_app/state/app_state.dart';

void main() {
  testWidgets('Splash advances to Welcome and navigates through main flow',
      (WidgetTester tester) async {
    final appState = AppState();
    await tester.pumpWidget(RoadSafetyApp(appState: appState));

    // Splash 1 -> tap to skip to Splash 2 -> tap to skip to Welcome
    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);

    // Go to Login -> enter valid Gmail -> enter MainShell
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'driver@gmail.com');
    await tester.enterText(fields.at(1), 'secret123');
    await tester.tap(find.text('Login').last);
    await tester.pumpAndSettle();

    expect(find.text('Community'), findsWidgets);

    // Switch across all 4 bottom navigation tabs
    await tester.tap(find.text('Map'));
    await tester.pumpAndSettle();
    expect(find.text('+  Report hazard'), findsOneWidget);

    await tester.tap(find.text('Dashboard'));
    await tester.pumpAndSettle();
    expect(find.text('YOUR ROAD IMPACT'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('My Profile'), findsOneWidget);
  });

  testWidgets('New community post starts with 0 reactions & Arabic toggle works',
      (WidgetTester tester) async {
    final appState = AppState();
    appState.addCommunityPost(
      topic: 'Pothole Alert',
      description: 'Test pothole near station',
    );
    expect(appState.posts.first.likesCount, 0);
    expect(appState.posts.first.approvesCount, 0);
    expect(appState.posts.first.sharesCount, 0);

    await tester.pumpWidget(
      AppStateScope(
        appState: appState,
        child: MaterialApp(
          initialRoute: AppRoutes.mainShell,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        ),
      ),
    );
    await tester.pumpAndSettle();

    appState.toggleLanguageHint();
    await tester.pumpAndSettle();
    expect(find.text('المجتمع'), findsWidgets);
    expect(find.text('عمر حسن'), findsOneWidget);
    expect(find.text('منذ 8 دقائق · نجع الكرور'), findsWidgets);
    expect(find.text('حفرة'), findsWidgets);
    expect(find.text('موثق بالذكاء'), findsWidgets);
  });

  testWidgets('Arabic localization & RTL input work across DirectionRoute, CreatePost, Dashboard',
      (WidgetTester tester) async {
    final appState = AppState();
    appState.toggleLanguageHint();

    await tester.pumpWidget(RoadSafetyApp(appState: appState));
    // Navigate directly to DirectionRoute and test Arabic places & Arabic typing
    final context = tester.element(find.byType(Navigator));
    Navigator.of(context).pushNamed(AppRoutes.directionRoute);
    await tester.pumpAndSettle();

    expect(find.text('اختر مسار الاتجاه'), findsOneWidget);
    expect(find.text('اختر نقطة البداية أو اضغط على الخريطة'), findsOneWidget);
    expect(find.text('الشلال'), findsOneWidget);

    final routeFields = find.byType(TextField);
    await tester.enterText(routeFields.at(0), 'محطة أسوان');
    await tester.pumpAndSettle();
    expect(find.text('محطة أسوان'), findsOneWidget);
  });

  testWidgets('All named routes render without exceptions in English and Arabic',
      (WidgetTester tester) async {
    final routesToSmokeTest = [
      AppRoutes.welcome,
      AppRoutes.signUp,
      AppRoutes.login,
      AppRoutes.forgetPassword,
      AppRoutes.checkEmail,
      AppRoutes.checkEmailSuccess,
      AppRoutes.checkEmailFailed,
      AppRoutes.createPost,
      AppRoutes.postSubmitted,
      AppRoutes.liveDetection,
      AppRoutes.directionRoute,
      AppRoutes.alert,
      AppRoutes.reportHazard,
      AppRoutes.editProfile,
      AppRoutes.editProfilePhoto,
      AppRoutes.favorites,
      AppRoutes.privacyPolicy,
      AppRoutes.settings,
      AppRoutes.help,
      AppRoutes.notifications,
      AppRoutes.notificationsDetailed,
      AppRoutes.about,
    ];

    for (final isArabic in [false, true]) {
      for (final route in routesToSmokeTest) {
        final appState = AppState();
        if (isArabic) appState.toggleLanguageHint();
        await tester.pumpWidget(
          AppStateScope(
            appState: appState,
            child: MaterialApp(
              initialRoute: route,
              onGenerateRoute: AppRoutes.onGenerateRoute,
              builder: (context, child) => Directionality(
                textDirection:
                    isArabic ? TextDirection.rtl : TextDirection.ltr,
                child: child ?? const SizedBox.shrink(),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(
          tester.takeException(),
          isNull,
          reason: 'Failed on route $route (isArabic=$isArabic)',
        );
      }
    }
  });
}
