import 'package:hive/hive.dart';


part 'translation_cache.g.dart';

@HiveType(typeId: 0)
class TranslationCache extends HiveObject {
  @HiveField(0)
  final String originalText;

  @HiveField(1)
  final String fromLanguage;

  @HiveField(2)
  final String toLanguage;

  @HiveField(3)
  final String translatedText;

  @HiveField(4)
  final List<String> matches;

  TranslationCache({
    required this.originalText,
    required this.fromLanguage,
    required this.toLanguage,
    required this.translatedText,
    required this.matches,
  });
}