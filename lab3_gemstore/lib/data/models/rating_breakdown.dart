import 'package:equatable/equatable.dart';

class RatingBreakdown extends Equatable {
  final int stars;
  final int percentage;

  const RatingBreakdown({required this.stars, required this.percentage});

  factory RatingBreakdown.fromJson(Map<String, dynamic> json) => RatingBreakdown(
        stars: json['stars'] as int,
        percentage: json['percentage'] as int,
      );

  @override
  List<Object?> get props => [stars, percentage];
}
