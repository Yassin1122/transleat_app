import 'package:hive_flutter/adapters.dart';
import 'package:transleat_app/model/translation_cache.dart';

late Box<TranslationCache> translationCacheBox;

Future<void> initHive() async {
  await Hive.initFlutter();
  Hive.registerAdapter(TranslationCacheAdapter());
  translationCacheBox = await Hive.openBox<TranslationCache>('Translations');

}
