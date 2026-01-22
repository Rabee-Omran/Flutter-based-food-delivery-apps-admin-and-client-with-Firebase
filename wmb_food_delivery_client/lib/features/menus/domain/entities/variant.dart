import 'package:equatable/equatable.dart';

class VariantOption extends Equatable {
  final String name;

  const VariantOption({required this.name});

  @override
  List<Object?> get props => [name];
}

class Variant extends Equatable {
  final String name;
  final List<VariantOption> options;

  const Variant({required this.name, required this.options});

  @override
  List<Object?> get props => [name, options];
}
