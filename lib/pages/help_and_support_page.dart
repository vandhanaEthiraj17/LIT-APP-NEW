import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lit/widgets/app_drawer.dart';

class HelpAndSupportPage extends StatefulWidget {
  const HelpAndSupportPage({super.key});

  @override
  State<HelpAndSupportPage> createState() => _HelpAndSupportPageState();
}

class _HelpAndSupportPageState extends State<HelpAndSupportPage> {
  String? selectedIssue;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController playerIdController = TextEditingController(
    text: "603552b6-58f4-45d7-bb1c-45bda74ded70",
  );
  final TextEditingController messageController = TextEditingController();

  // 🎨 Gradient for Submit Button
  static const RadialGradient sustainableGradient = RadialGradient(
    center: Alignment(0.08, 0.08),
    radius: 7.98,
    colors: [
      Color.fromRGBO(0, 0, 0, 0.8), // Deep black base
      Color.fromRGBO(147, 51, 234, 0.4), // Soft purple accent
    ],
    stops: [0.0, 0.5],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// 🖼️ Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.png',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// 🔝 Header Row (Menu - Logo - Notification)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // ☰ Menu Icon
                      GestureDetector(
                        onTap: () {
                          Scaffold.of(context).openDrawer();
                        },
                        child: const Icon(
                          Icons.menu,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),

                      // 🖤 Center Logo
                      Image.asset(
                        'assets/images/logo.png',
                        height: 45,
                        width: 45,
                      ),

                      // 🔔 Notification Icon
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/notifications');
                        },
                        child: const Icon(
                          Icons.notifications_none_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// 📝 Title
                  const Text(
                    "Submit a response",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),

                  const SizedBox(height: 28),

                  /// Form Fields
                  buildLabel("Please select an issue that you are having"),
                  buildDropdown(),
                  const SizedBox(height: 18),

                  buildLabel("Your email address"),
                  buildInputField(emailController),
                  const SizedBox(height: 18),

                  buildLabel("What is your Player/Unique ID"),
                  buildInputField(playerIdController),
                  const SizedBox(height: 18),

                  buildLabel(
                      "Please select an issue that you are Please do not add more than 100 characters here. If you wish to share more information with us, please add it to the “Description” box below:"),
                  buildInputField(
                    messageController,
                    hint: "write here.....",
                  ),
                  const SizedBox(height: 18),

                  buildLabel("Attachments (optional)"),
                  buildUploadBox(),
                  const SizedBox(height: 28),

                  /// 🌈 Submit Button
                  Container(
                    width: double.infinity,
                    height: 50,
                    decoration: const BoxDecoration(
                      gradient: sustainableGradient,
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Submit",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 17,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔤 Helper Widgets

  Widget buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
        ),
      ),
    );
  }

  Widget buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 0.8),
        borderRadius: BorderRadius.circular(10),
        color: Colors.transparent,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          dropdownColor: Colors.black87,
          hint: const Text(
            "Select issue",
            style: TextStyle(color: Colors.white54, fontSize: 14),
          ),
          value: selectedIssue,
          items: const [
            DropdownMenuItem(
              value: "login",
              child: Text("Login Issue", style: TextStyle(color: Colors.white)),
            ),
            DropdownMenuItem(
              value: "payment",
              child:
                  Text("Payment Failed", style: TextStyle(color: Colors.white)),
            ),
            DropdownMenuItem(
              value: "other",
              child: Text("Other", style: TextStyle(color: Colors.white)),
            ),
          ],
          onChanged: (value) => setState(() => selectedIssue = value),
        ),
      ),
    );
  }

  Widget buildInputField(TextEditingController controller,
      {String? hint, int maxLines = 1}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 0.8),
        borderRadius: BorderRadius.circular(10),
        color: Colors.transparent,
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white54, fontSize: 14),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget buildUploadBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 0.8),
        borderRadius: BorderRadius.circular(10),
        color: Colors.transparent,
      ),
      child: const Text(
        "Add file or Drop a file",
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white54, fontSize: 14),
      ),
    );
  }
}
