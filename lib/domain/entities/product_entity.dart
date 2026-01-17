import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String title;
  final double price;
  final String imageUrl;
  final String description;

  const ProductEntity({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.description,
  });

  @override
  List<Object?> get props => [id, title, price, imageUrl, description];
}
