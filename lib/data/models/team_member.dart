class TeamMember {
  final String id;
  final String name;
  final String? avatarAsset;
  final String? avatarUrl;

  const TeamMember({
    required this.id,
    required this.name,
    this.avatarAsset,
    this.avatarUrl,
  });
}
