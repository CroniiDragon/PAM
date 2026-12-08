import 'package:equatable/equatable.dart';

class ColorOption extends Equatable {
  final String id;
  final String name;

  /// Cod hex, ex: "#E9C5AC".
  final String hex;

  const ColorOption({required this.id, required this.name, required this.hex});

  factory ColorOption.fromJson(Map<String, dynamic> json) => ColorOption(
        id: json['id'] as String,
        name: json['name'] as String,
        hex: json['value'] as String,
      );

  /// Valoare ARGB pentru `Color(...)`.
  int get argb => int.parse('FF${hex.replaceFirst('#', '')}', radix: 16);

  @override
  List<Object?> get props => [id, name, hex];
}
