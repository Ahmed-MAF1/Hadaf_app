import 'package:hive/hive.dart';

part 'tasbeeh_model.g.dart';

@HiveType(typeId: 1)
class TasbeehModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String arabicText;

  @HiveField(3)
  final int targetCount;

  @HiveField(4)
  int currentCount;

  @HiveField(5)
  DateTime? lastUpdated;

  @HiveField(6)
  int totalSessions;

  TasbeehModel({
    required this.id,
    required this.name,
    required this.arabicText,
    required this.targetCount,
    this.currentCount = 0,
    this.lastUpdated,
    this.totalSessions = 0,
  });

  double get progressPercentage => currentCount / targetCount;

  bool get isCompleted => currentCount >= targetCount;

  int get remainingCount => targetCount - currentCount;

  void increment() {
    currentCount++;
    lastUpdated = DateTime.now();
  }

  void reset() {
    if (currentCount > 0) {
      totalSessions++;
    }
    currentCount = 0;
    lastUpdated = DateTime.now();
  }

  TasbeehModel copyWith({
    String? id,
    String? name,
    String? arabicText,
    int? targetCount,
    int? currentCount,
    DateTime? lastUpdated,
    int? totalSessions,
  }) {
    return TasbeehModel(
      id: id ?? this.id,
      name: name ?? this.name,
      arabicText: arabicText ?? this.arabicText,
      targetCount: targetCount ?? this.targetCount,
      currentCount: currentCount ?? this.currentCount,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      totalSessions: totalSessions ?? this.totalSessions,
    );
  }
}
