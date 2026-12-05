/// The public progress page and the Facebook share dialog supplied by R5.5.
final class RequestShareLinks {
  const RequestShareLinks._({required this.publicPage, required this.facebook});

  /// The web app embeds its canonical public page in the sharer's `u` query
  /// parameter. Decode it once so the configured host and path are preserved.
  static RequestShareLinks? fromShareUrl(String? shareUrl) {
    final facebook = Uri.tryParse(shareUrl ?? '');
    if (facebook == null ||
        facebook.scheme != 'https' ||
        facebook.host != 'www.facebook.com' ||
        facebook.path != '/sharer/sharer.php') {
      return null;
    }

    try {
      final destinations = facebook.queryParametersAll['u'];
      if (destinations == null || destinations.length != 1) return null;
      final publicPage = Uri.tryParse(destinations.single);
      if (publicPage == null ||
          (publicPage.scheme != 'https' && publicPage.scheme != 'http') ||
          publicPage.host.isEmpty ||
          publicPage.userInfo.isNotEmpty) {
        return null;
      }
      return RequestShareLinks._(publicPage: publicPage, facebook: facebook);
    } on FormatException {
      return null;
    }
  }

  /// The public website's absolute progress page URL.
  final Uri publicPage;

  /// The server-provided Facebook dialog URL for [publicPage].
  final Uri facebook;
}
