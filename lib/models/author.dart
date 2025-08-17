class Author {
  final int id;
  final String name;
  final String username;
  final String email;
  final Map<String, dynamic> address;
  final String phone;
  final String website;
  final Map<String, dynamic>? company;

  Author({
    required this.address,
    required this.email,
    required this.id,
    required this.name,
    required this.phone,
    required this.username,
    required this.website,
    required this.company,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'id': int id,
        'name': String name,
        'username': String username,
        'email': String email,
        'address': Map<String, dynamic> address,
        'phone': String phone,
        'website': String website,
        'company': Map<String, dynamic> company,
      } =>
        Author(
          address: address,
          email: email,
          id: id,
          name: name,
          phone: phone,
          username: username,
          website: website,
          company: company,
        ),
      _ => throw FormatException("Invalid Author Data Structure"),
    };
  }
}
