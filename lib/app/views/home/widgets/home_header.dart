import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // Avatar Placeholder
              const CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/150?img=12',
                ), // Dummy image
                backgroundColor: Colors.grey,
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      text: "Good Morning ",
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                      children: [
                        const WidgetSpan(
                          child: Icon(
                            Icons.waving_hand,
                            color: Colors.amber,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    "Andrew Ainsley",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
          IconButton(onPressed: () {}, icon: const Icon(Iconsax.notification)),
        ],
      ),
    );
  }
}
