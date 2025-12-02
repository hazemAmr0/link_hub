import 'package:equatable/equatable.dart';

abstract class LinkState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LinkInitial extends LinkState {}

class LinkLoading extends LinkState {}

class LinkLoaded extends LinkState {
  final List<Map<String, dynamic>> links;
  LinkLoaded({required this.links});

  @override
  List<Object?> get props => [links];
}

class LinkError extends LinkState {
  final String error;
  LinkError({required this.error});

  @override
  List<Object?> get props => [error];
}
