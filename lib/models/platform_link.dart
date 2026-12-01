class PlatformLink {
  final String label;
  final String? url;

  const PlatformLink({
    required this.label,
    this.url,
  });

  bool get isLinked => url != null && url!.isNotEmpty;
}
