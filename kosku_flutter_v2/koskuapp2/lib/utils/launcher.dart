import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Membuka link di aplikasi luar (WhatsApp, browser, Google Maps).
Future<void> bukaUrl(BuildContext context, Uri uri) async {
  var berhasil = false;
  try {
    berhasil = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    berhasil = false;
  }
  if (!berhasil && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tidak bisa membuka tautan ini')),
    );
  }
}
