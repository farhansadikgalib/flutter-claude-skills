import 'package:pigeon/pigeon.dart';

// #region skill
@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/battery.g.dart',
    kotlinOut: 'android/app/src/main/kotlin/com/example/app/Battery.g.kt',
    kotlinOptions: KotlinOptions(package: 'com.example.app'),
    swiftOut: 'ios/Runner/Battery.g.swift',
  ),
)
@HostApi()
abstract class BatteryApi {
  @async
  int levelPercent();
}
// #endregion
