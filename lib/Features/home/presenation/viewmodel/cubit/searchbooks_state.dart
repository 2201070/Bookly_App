part of 'searchbooks_cubit.dart';

sealed class SearchbooksState extends Equatable {
  const SearchbooksState();

  @override
  List<Object> get props => [];
}

final class SearchbooksInitial extends SearchbooksState {}

final class Searchbooksloading extends SearchbooksState {}

final class Searchbookssuccess extends SearchbooksState {
  final List<BookModel> books;
  Searchbookssuccess({required this.books});
}

final class Searchbooksfailer extends SearchbooksState {
  final String errormessage;

  Searchbooksfailer({required this.errormessage});
}
