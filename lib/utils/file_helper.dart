import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';

Future<String> getDownloadPath() async {
  Directory? directory;

  if (Platform.isAndroid) {
    directory = await getExternalStorageDirectory(); // Gets Android's external storage path uses mediastore API
    // directory = Directory('/storage/emulated/0/Download'); // Manually set for Android - this is due to scoped storage restrictions above android 10
  } else {
    directory = await getApplicationDocumentsDirectory();
  }

  return directory!.path;
}

Future<void> saveFile(Uint8List bytes, String fileName) async {
  try {
    final path = await getDownloadPath();
    final file = File('$path/$fileName');
    await file.writeAsBytes(bytes);
    print("File saved at: ${file.path}");
  } catch (e) {
    print("Error saving file: $e");
  }
}
