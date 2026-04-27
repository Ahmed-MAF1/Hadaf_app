import 'package:hive/hive.dart';

part 'azkar_model.g.dart';

@HiveType(typeId: 2)
class AzkarModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String arabicText;
  @HiveField(3)
  final String translation;
  @HiveField(4)
  final String transliteration;
  @HiveField(5)
  final int count;
  @HiveField(6)
  final String category;
  @HiveField(7)
  final String? reference;
  @HiveField(8)
  final String? virtue;
  @HiveField(9)
  int currentCount;
  @HiveField(10)
  bool isCompleted;
  @HiveField(11)
  DateTime? lastRead;

  AzkarModel({
    required this.id,
    required this.title,
    required this.arabicText,
    required this.translation,
    this.transliteration = '',
    required this.count,
    required this.category,
    this.reference,
    this.virtue,
    this.currentCount = 0,
    this.isCompleted = false,
    this.lastRead,
  });

  double get progressPercentage => (currentCount / count).clamp(0.0, 1.0);
  int get remainingCount => (count - currentCount).clamp(0, count);

  Future<void> increment() async {
    if (currentCount < count) {
      currentCount++;
      if (currentCount >= count) {
        isCompleted = true;
      }
      lastRead = DateTime.now();
      await save(); 
    }
  }

  Future<void> reset() async {
    currentCount = 0;
    isCompleted = false;
    await save();
  }

  AzkarModel copyWith({
    String? id,
    String? title,
    String? arabicText,
    String? translation,
    String? transliteration,
    int? count,
    String? category,
    String? reference,
    String? virtue,
    int? currentCount,
    bool? isCompleted,
    DateTime? lastRead,
  }) {
    return AzkarModel(
      id: id ?? this.id,
      title: title ?? this.title,
      arabicText: arabicText ?? this.arabicText,
      translation: translation ?? this.translation,
      transliteration: transliteration ?? this.transliteration,
      count: count ?? this.count,
      category: category ?? this.category,
      reference: reference ?? this.reference,
      virtue: virtue ?? this.virtue,
      currentCount: currentCount ?? this.currentCount,
      isCompleted: isCompleted ?? this.isCompleted,
      lastRead: lastRead ?? this.lastRead,
    );
  }
}
