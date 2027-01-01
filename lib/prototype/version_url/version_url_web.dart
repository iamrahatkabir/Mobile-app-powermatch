import 'package:web/web.dart' as web;

/// Replaces the `?…` part of the address, keeping the path and the app's #/route.
void setQueryInUrl(String query) => _replace('?$query');

/// Removes the `?…` part (landing page), so a refresh stays on the landing page.
void clearQueryInUrl() => _replace('');

void _replace(String search) {
  final location = web.window.location;
  final url = '${location.pathname}$search${location.hash}';
  web.window.history.replaceState(web.window.history.state, '', url);
}
