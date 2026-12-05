
class RoutePlaceModel {
  const RoutePlaceModel({
    required this.id,
    required this.title,
    required this.subtitle,
    this.titleAr,
    this.subtitleAr,
    this.statusNote,
    this.statusNoteAr,
  });

  final String id;
  final String title;
  final String subtitle;
  final String? titleAr;
  final String? subtitleAr;
  final String? statusNote;
  final String? statusNoteAr;

  String localizedTitle(bool ar) => ar ? (titleAr ?? title) : title;
  String localizedSubtitle(bool ar) => ar ? (subtitleAr ?? subtitle) : subtitle;
  String? localizedStatusNote(bool ar) =>
      ar ? (statusNoteAr ?? statusNote) : statusNote;
}
