import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
// import 'package:qr_flutter/qr_flutter.dart';

class QrCodeScreen extends StatelessWidget {
   QrCodeScreen({super.key});

  final String userName = 'New User';
  final String zbazaarId = 'ZP01414412';
  final String qrData = 'ZBAZAAR:';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Qr Code'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        elevation: 0.5,
      ),
      backgroundColor: Colors.grey[200],
      body: Column(
        children: [
          const SizedBox(height: 20),

          // QR Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(vertical: 24),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                // Avatar & Name
                Column(
                  children: [
                    const CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.grey,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      userName,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),

                // QR Code
                QrImageView(
                  data: qrData,
                  version: QrVersions.auto,
                  size: 200,
                  embeddedImage: const AssetImage('assets/zbazaar_logo.png'), // Optional: Add logo
                  embeddedImageStyle: QrEmbeddedImageStyle(
                    size: const Size(40, 40),
                  ),
                ),
                const SizedBox(height: 20),

                // QR Text + ID + Copy Icon
                const Text("Scan & Pay Any ZBAZAAR QR"),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "ZBAZAAR ID : $zbazaarId",
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(width: 6),
                    InkWell(
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: zbazaarId));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("ID copied to clipboard")),
                        );
                      },
                      child: const Icon(Icons.copy, size: 16),
                    )
                  ],
                ),
              ],
            ),
          ),

          const Spacer(),

          // Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Open scanner logic
                    },
                    icon: const Icon(Icons.qr_code_scanner, color: Colors.red),
                    label: const Text("Open Scanner"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Share logic
                    },
                    icon: const Icon(Icons.share),
                    label: const Text("Share"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
