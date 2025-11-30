import 'package:flutter/material.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_theme.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('الحروف', Icons.text_fields, AppRoutes.lettersGrid),
      ('الأرقام', Icons.pin, AppRoutes.numbers),
      ('العائلة', Icons.family_restroom, AppRoutes.family),
      ('الملابس', Icons.checkroom, null),
      ('الألوان', Icons.palette_outlined, null),
      ('الصوت إلى نص', Icons.record_voice_over, AppRoutes.voiceToText),
      ('الإشارة إلى نص', Icons.front_hand, AppRoutes.signToText),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('الأقسام'), centerTitle: true),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (context, index) {
              final item = items[index]; // (String, IconData, String?)

              return InkWell(
                onTap: () {
                  final route = item.$3; // بدل item.item3
                  if (route != null) {
                    Navigator.pushNamed(context, route);
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        item.$2, // بدل item.item2
                        size: 40,
                        color: AppColors.primary,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        item.$1, // بدل item.item1
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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
