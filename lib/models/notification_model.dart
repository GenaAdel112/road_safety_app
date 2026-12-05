enum NotificationCategory { approved, routeAlert, milestone }

class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.title,
    required this.summary,
    required this.timeAgo,
    required this.category,
    this.detailedBody,
    this.severityLabel,
    this.relatedHazardTitle,
    this.relatedHazardMeta,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String summary;
  final String timeAgo;
  final NotificationCategory category;
  final String? detailedBody;
  final String? severityLabel;
  final String? relatedHazardTitle;
  final String? relatedHazardMeta;
  final bool isRead;

  NotificationModel copyWith({bool? isRead}) {
    return NotificationModel(
      id: id,
      title: title,
      summary: summary,
      timeAgo: timeAgo,
      category: category,
      detailedBody: detailedBody,
      severityLabel: severityLabel,
      relatedHazardTitle: relatedHazardTitle,
      relatedHazardMeta: relatedHazardMeta,
      isRead: isRead ?? this.isRead,
    );
  }
}
