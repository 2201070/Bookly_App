part of 'similarbook_cubit.dart';

abstract class SimilarbookState extends Equatable {
  const SimilarbookState();

  @override
  List<Object> get props => [];
}

final class SimilarbookInitial extends SimilarbookState {}

final class Similarbooklooading extends SimilarbookState {}

final class Similarbooksuccess extends SimilarbookState {
  final List<BookModel> books;
  Similarbooksuccess(this.books);
}

final class Similarbookfailer extends SimilarbookState {
  final String errormaessgae;
  Similarbookfailer(this.errormaessgae);
}
