import 'package:flutter_test/flutter_test.dart';
import 'package:credit_card_scanner_plugin/credit_card_scanner_plugin.dart';
import 'package:credit_card_scanner_plugin/credit_card_scanner_plugin_platform_interface.dart';
import 'package:credit_card_scanner_plugin/credit_card_scanner_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockCreditCardScannerPluginPlatform
    with MockPlatformInterfaceMixin
    implements CreditCardScannerPluginPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final CreditCardScannerPluginPlatform initialPlatform = CreditCardScannerPluginPlatform.instance;

  test('$MethodChannelCreditCardScannerPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelCreditCardScannerPlugin>());
  });

  test('getPlatformVersion', () async {
    CreditCardScannerPlugin creditCardScannerPlugin = CreditCardScannerPlugin();
    MockCreditCardScannerPluginPlatform fakePlatform = MockCreditCardScannerPluginPlatform();
    CreditCardScannerPluginPlatform.instance = fakePlatform;

    expect(await creditCardScannerPlugin.getPlatformVersion(), '42');
  });
}
