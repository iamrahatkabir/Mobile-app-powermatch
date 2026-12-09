// Prototype only: keeps `?v=<n>` in the web address in step with the running
// tutorial version, so the link can be copied and shared. No-op on Android/iOS.
export 'version_url_stub.dart' if (dart.library.js_interop) 'version_url_web.dart';
