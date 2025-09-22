part of 'newsseller_cubit.dart';

sealed class NewssellerState extends Equatable {
  const NewssellerState();

  @override
  List<Object> get props => [];
}

final class NewssellerInitial extends NewssellerState {}

final class Newssellerloading extends NewssellerState {}

final class Newssellersuccess extends NewssellerState {
  final List<BookModel> books;
  Newssellersuccess(this.books);
}

final class Newssellerfail extends NewssellerState {
  final String errorMaeeage;

  Newssellerfail(this.errorMaeeage);
}
