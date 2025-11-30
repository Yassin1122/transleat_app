import 'package:flutter/material.dart';

class BuildDropDownLanguge extends StatelessWidget {
  const BuildDropDownLanguge({
    super.key,
    required this.controller,
    required this.languages,
    required this.hintText,

  });

  final TextEditingController controller;
  final List<String> languages;
  final String hintText;


  @override
  Widget build(BuildContext context) {
    return Flexible(
      flex: 1,
      fit: FlexFit.tight,
      child: DropdownMenu<String>(
        enableFilter: true,
        enableSearch: true,
        requestFocusOnTap: true,
        menuHeight: 300,
        label: Text(hintText),
        controller: controller,
        menuStyle: MenuStyle(
          elevation: WidgetStateProperty.all(4),
          backgroundColor:
              WidgetStateProperty.all(Colors.white),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          floatingLabelStyle: TextStyle(),
          labelStyle: TextStyle(
            color: Color.fromARGB(174, 38, 46, 48),
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Color.fromARGB(255, 38, 46, 48),
              width: 2.0,
            ),
          ),
        ),
        dropdownMenuEntries: [
          for (var lang in languages)
            DropdownMenuEntry<String>(value: lang, label: lang),
        ],
      ),
    );
  }
}
