class UserModel {
  final String uid;
  final String username;
  final String bio;
  final String profileImageUrl;
  final int followersCount;
  final int followingCount;

  UserModel({
    required this.uid,
    required this.username,
    required this.bio,
    required this.profileImageUrl,
    required this.followersCount,
    required this.followingCount,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'username': username,
      'bio': bio,
      'profileImageUrl': profileImageUrl,
      'followersCount': followersCount,
      'followingCount': followingCount,
    };
  }
}