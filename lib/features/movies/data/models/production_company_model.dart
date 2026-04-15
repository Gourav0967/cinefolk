class ProductionCompanyModel {
  final int id;
  final String name;
  final String? logoPath;

  ProductionCompanyModel({
    required this.id,
    required this.name,
    this.logoPath,
  });

  factory ProductionCompanyModel.fromJson(Map<String, dynamic> json) {
    return ProductionCompanyModel(
      id: json['id'],
      name: json['name'],
      logoPath: json['logo_path'],
    );
  }
}