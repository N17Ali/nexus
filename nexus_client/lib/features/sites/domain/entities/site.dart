import 'package:equatable/equatable.dart';

class Site extends Equatable {
  final int id;
  final String name;

  const Site({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}
