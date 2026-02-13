import 'package:equatable/equatable.dart';

class ScopeOfWorkState extends Equatable {
  const ScopeOfWorkState({
    this.name,
    this.description,
    this.sections = const [],
  });

  final String? name;
  final String? description;
  final List<ScopeOfWorkSection> sections;

  @override
  List<Object?> get props => [name, description, sections];
}

class ScopeOfWorkSection {
  ScopeOfWorkSection({
    required this.id,
    required this.name,
    required this.description,
  });

  int id;
  String name;
  String description;
}
