class Opportunity {
  final String id;
  final String name;
  final String? imageAsset;
  final String? imageUrl;

  const Opportunity({
    required this.id,
    required this.name,
    this.imageAsset,
    this.imageUrl,
  });
}
