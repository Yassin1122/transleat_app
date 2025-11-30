import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:transleat_app/service/transleat_serv.dart';
import 'package:transleat_app/widgets/bulid_drop_down.dart';
import 'package:transleat_app/widgets/transelation_text_feild.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final TextEditingController currentLanguageController =
      TextEditingController();
  final TextEditingController targetLanguageController =
      TextEditingController();
  final TextEditingController inputTextController = TextEditingController();

  final translatedTxt = ''.obs;
  final List<String> matchedTranslations = <String>[].obs;

  final List<String> languages = [
    'English',
    'Arabic',
    'Chinese',
    'Dutch',
    'Spanish',
    'French',
    'German',
    'Italian',
    'Japanese',
    'Korean',
    'Portuguese',
    'Russian',
    'Turkish',
    'Vietnamese',
  ];

  final translationService = TranslationService();

  void translateText() {
    // Implement your translation logic here
    final inputText = inputTextController.text.replaceAll(' ', '%20');
    final currentLanguage = currentLanguageController.text;
    final targetLanguage = targetLanguageController.text;

    final response = translationService.translate(
      inputText,
      currentLanguage,
      targetLanguage,
    );

    response.then((value) {
      if (value == null) {
        translatedTxt.value = inputText.replaceAll('%20', ' ');
        matchedTranslations.clear();
        return;
      }

      //  final translated = value.responseData.translatedText;

      translatedTxt.value =
          value.responseData.translatedText; // get main translation
      matchedTranslations.clear(); // clear previous translations
      for (var match in value.matches) {
        // get all matched translations
        matchedTranslations.add(match.translation);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    inputTextController.dispose();
    currentLanguageController.dispose();
    targetLanguageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Translate App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            SizedBox(
              width: double.infinity,
              child: Row(
                // spacing: 8,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  BuildDropDownLanguge(
                    controller: targetLanguageController,
                    languages: languages,
                    hintText: 'TO',
                  ),

                  IconButton(
                    onPressed: () {
                      final temp = currentLanguageController.text;
                      currentLanguageController.text =
                          targetLanguageController.text;
                      targetLanguageController.text = temp;
                    },
                    icon: const Icon(Icons.swap_horiz),
                  ),

                  BuildDropDownLanguge(
                    controller: currentLanguageController,
                    languages: languages,
                    hintText: 'FROM',
                  ),
                ],
              ),
            ),

            Flexible(
              fit: FlexFit.loose,
              // flex: 2,
              child: TransleatinTextField(
                inputTextController: inputTextController,
              ),
            ),
            Flexible(
              fit: FlexFit.loose,
              // flex: 2,
              child: Container(
                height: 150,
                margin: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(190, 38, 46, 48),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Obx(
                  () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        translatedTxt.value,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: ListView.builder(
                          itemCount: matchedTranslations.length,
                          itemBuilder: (context, index) {
                            return Text(
                              matchedTranslations[index],
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (inputTextController.text.isEmpty ||
                    currentLanguageController.text.isEmpty ||
                    targetLanguageController.text.isEmpty) {
                  Get.snackbar(
                    'Error',
                    'Please fill in all fields',
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                    margin: const EdgeInsets.all(8.0),
                    duration: const Duration(seconds: 1),
                  );
                  return;
                }

                if (currentLanguageController.text ==
                    targetLanguageController.text) {
                  Get.snackbar(
                    'Error',
                    'Can\'t translate to the same language!',
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: const Color.fromARGB(255, 244, 139, 54),
                    colorText: Colors.white,
                    margin: const EdgeInsets.all(8.0),
                    duration: const Duration(seconds: 2),
                  );
                  return;
                }

                translatedTxt.value = 'Translating...';
                translateText();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 38, 46, 48),
              ),
              child: const Text(
                'Translate',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
