enum DownloadPlatformEnum {
  linux('Linux'),
  windows('Windows'),
  macos('macOS'),
  web('Web');

  const DownloadPlatformEnum(this.label);

  final String label;
}
