class Comment {
  final int postId;
  final int id;
  final String name;
  final String email;
  final String body;

  Comment({
    required this.body,
    required this.id,
    required this.name,
    required this.email,
    required this.postId,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'postId': int postId,
        'id': int id,
        'email': String email,
        'body': String body,
        'name': String name,
      } =>
        Comment(body: body, id: id, postId: postId, email: email, name: name),
      _ => throw FormatException("Invalid Comment Format"),
    };
  }
}
