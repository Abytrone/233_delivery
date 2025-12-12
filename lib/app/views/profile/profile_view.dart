import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:_233_delivery/app/controllers/profile_controller.dart';
import 'package:_233_delivery/app/views/profile/widgets/profile_menu_item.dart';
import 'package:_233_delivery/app/routes/app_pages.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProfileController());
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Iconsax.more_circle)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Avatar
              Center(
                child: Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        // border: Border.all(color: Get.theme.primaryColor, width: 2) // Optional border
                      ),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey.shade200,
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.grey.shade400,
                        ),
                        // backgroundImage: AssetImage(controller.image),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Get.theme.primaryColor,
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => Text(
                  controller.name.value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Obx(
                () => Text(
                  controller.email.value,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ),

              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 8),

              // Menu Items
              ProfileMenuItem(
                icon: Iconsax.user,
                title: "Edit Profile",
                onTap: () {},
              ),
              ProfileMenuItem(
                icon: Iconsax.notification,
                title: "Notification",
                onTap: () {},
              ),
              ProfileMenuItem(
                icon: Iconsax.verify,
                title: "ID Verification",
                onTap: () => Get.toNamed(Routes.KYC_VERIFICATION),
              ),
              ProfileMenuItem(
                icon: Iconsax.wallet_2,
                title: "Payment",
                onTap: () {},
              ),
              ProfileMenuItem(
                icon: Iconsax.security_safe,
                title: "Security",
                onTap: () {},
              ),
              ProfileMenuItem(
                icon: Iconsax.language_square,
                title: "Language",
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "English (US)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 8),
                    Icon(
                      Icons.chevron_right,
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                    ),
                  ],
                ),
                onTap: () {},
              ),
              Obx(
                () => ProfileMenuItem(
                  icon: Iconsax.eye,
                  title: "Dark Mode",
                  trailing: Switch(
                    value: controller.isDarkMode.value,
                    onChanged: controller.toggleTheme,
                    activeColor: Colors.white,
                    activeTrackColor: Get.theme.primaryColor,
                  ),
                ),
              ),
              ProfileMenuItem(
                icon: Iconsax.lock,
                title: "Privacy Policy",
                onTap: () {},
              ),
              ProfileMenuItem(
                icon: Iconsax.info_circle,
                title: "Help Center",
                onTap: () => Get.toNamed(Routes.SUPPORT),
              ),
              ProfileMenuItem(
                icon: Iconsax.people,
                title: "Invite Friends",
                onTap: () {},
              ),
              ProfileMenuItem(
                icon: Iconsax.logout,
                title: "Logout",
                isLogout: true,
                onTap: () {}, // Add logout logic here later
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
