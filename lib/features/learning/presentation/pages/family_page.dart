
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class FamilyPage extends StatelessWidget {
  const FamilyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final familyWords = [
      'أب', 'أم', 'أخ', 'أخت',
      'جد', 'جدة', 'عم', 'عمة',
      'خال', 'خالة', 'ابن', 'ابنة',
      'زوج', 'زوجة', 'ابن أخ', 'ابنة أخ',
      'ابن أخت', 'ابنة أخت',
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('العائلة'),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            itemCount: familyWords.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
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
                    familyWords[index],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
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
