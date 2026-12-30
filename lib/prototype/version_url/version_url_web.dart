import 'package:web/web.dart' as web;

/// Replaces `?v=` in the address bar, keeping the path and the app's #/route.
void setVersionInUrl(int version) {
  final location = web.window.location;
  final url = '${location.pathname}?v=$version${location.hash}';
  web.window.history.replaceState(web.window.history.state, '', url);
}

/// Removes `?v=` (landing page), so a refresh stays on the landing page.
void clearVersionInUrl() {
  final location = web.window.location;
  final url = '${location.pathname}${location.hash}';
  web.window.history.replaceState(web.window.history.state, '', url);
}
