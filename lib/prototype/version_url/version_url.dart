// Prototype only: keeps the open design and version in the web address, so a refresh
// stays on it and the link can be shared. No-op on Android/iOS.
//   ?design=show-interest-in-a-job&v=b   a design from the landing page
//   ?v=5                                 a guided tutorial (1–5)
export 'version_url_stub.dart' if (dart.library.js_interop) 'version_url_web.dart';
