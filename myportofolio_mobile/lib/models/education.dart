import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  const Education({
    this.id,
    required this.institution,
    required this.degree,
    required this.startYear,
    this.endYear = '',
  });

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String institution;
  final String degree;
  final String startYear;
  @JsonKey(defaultValue: '')
  final String endYear;

  Map<String, dynamic> toJson() => _$EducationToJson(this);
}
