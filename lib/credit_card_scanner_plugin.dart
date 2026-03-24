
import 'credit_card_scanner_plugin_platform_interface.dart';

class CreditCardScannerPlugin {
  Future<String?> getPlatformVersion() {
    return CreditCardScannerPluginPlatform.instance.getPlatformVersion();
  }
}
