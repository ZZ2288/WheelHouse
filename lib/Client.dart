class Client {
  String email; // ✅ قابل للتعديل
  String password; // ✅ قابل للتعديل
  String fullName;
  String imageUrl;

  Client({
    required this.email,
    required this.password,
    required this.fullName,
    required this.imageUrl,
  });
}
