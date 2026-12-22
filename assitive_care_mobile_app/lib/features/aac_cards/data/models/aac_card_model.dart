import 'package:equatable/equatable.dart';

class AacCategoryModel extends Equatable {
  final String id;
  final String name;
  final String iconName;

  const AacCategoryModel({
    required this.id,
    required this.name,
    required this.iconName,
  });

  factory AacCategoryModel.fromJson(Map<String, dynamic> json) {
    return AacCategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      iconName: json['iconName'] as String? ?? 'emotions',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'iconName': iconName,
      };

  @override
  List<Object?> get props => [id, name, iconName];
}

class AacCardModel extends Equatable {
  final String id;
  final String text;
  final String iconName;
  final String categoryId;
  final bool isCustom;

  const AacCardModel({
    required this.id,
    required this.text,
    required this.iconName,
    required this.categoryId,
    this.isCustom = false,
  });

  factory AacCardModel.fromJson(Map<String, dynamic> json) {
    return AacCardModel(
      id: json['id'] as String,
      text: json['text'] as String,
      iconName: json['iconName'] as String? ?? 'custom',
      categoryId: json['categoryId'] as String? ?? 'cat_001',
      isCustom: json['isCustom'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'iconName': iconName,
        'categoryId': categoryId,
        'isCustom': isCustom,
      };

  @override
  List<Object?> get props => [id, text, iconName, categoryId, isCustom];
}
