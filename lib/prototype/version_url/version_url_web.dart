import 'package:web/web.dart' as web;

/// Replaces `?v=` in the address bar, keeping the path and the app's #/route.
void setVersionInUrl(int version) {
  final location = web.window.location;
  final url = '${location.pathname}?v=$version${location.hash}';
  web.window.history.replaceState(web.window.history.state, '', url);
}
