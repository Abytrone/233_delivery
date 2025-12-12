import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:_233_delivery/app/controllers/home_controller.dart';
import 'package:_233_delivery/app/views/home/widgets/home_header.dart';
import 'package:_233_delivery/app/views/home/widgets/balance_card.dart';
import 'package:_233_delivery/app/views/home/widgets/action_button.dart';
import 'package:_233_delivery/app/views/home/widgets/transaction_history.dart';
import 'package:_233_delivery/app/widgets/aby_text_field.dart';
import 'package:iconsax/iconsax.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HomeHeader(),
              SizedBox(height: 8),
              BalanceCard(),
              SizedBox(height: 16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: AbyTextField(
                  hintText: "Enter Track ID Number",
                  prefixIcon: Iconsax.box_search,
                  controller: controller.trackIdController,
                ),
              ),
              ActionGrid(),
              TransactionHistory(),
              // SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
