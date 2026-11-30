enum DeviceType { mobile, tablet, desktop }

DeviceType checkDevice(double screenWidth) {
  if (screenWidth > 1300) {
    return DeviceType.desktop;
  } else if (screenWidth <= 1300 && screenWidth >= 600) {
    return DeviceType.tablet;
  } else {
    return DeviceType.mobile;
  }
}
