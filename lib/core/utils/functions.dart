import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:web/web.dart' as web;

class Functions {
  void openinNewTab() {
    const route = '/initiator-1'; // the route you want to open

    if (kIsWeb) {
      final origin = web.window.location.origin;
      final url = '$origin$route';

      // Create anchor element and click it to open in new tab
      final anchor = web.HTMLAnchorElement();
      anchor.href = url;
      anchor.target = '_blank';
      anchor.rel = 'noopener noreferrer';
      web.document.body?.appendChild(anchor);
      anchor.click();
      anchor.remove();
    } else {
      // fallback for non-web (mobile/desktop)
      Get.toNamed(route);
    }
  }
}
