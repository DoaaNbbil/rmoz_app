
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class LettersGridPage extends StatelessWidget {
  const LettersGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    final letters = [
      'أ', 'ب', 'ت', 'ث', 'ج', 'ح', 'خ',
      'د', 'ذ', 'ر', 'ز', 'س', 'ش', 'ص',
      'ض', 'ط', 'ظ', 'ع', 'غ', 'ف', 'ق',
      'ك', 'ل', 'م', 'ن', 'ه', 'و', 'ي',
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الحروف'),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            itemCount: letters.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    letters[index],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
