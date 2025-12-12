import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:_233_delivery/app/widgets/aby_button.dart';
import 'package:_233_delivery/app/widgets/aby_text_field.dart';

class LocationPickerView extends StatefulWidget {
  const LocationPickerView({super.key});

  @override
  State<LocationPickerView> createState() => _LocationPickerViewState();
}

class _LocationPickerViewState extends State<LocationPickerView> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _mockAddresses = [
    "123 Main Street, Accra, Ghana",
    "456 Independence Ave, Accra, Ghana",
    "789 Ring Road Central, Accra, Ghana",
    "Kotoka International Airport, Accra",
    "University of Ghana, Legon",
    "Accra Mall, Tetteh Quarshie Interchange",
  ];
  String? _selectedAddress;

  @override
  Widget build(BuildContext context) {
    bool isDark = Get.isDarkMode;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Location",
          style: GoogleFonts.urbanist(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: AbyTextField(
              hintText: "Search location...",
              prefixIcon: Iconsax.search_normal,
              controller: _searchController,
              onChanged: (val) {
                // In a real app, updated filtered list
                setState(() {});
              },
            ),
          ),

          // Mock Map Area with List overlay
          Expanded(
            child: Stack(
              children: [
                // Background "Map"
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: isDark ? Colors.grey.shade900 : Colors.blue.shade50,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Iconsax.map,
                          size: 80,
                          color: isDark
                              ? Colors.grey.shade700
                              : Colors.blue.shade200,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Map View Placeholder",
                          style: TextStyle(
                            color: isDark
                                ? Colors.grey.shade600
                                : Colors.blue.shade300,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Suggestion List (Mock Autocomplete)
                Positioned.fill(
                  child: Container(
                    color: Get.theme.scaffoldBackgroundColor.withValues(
                      alpha: 0.8,
                    ),
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: _mockAddresses.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final address = _mockAddresses[index];
                        final isSelected = _selectedAddress == address;
                        return ListTile(
                          onTap: () {
                            setState(() {
                              _selectedAddress = address;
                              _searchController.text = address;
                            });
                          },
                          leading: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Get.theme.primaryColor.withValues(
                                      alpha: 0.1,
                                    )
                                  : Colors.grey.shade100,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Iconsax.location,
                              color: isSelected
                                  ? Get.theme.primaryColor
                                  : Colors.grey,
                              size: 20,
                            ),
                          ),
                          title: Text(
                            address.split(',')[0],
                            style: TextStyle(
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          subtitle: Text(
                            address,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          tileColor: isSelected
                              ? Get.theme.primaryColor.withValues(alpha: 0.05)
                              : null,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Confirm Button Area
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Get.theme.scaffoldBackgroundColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_selectedAddress != null) ...[
                    Row(
                      children: [
                        Icon(Iconsax.location5, color: Get.theme.primaryColor),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Selected Location",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                _selectedAddress!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                  AbyButton(
                    text: "Confirm Location",
                    onPressed: _selectedAddress != null
                        ? () {
                            Get.back(result: _selectedAddress);
                          }
                        : null, // Disabled if no address selected
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
