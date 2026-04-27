
part of 'azkar_model.dart';


class AzkarModelAdapter extends TypeAdapter<AzkarModel> {
  @override
  final int typeId = 2;

  @override
  AzkarModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AzkarModel(
      id: fields[0] as String,
      title: fields[1] as String,
      arabicText: fields[2] as String,
      translation: fields[3] as String,
      transliteration: fields[4] as String,
      count: fields[5] as int,
      category: fields[6] as String,
      reference: fields[7] as String?,
      virtue: fields[8] as String?,
      currentCount: fields[9] as int,
      isCompleted: fields[10] as bool,
      lastRead: fields[11] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, AzkarModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.arabicText)
      ..writeByte(3)
      ..write(obj.translation)
      ..writeByte(4)
      ..write(obj.transliteration)
      ..writeByte(5)
      ..write(obj.count)
      ..writeByte(6)
      ..write(obj.category)
      ..writeByte(7)
      ..write(obj.reference)
      ..writeByte(8)
      ..write(obj.virtue)
      ..writeByte(9)
      ..write(obj.currentCount)
      ..writeByte(10)
      ..write(obj.isCompleted)
      ..writeByte(11)
      ..write(obj.lastRead);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AzkarModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
