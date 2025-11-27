import 'package:safe_device/safe_device.dart';

class SecurityService {
  Future<bool> isDeviceSafe() async {
    final isJailBroken = await SafeDevice.isJailBroken;
    // We consider the device safe if it's not jailbroken/rooted and is a real device (not emulator)
    // Note: For development, we might want to allow emulators, but for production, strict checks are better.
    // For this implementation, we'll flag if it's rooted/jailbroken.
    return !isJailBroken;
  }

  Future<bool> isRooted() async {
    return await SafeDevice.isJailBroken;
  }

  Future<bool> isEmulator() async {
    return !(await SafeDevice.isRealDevice);
  }

  Future<bool> isDevelopmentMode() async {
    return await SafeDevice.isDevelopmentModeEnable;
  }
}
