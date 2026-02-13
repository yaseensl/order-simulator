class UserModel {
  final String name;
  final String firstLanguage;
  final String secondLanguage;

  const UserModel({
    required this.name,
    required this.firstLanguage,
    required this.secondLanguage,
  });

  toJson() {
    return {
      "Name": name,
      "First Language": firstLanguage,
      "Second Language": secondLanguage,
    };
  }
}
