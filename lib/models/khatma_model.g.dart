
part of 'khatma_model.dart';

class KhatmaModelAdapter extends TypeAdapter<KhatmaModel> {
  @override
  final int typeId = 0;

  @override
  KhatmaModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return KhatmaModel(
      id: fields[0] as String,
      name: fields[1] as String,
      targetKhatmas: fields[2] as int,
      completedKhatmas: fields[3] as int,
      currentPage: fields[4] as int,
      startDate: fields[5] as DateTime,
      endDate: fields[6] as DateTime?,
      isActive: fields[7] as bool,
      dailyPagesRead: (fields[8] as List).cast<int>(),
    );
  }

  @override
  void write(BinaryWriter writer, KhatmaModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.targetKhatmas)
      ..writeByte(3)
      ..write(obj.completedKhatmas)
      ..writeByte(4)
      ..write(obj.currentPage)
      ..writeByte(5)
      ..write(obj.startDate)
      ..writeByte(6)
      ..write(obj.endDate)
      ..writeByte(7)
      ..write(obj.isActive)
      ..writeByte(8)
      ..write(obj.dailyPagesRead);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KhatmaModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
