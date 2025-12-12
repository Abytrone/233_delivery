import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class ReceiptView extends StatelessWidget {
  const ReceiptView({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data passed via arguments, merged with defaults for testing if null
    final Map<String, dynamic> args = Get.arguments ?? {};
    final data = {
      "id": args['id'] ?? "SK73869173",
      "date": args['date'] ?? "Dec 10, 2024",
      "amount": args['amount'] ?? "\$50.00",

      // Sender
      "sender_name": args['sender_name'] ?? "Aby",
      "sender_phone": args['sender_phone'] ?? "+233 54 123 4567",
      "sender_city": args['sender_city'] ?? "Accra",

      // Receiver
      "receiver_name": args['receiver_name'] ?? "John Doe",
      "receiver_phone": args['receiver_phone'] ?? "+1 234 567 890",
      "receiver_city": args['receiver_city'] ?? "New York",

      // Package
      "package_type": args['package_type'] ?? "Box",
      "package_weight": args['package_weight'] ?? "5.5",
      "shipping_method": args['shipping_method'] ?? "Sea Freight",
    };

    return Scaffold(
      backgroundColor: Get.theme.primaryColor, // Amber background for pop
      appBar: AppBar(
        title: Text(
          "E-Receipt",
          style: GoogleFonts.urbanist(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomPaint(
                painter: TicketPainter(
                  bgColor: context.isDarkMode
                      ? const Color(0xFF1F2937)
                      : Colors.white,
                  borderColor: context.isDarkMode
                      ? Colors.transparent
                      : Colors.grey.withOpacity(0.2),
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // --- Header ---
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Logo Placeholder
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Get.theme.primaryColor.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Iconsax.box,
                              color: Get.theme.primaryColor,
                              size: 24,
                            ),
                          ),
                          Text(
                            "233 DELIVERY",
                            style: GoogleFonts.urbanist(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // --- Route ---
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildCityColumn(
                            data['sender_city'] as String,
                            "Sender",
                          ),
                          Icon(Iconsax.airplane, color: Get.theme.primaryColor),
                          _buildCityColumn(
                            data['receiver_city'] as String,
                            "Receiver",
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // --- Dashed Divider Area (Visual handled by painter or Custom divider) ---
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return Row(
                            children: List.generate(
                              15,
                              (index) => Expanded(
                                child: Container(
                                  height: 1,
                                  color: index % 2 == 0
                                      ? Colors.grey[300]
                                      : Colors.transparent,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 32),

                      // --- Details Grid ---
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _buildInfoBlock(
                              "Sender Name",
                              data['sender_name'] as String,
                            ),
                          ),
                          Expanded(
                            child: _buildInfoBlock(
                              "Receiver Name",
                              data['receiver_name'] as String,
                              alignRight: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _buildInfoBlock(
                              "Weight",
                              "${data['package_weight']} Kg",
                            ),
                          ),
                          Expanded(
                            child: _buildInfoBlock(
                              "Package Type",
                              data['package_type'] as String,
                              alignRight: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _buildInfoBlock(
                              "Date",
                              data['date'] as String,
                            ),
                          ),
                          Expanded(
                            child: _buildInfoBlock(
                              "Method",
                              data['shipping_method'] as String,
                              alignRight: true,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Get.isDarkMode
                              ? Colors.black26
                              : Colors.grey[50],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Total Amount",
                              style: GoogleFonts.urbanist(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              data['amount'] as String,
                              style: GoogleFonts.urbanist(
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                                color: Get.theme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // --- QR Code ---
                      SizedBox(
                        height: 120,
                        width: 120,
                        child: PrettyQrView.data(
                          data: data['id'] as String,
                          decoration: PrettyQrDecoration(
                            shape: PrettyQrSmoothSymbol(
                              color: context.isDarkMode
                                  ? Colors.white
                                  : Colors.black,
                            ),
                            image: const PrettyQrDecorationImage(
                              image: AssetImage('assets/images/logo.png'),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        data['id'] as String,
                        style: GoogleFonts.urbanist(
                          fontSize: 14,
                          letterSpacing: 3,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),
              // Download Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Iconsax.document_download,
                    color: Colors.black,
                  ),
                  label: Text(
                    "Download Ticket",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCityColumn(String city, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          city.toUpperCase(),
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.urbanist(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildInfoBlock(
    String label,
    String value, {
    bool alignRight = false,
  }) {
    return Column(
      crossAxisAlignment: alignRight
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.urbanist(color: Colors.grey, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}

class TicketPainter extends CustomPainter {
  final Color bgColor;
  final Color borderColor;

  TicketPainter({required this.bgColor, required this.borderColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = bgColor
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final path = Path();
    const radius = 24.0;
    const notchRadius = 12.0;
    const notchPosition = 0.35; // 35% down

    path.moveTo(radius, 0);
    path.lineTo(size.width - radius, 0);
    path.arcToPoint(
      Offset(size.width, radius),
      radius: const Radius.circular(radius),
    );

    // Right Notch
    path.lineTo(size.width, size.height * notchPosition - notchRadius);
    path.arcToPoint(
      Offset(size.width, size.height * notchPosition + notchRadius),
      radius: const Radius.circular(notchRadius),
      clockwise: false,
    );

    path.lineTo(size.width, size.height - radius);
    path.arcToPoint(
      Offset(size.width - radius, size.height),
      radius: const Radius.circular(radius),
    );
    path.lineTo(radius, size.height);
    path.arcToPoint(
      Offset(0, size.height - radius),
      radius: const Radius.circular(radius),
    );

    // Left Notch
    path.lineTo(0, size.height * notchPosition + notchRadius);
    path.arcToPoint(
      Offset(0, size.height * notchPosition - notchRadius),
      radius: const Radius.circular(notchRadius),
      clockwise: false,
    );

    path.lineTo(0, radius);
    path.arcToPoint(Offset(radius, 0), radius: const Radius.circular(radius));

    path.close();

    // Shadow
    canvas.drawShadow(path, Colors.black.withOpacity(0.1), 10, false);

    canvas.drawPath(path, paint);
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
