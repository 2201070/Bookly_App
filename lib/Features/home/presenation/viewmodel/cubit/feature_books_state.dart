part of 'feature_books_cubit.dart';

abstract class FeatureBooksState extends Equatable {
  const FeatureBooksState();
  @override
  List<Object> get props => [];
}

class FeatureBooksInitial extends FeatureBooksState {}

class FeatureBooksloading extends FeatureBooksState {}

class FeatureBooksfail extends FeatureBooksState {
  final String errorMessage;
  const FeatureBooksfail(this.errorMessage);
}

class FeatureBookssuccess extends FeatureBooksState {
  final List<BookModel> books;
  const FeatureBookssuccess(this.books);
}
