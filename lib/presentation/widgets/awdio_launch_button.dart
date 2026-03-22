import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AwdioLaunchButton extends StatelessWidget {
  const AwdioLaunchButton({super.key});

  Future<void> _launchAwdio() async {
    final uri = Uri.parse('https://awdio.com.br');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _launchAwdio,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFFAFAFA).withValues(alpha: 0.3),
            width: 0.5,
          ),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.headphones, color: Color(0xFFFAFAFA), size: 12),
            SizedBox(width: 4),
            Text(
              'Awdio',
              style: TextStyle(
                color: Color(0xFFFAFAFA),
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
