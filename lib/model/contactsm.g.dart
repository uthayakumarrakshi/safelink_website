// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contactsm.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TContactAdapter extends TypeAdapter<TContact> {
  @override
  final int typeId = 0;

  @override
  TContact read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TContact(
      id: fields[0] as int?,
      name: fields[1] as String,
      number: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TContact obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.number);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TContactAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
