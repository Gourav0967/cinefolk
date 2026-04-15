class SpokenLanguageModel {
  final String englishName;
  final String name;
  final String isoCode;

  SpokenLanguageModel({
    required this.englishName,
    required this.name,
    required this.isoCode
  });

  factory SpokenLanguageModel.fromJson(Map<String, dynamic> json) {
    return SpokenLanguageModel(
      englishName: json['english_name'],
      name: json['name'],
      isoCode: json['iso_639_1']
    );
  }
}