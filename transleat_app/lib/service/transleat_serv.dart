import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:transleat_app/model/translation_cache.dart';
import 'package:transleat_app/model/translete_model.dart';

class TranslationService {
  // Add your translation logic here
  final dio = Dio();
  final Box<TranslationCache> translationCacheBox = Hive.box<TranslationCache>(
    'Translations',
  );

  Future<TransleatModel?> translate(
    String text,
    String fromLanguage,
    String toLanguage,
  ) async {
    // Check the cache first

    // Create a unique key for the cache based on text and languages
    final key =
        "${text.toLowerCase()}_${fromLanguage.toLowerCase()}_${toLanguage.toLowerCase()}";
    print('Translation Key Debug: $key');

    if (translationCacheBox.containsKey(key)) {
      final cachedData = translationCacheBox.get(key);
      if (cachedData != null) {
         print('Fetching from CACHE'); 
        print('Cache Hit: Found translation in cache for key: $key');

        final responseData = ResponseData(
          translatedText: cachedData.translatedText,
          match: 1.0, // Assuming a perfect match from cache (just for demo)
        );

        final matches = cachedData.matches
            .map(
              (translation) => Match(
                // fill unnecessary fields with default values
                id: '',
                segment: '',
                translation: translation,
                source: '',
                target: '',
                quality: 100,
                reference: null,
                usageCount: 0,
                subject: '',
                createdBy: '',
                lastUpdatedBy: '',
                createDate: DateTime.now(),
                lastUpdateDate: DateTime.now(),
                match: 0.9,
                penalty: 0,
              ),
            )
            .toList();

        return TransleatModel(
          responseData: responseData,
          quotaFinished: false,
          mtLangSupported: null,
          responseDetails: '',
          responseStatus: 200,
          responderId: null,
          exceptionCode: null,
          matches: matches,
        );
      }
    }

    // If not in cache, call the API

    print('Fetching from API');
    
    final apiUrl =
        'https://api.mymemory.translated.net/get?q=$text&langpair=$fromLanguage|$toLanguage';
    try {
      final response = await dio.get(apiUrl);
      if (response.statusCode == 200) {
        // Parse the response and return the translated text
        final transleatModel = TransleatModel.fromJson(response.data);
        print('Translated Text: ${transleatModel.responseData.translatedText}');

        // Cache the new translation
        final newCacheEntry = TranslationCache(
          originalText: text,
          fromLanguage: fromLanguage,
          toLanguage: toLanguage,
          translatedText: transleatModel.responseData.translatedText,
          matches: transleatModel.matches.map((m) => m.translation).toList(),
        );
        translationCacheBox.put(key, newCacheEntry);
        return transleatModel;
      } else {
        throw Exception('Failed to translate text');
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
}
