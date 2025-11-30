import 'package:flutter/material.dart';

class TransleatinTextField extends StatelessWidget {
  const TransleatinTextField({
    super.key,
    required this.inputTextController,
  });

  final TextEditingController inputTextController;
  
  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (value) => {
        // Handle text change if needed
        // HomePage().translateText(),
      },
      cursorColor: const Color.fromARGB(255, 38, 46, 48),
      controller: inputTextController,
      keyboardType: TextInputType.multiline,
      maxLines: null,
      style: const TextStyle(
        color: Color.fromARGB(255, 38, 46, 48),
        fontSize: 17,
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        border: const OutlineInputBorder(),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Color.fromARGB(255, 38, 46, 48),
            width: 2.0,
          ),
        ),
        labelText: 'Enter Text to Translate',
        labelStyle: TextStyle(
          color: Color.fromARGB(174, 38, 46, 48),
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

