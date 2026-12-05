import 'package:flutter/material.dart';
import 'package:road_safety_app/data/road_safety_repository.dart';
import 'package:road_safety_app/models/community_post_model.dart';
import 'package:road_safety_app/models/faq_item_model.dart';
import 'package:road_safety_app/models/hazard_model.dart';
import 'package:road_safety_app/models/notification_model.dart';
import 'package:road_safety_app/models/route_place_model.dart';
import 'package:road_safety_app/models/user_model.dart';

class AppState extends ChangeNotifier {
  AppState({RoadSafetyRepository? repository})
      : _repository = repository ?? const MockRoadSafetyRepository() {
    _user = _repository.getInitialUser();
    _posts = _repository.getCommunityPosts();
    _hazards = _repository.getHazards();
    _recentDetections = _repository.getDashboardRecentDetections();
    _notifications = _repository.getNotifications();
    _recentPlaces = _repository.getRecentPlaces();
    _helpFaqs = _repository.getHelpFaqs();
  }

  final RoadSafetyRepository _repository;

  late UserModel _user;
  late List<CommunityPostModel> _posts;
  late List<HazardModel> _hazards;
  late List<HazardModel> _recentDetections;
  late List<NotificationModel> _notifications;
  late List<RoutePlaceModel> _recentPlaces;
  late List<FaqItemModel> _helpFaqs;

  bool _isDarkMode = false;
  bool _isArabicHint = false;
  int _currentTabIndex = 0;

  // Settings toggles matching Settings screen
  bool nearbyHazardAlerts = true;
  bool visionDetection = true;
  bool motionVerification = true;
  bool lowDataMode = false;
  bool anonymizeHazardReports = true;
  bool showVerifiedBadge = true;
  bool locationHistory = false;

  // Last submitted record info for Post Submitted screen
  String lastSubmittedRecordId = '#RS-4821';
  String lastSubmittedType = 'Pothole';
  String lastSubmittedLocation = 'Abbas Fareed St, Aswan';

  UserModel get user => _user;
  List<CommunityPostModel> get posts => List.unmodifiable(_posts);
  List<HazardModel> get hazards => List.unmodifiable(_hazards);
  List<HazardModel> get favoriteHazards =>
      _hazards.where((h) => h.isFavorite).toList(growable: false);
  List<HazardModel> get recentDetections =>
      List.unmodifiable(_recentDetections);
  List<NotificationModel> get notifications =>
      List.unmodifiable(_notifications);
  List<RoutePlaceModel> get recentPlaces => List.unmodifiable(_recentPlaces);
  List<FaqItemModel> get helpFaqs => List.unmodifiable(_helpFaqs);

  bool get isDarkMode => _isDarkMode;
  bool get isArabicHint => _isArabicHint;
  int get currentTabIndex => _currentTabIndex;
  int get unreadNotificationsCount =>
      _notifications.where((n) => !n.isRead).length;

  void setTabIndex(int index) {
    if (_currentTabIndex == index) return;
    _currentTabIndex = index;
    notifyListeners();
  }

  void toggleThemeMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void toggleLanguageHint() {
    _isArabicHint = !_isArabicHint;
    notifyListeners();
  }

  void login({required String identifier, required String password}) {
    final trimmed = identifier.trim();
    if (trimmed.isNotEmpty) {
      _user = _user.copyWith(
        email: trimmed.contains('@') ? trimmed : _user.email,
        phoneNumber: trimmed.contains('@') ? _user.phoneNumber : trimmed,
        password: password,
      );
    }
    _currentTabIndex = 0;
    notifyListeners();
  }

  void signUp({
    required String fullName,
    required String password,
    required String email,
    required String phoneNumber,
    required String dateOfBirth,
    required String city,
  }) {
    _user = _user.copyWith(
      fullName: fullName.trim().isEmpty ? 'Your Name' : fullName.trim(),
      password: password,
      email: email.trim(),
      phoneNumber: phoneNumber.trim(),
      dateOfBirth: dateOfBirth.trim(),
      city: city.trim(),
    );
    _currentTabIndex = 0;
    notifyListeners();
  }

  void updateProfile({
    required String fullName,
    required String password,
    required String email,
    required String phoneNumber,
    required String city,
  }) {
    _user = _user.copyWith(
      fullName: fullName.trim(),
      password: password,
      email: email.trim(),
      phoneNumber: phoneNumber.trim(),
      city: city.trim(),
    );
    notifyListeners();
  }

  void updateProfilePhoto(String? assetPath) {
    if (assetPath == null) {
      _user = _user.copyWith(clearAvatar: true);
    } else {
      _user = _user.copyWith(avatarAssetPath: assetPath);
    }
    notifyListeners();
  }

