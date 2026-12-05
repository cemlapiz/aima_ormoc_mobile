/// The link that opens a place in the phone's maps app (R3.6): never an embedded map. [mapsQuery] is the place's
/// coordinates when it has them, otherwise its address, as the server sends it. A universal link, so the maps app opens
/// when there is one and the browser otherwise.
Uri locationLink(String mapsQuery) => Uri.https(
  'www.google.com',
  '/maps/search/',
  {'api': '1', 'query': mapsQuery},
);

/// A drive's venue.
Uri driveLocationLink(String mapsQuery) => locationLink(mapsQuery);

/// The link that starts a call to a facility's public phone number. Anything that is not a digit or a leading plus (the
/// spaces, dashes and brackets a number is written with) is left out.
Uri phoneLink(String number) =>
    Uri(scheme: 'tel', path: number.replaceAll(RegExp(r'[^0-9+]'), ''));
