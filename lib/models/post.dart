class Post {
  final int userId;
  final int id;
  final String title;
  final String body;

  Post({
    required this.body,
    required this.id,
    required this.title,
    required this.userId,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'userId': int userId,
        'id': int id,
        'title': String title,
        'body': String body,
      } =>
        Post(body: body, id: id, title: title, userId: userId),
      _ => throw FormatException("Invalid Post Format"),
    };
  }
}