  void toggleLikePost(String postId) {
    _posts = _posts.map((post) {
      if (post.id != postId) return post;
      final nextLiked = !post.isLiked;
      return post.copyWith(
        isLiked: nextLiked,
        likesCount: post.likesCount + (nextLiked ? 1 : -1),
      );
    }).toList();
    notifyListeners();
  }

  void toggleApprovePost(String postId) {
    _posts = _posts.map((post) {
      if (post.id != postId) return post;
      final nextApproved = !post.isApproved;
      return post.copyWith(
        isApproved: nextApproved,
        approvesCount: post.approvesCount + (nextApproved ? 1 : -1),
      );
    }).toList();
    notifyListeners();
  }

  void incrementSharePost(String postId) {
    _posts = _posts.map((post) {
      if (post.id != postId) return post;
      return post.copyWith(sharesCount: post.sharesCount + 1);
    }).toList();
    notifyListeners();
  }

  void addCommunityPost({
    required String topic,
    required String description,
    String? imageAssetPath,
  }) {
    final normalizedTag = topic == 'Pothole Alert'
        ? 'Pothole'
        : topic == 'Speed Bump'
            ? 'Speed bump'
            : 'Others';
    final initials = _computeInitials(_user.fullName);
    final isDefaultName = _user.fullName == 'Your Name';
    final cityName = _user.city.isEmpty ? 'Aswan' : _user.city;
    final newPost = CommunityPostModel(
      id: 'post_${DateTime.now().millisecondsSinceEpoch}',
      authorInitials: initials,
      authorName: isDefaultName ? 'Driver User' : _user.fullName,
      authorNameAr: isDefaultName ? 'سائق سلامة الطريق' : _user.fullName,
      timeAgo: 'Just now',
      timeAgoAr: 'الآن',
      location: cityName,
      tag: normalizedTag,
      description: description.trim(),
      imageAssetPath: imageAssetPath,
      likesCount: 0,
      approvesCount: 0,
      sharesCount: 0,
    );
    _posts = [newPost, ..._posts];
    lastSubmittedRecordId = '#RS-${4821 + _posts.length}';
    lastSubmittedType = normalizedTag;
    lastSubmittedLocation = 'Abbas Fareed St, Aswan';
    notifyListeners();
  }

  void submitHazardReport({
    required String hazardType,
    required String location,
    required String description,
    String? imageAssetPath,
  }) {
    final nextNumber = 4821 + _hazards.length;
    final newHazard = HazardModel(
      id: 'RS-$nextNumber',
      type: hazardType,
      severityLabel: hazardType == 'Pothole' ? 'HIGH SEVERITY' : 'MODERATE',
      distanceText: '95 m',
      distanceTextAr: '95 م',
      location: location.trim(),
      confidencePercent: 92,
      verificationSource: 'Community report · Pending review',
      verificationSourceAr: 'بلاغ مجتمعي · قيد المراجعة',
      resolutionStatus: 'Pending review',
      resolutionStatusAr: 'قيد المراجعة',
      mapPosition: const Offset(0.42, 0.34),
      isHighSeverity: hazardType == 'Pothole',
      isConfirmed: false,
      description: description.trim(),
      imageAssetPath: imageAssetPath,
    );
    _hazards = [newHazard, ..._hazards];
    _recentDetections = [newHazard, ..._recentDetections];
    lastSubmittedRecordId = '#RS-$nextNumber';
    lastSubmittedType = hazardType;
    lastSubmittedLocation = location.trim();
    notifyListeners();
  }

  void toggleConfirmHazard(String hazardId) {
    _hazards = _hazards.map((hazard) {
      if (hazard.id != hazardId) return hazard;
      return hazard.copyWith(isConfirmed: !hazard.isConfirmed);
    }).toList();
    notifyListeners();
  }

  void markNotificationRead(String notificationId) {
    _notifications = _notifications.map((n) {
      if (n.id != notificationId) return n;
      return n.copyWith(isRead: true);
    }).toList();
    notifyListeners();
  }

  void toggleSetting(String key, bool value) {
    switch (key) {
      case 'nearbyHazardAlerts':
        nearbyHazardAlerts = value;
      case 'visionDetection':
        visionDetection = value;
      case 'motionVerification':
        motionVerification = value;
      case 'lowDataMode':
        lowDataMode = value;
      case 'anonymizeHazardReports':
        anonymizeHazardReports = value;
      case 'showVerifiedBadge':
        showVerifiedBadge = value;
      case 'locationHistory':
        locationHistory = value;
    }
    notifyListeners();
  }

  void resetForLogout() {
    _currentTabIndex = 0;
    notifyListeners();
  }

  String _computeInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'RS';
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState appState,
    required super.child,
  }) : super(notifier: appState);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in context.');
    return scope!.notifier!;
  }
}
