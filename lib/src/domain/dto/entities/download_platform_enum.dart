enum DownloadPlatformEnum {
  linux('Linux'),
  windows('Windows'),
  macos('macOS'),
  web('Web'),
  android('Android'),
  ios('iOS');

  const DownloadPlatformEnum(this.label);

  final String label;
}
