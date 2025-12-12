import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class RestrictedItemsView extends StatelessWidget {
  const RestrictedItemsView({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Get.isDarkMode;
    final List<Map<String, dynamic>> restrictedItems = [
      {
        "icon": Icons.dangerous,
        "title": "Explosives & Flammables",
        "description": "Fireworks, gasoline, lighter fluid, etc.",
      },
      {
        "icon": Iconsax.shield_cross, // Closest to weapons/shield
        "title": "Weapons & Ammunition",
        "description": "Firearms, ammunition, knives, etc.",
      },
      {
        "icon": Iconsax.health,
        "title": "Illegal Drugs",
        "description": "Narcotics and illegal substances.",
      },
      {
        "icon": Iconsax.money_change,
        "title": "High Value Cash",
        "description": "Large amounts of cash or bearer bonds.",
      },
      {
        "icon": Iconsax.warning_2,
        "title": "Hazardous Materials",
        "description": "Toxic chemicals, radioactive materials.",
      },
      {
        "icon": Iconsax.pet,
        "title": "Live Animals",
        "description": "Livestock, pets, and other animals.",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Restricted Items",
          style: GoogleFonts.urbanist(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(24),
        itemCount: restrictedItems.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final item = restrictedItems[index];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Get.theme.cardColor : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(item['icon'], color: Colors.red, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'],
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['description'],
                        style: TextStyle(
                          color: isDark ? Colors.grey : Colors.grey.shade600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
