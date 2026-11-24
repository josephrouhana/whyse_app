import 'package:flutter/material.dart';
import 'package:redstreakapp/core/constants/app_constants.dart';
import 'package:redstreakapp/core/widgets/custom_toast.dart';
import 'package:url_launcher/url_launcher.dart';

/// Public pages on the Whyse website and the support inbox.
class ExternalLinks {
  ExternalLinks._();

  static final Uri support = Uri.https(AppConstants.domain, '/support');
  static final Uri privacyPolicy = Uri.https(AppConstants.domain, '/privacy');
  static const String contactEmail = 'info@whyse.com';

  static final Uri feedbackEmail = Uri(
    scheme: 'mailto',
    path: contactEmail,
    query: 'subject=${Uri.encodeComponent('Whyse feedback')}',
  );

  /// Opens [uri] outside the app (browser or mail app). Shows an error toast
  /// if nothing on the device can open it.
  static Future<void> open(BuildContext context, Uri uri) async {
    bool opened = false;
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false;
    }
    if (!opened && context.mounted) {
      AppToast.error(
        context,
        uri.scheme == 'mailto'
            ? 'No email app found. Write to us at $contactEmail'
            : 'Could not open ${uri.toString()}',
      );
    }
  }
}
