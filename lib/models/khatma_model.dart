import 'package:hive/hive.dart';

part 'khatma_model.g.dart';

@HiveType(typeId: 0)
class KhatmaModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  int targetKhatmas;
  @HiveField(3)
  int completedKhatmas;
  @HiveField(4)
  int currentPage;
  @HiveField(5)
  DateTime startDate;
  @HiveField(6)
  DateTime? endDate;
  @HiveField(7)
  bool isActive;
  @HiveField(8)
  List<int> dailyPagesRead;

  KhatmaModel({
    required this.id,
    required this.name,
    this.targetKhatmas = 1,
    this.completedKhatmas = 0,
    this.currentPage = 1,
    required this.startDate,
    this.endDate,
    this.isActive = true,
    this.dailyPagesRead = const [],
  });

  double get progressPercentage => (currentPage / 604).clamp(0.0, 1.0);
  int get remainingPages => (604 - currentPage).clamp(0, 604);
  bool get isCompleted => currentPage >= 604;

  Future<void> updatePage(int page) async {
    currentPage = page.clamp(1, 604);
    await save();
  }

  int getPagesPerDay(int totalDays) {
    if (totalDays <= 0) return remainingPages;
    return (remainingPages / totalDays).ceil();
  }

  KhatmaModel copyWith({
    String? id,
    String? name,
    int? targetKhatmas,
    int? completedKhatmas,
    int? currentPage,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
    List<int>? dailyPagesRead,
  }) {
    return KhatmaModel(
      id: id ?? this.id,
      name: name ?? this.name,
      targetKhatmas: targetKhatmas ?? this.targetKhatmas,
      completedKhatmas: completedKhatmas ?? this.completedKhatmas,
      currentPage: currentPage ?? this.currentPage,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
      dailyPagesRead: dailyPagesRead ?? this.dailyPagesRead,
    );
  }
}
