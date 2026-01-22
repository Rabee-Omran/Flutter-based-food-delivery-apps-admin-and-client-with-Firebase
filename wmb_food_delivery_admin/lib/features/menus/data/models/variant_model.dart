import '../../domain/entities/variant.dart';

class VariantOptionModel extends VariantOption {
  const VariantOptionModel({required super.name});

  factory VariantOptionModel.fromJson(Map<String, dynamic> json) {
    return VariantOptionModel(
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }

  factory VariantOptionModel.fromEntity(VariantOption entity) {
    return VariantOptionModel(
      name: entity.name,
    );
  }
}

class VariantModel extends Variant {
  const VariantModel({
    required super.name,
    required super.options,
  });

  factory VariantModel.fromJson(Map<String, dynamic> json) {
    return VariantModel(
      name: json['name'] ?? '',
      options: json['options'] != null
          ? (json['options'] as List)
              .map((v) => VariantOptionModel.fromJson(v as Map<String, dynamic>))
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'options': options
          .map((v) => VariantOptionModel.fromEntity(v).toJson())
          .toList(),
    };
  }

  factory VariantModel.fromEntity(Variant entity) {
    return VariantModel(
      name: entity.name,
      options: entity.options
          .map((v) => VariantOptionModel.fromEntity(v))
          .toList(),
    );
  }
}

