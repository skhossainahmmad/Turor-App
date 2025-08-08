import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  final String privacyPolicyHtml = """
    <h1>Privacy Policy</h1>
    <p><strong>Effective Date:</strong> [Insert Date]</p>
    <p>Welcome to Auto Retrieval Service. We are committed to protecting your privacy and ensuring the security of your personal information. By using the app, you agree to this Privacy Policy.</p>
    <p>When you create an account on Auto Retrieval Service, we collect personal details such as your name, email, and phone number to personalize your experience and provide service updates. We may also collect location data to suggest nearby meetups and parks. You can manage location settings and notifications at any time through your device settings.</p>
    <p>We take steps to protect your data but remind you that no method of transmission or storage is completely secure. You are responsible for your safety and your dog’s safety during meetups, and we cannot be held liable for any incidents. Please follow local laws, including leash regulations.</p>
    <p>Your data is used to improve app functionality and may be shared with third-party providers to assist with services like payment processing and customer support. These partners are bound by strict data protection agreements. We do not sell or trade your personal data.</p>
  """;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('Privacy policy'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Html(
                data: privacyPolicyHtml,
                style: {
                  "p": Style(
                    fontSize: FontSize.medium,
                    lineHeight: LineHeight.em(1.5),
                  ),
                  "h1": Style(
                    fontSize: FontSize.xLarge,
                    fontWeight: FontWeight.bold,
                  ),
                  "strong": Style(fontWeight: FontWeight.bold),
                },
              ),
            ),
            const SizedBox(width: 10),
            // The green vertical line on the right side
            Container(width: 5, color: const Color(0xFF00A98F)),
          ],
        ),
      ),
    );
  }
}
