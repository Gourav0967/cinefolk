class UserEntity {
  final int id;
  final String name;
  final String? avatarUrl;
  final String? avatarPath;
  final bool isSynced;

  UserEntity({
    required this.id,
    required this.name,
    this.avatarPath,
    this.avatarUrl,
    required this.isSynced,
  });
}
