import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:intl/intl.dart'; // Import for timestamp

class QRResultScreen extends StatefulWidget {
  final String data;
  final bool isUrl;

  QRResultScreen({required this.data, required this.isUrl});

  @override
  _QRResultScreenState createState() => _QRResultScreenState();
}

class _QRResultScreenState extends State<QRResultScreen> {
  final ScreenshotController screenshotController = ScreenshotController();

  // 📂 Get Download Path
  Future<String> _getDownloadPath() async {
    final Directory? directory = await getExternalStorageDirectory();
    if (directory != null) {
      return "${directory.path}/downloads"; // Ensure 'downloads' folder exists
    }
    return "/storage/emulated/0/Android/data/com.example.scanner/files/downloads";
  }




  // 📌 Request Storage Permission
  Future<bool> _requestStoragePermission() async {
    if (Platform.isAndroid) {
      var status = await Permission.storage.request(); // Android 10 and below
      return status.isGranted;
    }
    return true; // No permission needed for iOS
  }

  // 📌 Generate Unique Filename
  String _generateFilename(String extension) {
    String timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    return "qr_code_$timestamp.$extension";
  }

  // 🖼️ Save QR Image
  Future<void> _saveQrImage() async {
    if (!await _requestStoragePermission()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Storage permission denied!")));
      return;
    }

    try {
      final Uint8List? imageBytes = await screenshotController.capture(pixelRatio: 3.0);
      if (imageBytes == null) throw Exception("Failed to capture QR image");

      final String path = await _getDownloadPath();
      final String filename = "qr_code_${DateTime.now().millisecondsSinceEpoch}.png"; // Unique filename
      final File imageFile = File('$path/$filename');
      await imageFile.writeAsBytes(imageBytes);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Image saved to: ${imageFile.path}")),
      );
    } catch (e) {
      print("Error saving QR image: $e");
    }
  }


  // 📝 Save QR as PDF
  Future<void> _saveQrPdf() async {
    if (!await _requestStoragePermission()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Storage permission denied!")));
      return;
    }

    try {
      final Uint8List? imageBytes = await screenshotController.capture(pixelRatio: 3.0);
      if (imageBytes == null) throw Exception("Failed to capture QR image");

      final pdf = pw.Document();
      final image = pw.MemoryImage(imageBytes);

      pdf.addPage(
        pw.Page(build: (pw.Context context) => pw.Center(child: pw.Image(image))),
      );

      final String path = await _getDownloadPath();
      final String filename = "qr_code_${DateTime.now().millisecondsSinceEpoch}.pdf"; // Unique filename
      final File pdfFile = File('$path/$filename');
      await pdfFile.writeAsBytes(await pdf.save());

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("PDF saved to: ${pdfFile.path}")),
      );
    } catch (e) {
      print("Error saving QR PDF: $e");
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("QR Code Result"), backgroundColor: Colors.blue, foregroundColor: Colors.white),
      body: Screenshot(
        controller: screenshotController,
        child: Container(
          color: Colors.white,
          child: Center(
            child: QrImageView(
              data: widget.data,
              size: 300,
              backgroundColor: Colors.white,
            ),
          ),
        ),
      ),

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 📥 Download Button
          Padding(
            padding: const EdgeInsets.only(left: 30),
            child: FloatingActionButton(
              backgroundColor: Colors.blue,
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            leading: Icon(Icons.image),
                            title: Text("Download as Image"),
                            onTap: () {
                              Navigator.pop(context);
                              _saveQrImage();
                            },
                          ),
                          ListTile(
                            leading: Icon(Icons.picture_as_pdf),
                            title: Text("Download as PDF"),
                            onTap: () {
                              Navigator.pop(context);
                              _saveQrPdf();
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              child: Icon(Icons.download),
            ),
          ),

          // 📤 Share Button
          FloatingActionButton(
            backgroundColor: Colors.blue,
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: Icon(Icons.image),
                          title: Text("Share as Image"),
                          onTap: () async {
                            Navigator.pop(context);
                            await _saveQrImage();
                            final path = await _getDownloadPath();
                            Share.shareXFiles([XFile("$path/${_generateFilename("png")}")]);
                          },
                        ),
                        ListTile(
                          leading: Icon(Icons.picture_as_pdf),
                          title: Text("Share as PDF"),
                          onTap: () async {
                            Navigator.pop(context);
                            await _saveQrPdf();
                            final path = await _getDownloadPath();
                            Share.shareXFiles([XFile("$path/${_generateFilename("pdf")}")]);
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            child: Icon(Icons.share),
          ),
        ],
      ),
    );
  }
}
