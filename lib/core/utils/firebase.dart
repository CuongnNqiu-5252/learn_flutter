import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

/// Upload a single file to Firebase Storage.
/// Returns the download URL of the uploaded file.
///
/// [file] - The file to upload
/// [userId] - Used to organize files by user
/// [folder] - Subfolder name (e.g. 'posts', 'avatars')
/// [onProgress] - Optional callback for upload progress (0.0 to 1.0)
Future<String> uploadFile(
  File file,
  String userId, {
  String folder = 'posts',
  void Function(double progress)? onProgress,
}) async {
  final fileName =
      '${DateTime.now().millisecondsSinceEpoch}_${file.path.split('/').last}';
  final ref = FirebaseStorage.instance.ref().child('$folder/$userId/$fileName');

  final uploadTask = ref.putFile(file);

  // Listen to upload progress if callback is provided
  if (onProgress != null) {
    uploadTask.snapshotEvents.listen((snapshot) {
      final progress = snapshot.bytesTransferred / snapshot.totalBytes;
      onProgress(progress);
    });
  }

  await uploadTask;
  return await ref.getDownloadURL();
}

/// Upload multiple files to Firebase Storage.
/// Returns a list of download URLs.
///
/// [files] - List of files to upload
/// [userId] - Used to organize files by user
/// [folder] - Subfolder name (e.g. 'posts', 'avatars')
/// [onProgress] - Optional callback for overall progress (0.0 to 1.0)
Future<List<String>> uploadMultipleFiles(
  List<File> files,
  String userId, {
  String folder = 'posts',
  void Function(double progress)? onProgress,
}) async {
  final urls = <String>[];
  for (int i = 0; i < files.length; i++) {
    final url = await uploadFile(
      files[i],
      userId,
      folder: folder,
      onProgress: (fileProgress) {
        if (onProgress != null) {
          // Overall progress = (completed files + current file progress) / total files
          final overallProgress = (i + fileProgress) / files.length;
          onProgress(overallProgress);
        }
      },
    );
    urls.add(url);
  }
  onProgress?.call(1.0);
  return urls;
}

/// Delete a file from Firebase Storage by its download URL.
Future<void> deleteFile(String downloadUrl) async {
  final ref = FirebaseStorage.instance.refFromURL(downloadUrl);
  await ref.delete();
}
