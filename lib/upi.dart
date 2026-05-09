import 'package:flutter/material.dart';
import 'package:scanner/qr_result.dart';

class UpiQRScreen extends StatefulWidget {
  @override
  _UpiQRScreenState createState() => _UpiQRScreenState();
}

class _UpiQRScreenState extends State<UpiQRScreen> {
  TextEditingController upiController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("UPI QR Generator")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Text Field for UPI ID
            TextField(
              controller: upiController,
              decoration: InputDecoration(labelText: "Enter UPI ID"),
            ),
            SizedBox(height: 10),

            // Text Field for Amount (Optional)
            TextField(
              controller: amountController,
              decoration: InputDecoration(labelText: "Enter Amount (Optional)"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),

            // Button to Generate QR Code
            ElevatedButton(
              onPressed: () {
                String upiId = upiController.text.trim();
                String amount = amountController.text.trim();

                if (upiId.isNotEmpty) {
                  // Generate correct UPI QR data
                  String qrData = "upi://pay?pa=$upiId&pn=UPI%20Payment&mc=0000&tid=123456&tr=987654&tn=Test%20Payment&am=$amount&cu=INR";

                  // Navigate to QR Result Screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QRResultScreen(
                        data: qrData, // Pass formatted UPI data
                        isUrl: true,  // Ensures proper QR handling
                      ),
                    ),
                  );
                }
              },
              child: Text("Generate UPI QR Code"),
            ),
          ],
        ),
      ),
    );
  }
}
