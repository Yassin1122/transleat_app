// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'translation_cache.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TranslationCacheAdapter extends TypeAdapter<TranslationCache> {
  @override
  final int typeId = 0;

  @override
  TranslationCache read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TranslationCache(
      originalText: fields[0] as String,
      fromLanguage: fields[1] as String,
      toLanguage: fields[2] as String,
      translatedText: fields[3] as String,
      matches: (fields[4] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, TranslationCache obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.originalText)
      ..writeByte(1)
      ..write(obj.fromLanguage)
      ..writeByte(2)
      ..write(obj.toLanguage)
      ..writeByte(3)
      ..write(obj.translatedText)
      ..writeByte(4)
      ..write(obj.matches);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TranslationCacheAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
