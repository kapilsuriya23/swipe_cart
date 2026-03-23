class UserModel {
  final String id;
  final String name;
  final String email;
  final String initials;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
  }) : initials = _buildInitials(name);

  static String _buildInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  UserModel copyWith({String? name, String? email}) => UserModel(
        id: id,
        name: name ?? this.name,
        email: email ?? this.email,
        createdAt: createdAt,
      );

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
        id: j['id'].toString(),
        name: j['name'] as String,
        email: j['email'] as String,
        createdAt: DateTime.tryParse(
              (j['createdAt'] ?? j['created_at'] ?? '') as String,
            ) ??
            DateTime.now(),
      );
}
