import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'credit_card_scanner_plugin_method_channel.dart';

abstract class CreditCardScannerPluginPlatform extends PlatformInterface {
  /// Constructs a CreditCardScannerPluginPlatform.
  CreditCardScannerPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static CreditCardScannerPluginPlatform _instance = MethodChannelCreditCardScannerPlugin();

  /// The default instance of [CreditCardScannerPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelCreditCardScannerPlugin].
  static CreditCardScannerPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [CreditCardScannerPluginPlatform] when
  /// they register themselves.
  static set instance(CreditCardScannerPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
