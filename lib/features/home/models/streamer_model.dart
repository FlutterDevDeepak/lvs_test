class StreamerModel {
  final String id;
  final String name;
  final String viewerCount;
  final String country;
  final String flagEmoji;
  final String imageUrl;
  final String avatarUrl;
  bool isFollowing;

  StreamerModel({
    required this.id,
    required this.name,
    required this.viewerCount,
    required this.country,
    required this.flagEmoji,
    required this.imageUrl,
    required this.avatarUrl,
    this.isFollowing = false,
  });

  StreamerModel copyWith({
    String? id,
    String? name,
    String? viewerCount,
    String? country,
    String? flagEmoji,
    String? imageUrl,
    String? avatarUrl,
    bool? isFollowing,
  }) {
    return StreamerModel(
      id: id ?? this.id,
      name: name ?? this.name,
      viewerCount: viewerCount ?? this.viewerCount,
      country: country ?? this.country,
      flagEmoji: flagEmoji ?? this.flagEmoji,
      imageUrl: imageUrl ?? this.imageUrl,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isFollowing: isFollowing ?? this.isFollowing,
    );
  }
}
