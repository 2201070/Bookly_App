import 'package:bloc/bloc.dart';
import 'package:bookly_app/Features/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/data/model/repo/homerepocode.dart';
import 'package:equatable/equatable.dart';

part 'searchbooks_state.dart';

class SearchbooksCubit extends Cubit<SearchbooksState> {
  SearchbooksCubit(this.homerepo) : super(SearchbooksInitial());
  final homerepocode homerepo;

  Future<void> searchBooks({required String query}) async {
    if (query.isEmpty) {
      emit(SearchbooksInitial());
      return;
    }
    emit(Searchbooksloading());
    var result = await homerepo.searchBooks(query: query);
    result.fold(
      (fail) => emit(Searchbooksfailer(errormessage: fail.errorMessage)),
      (books) => emit(Searchbookssuccess(books: books)),
    );
  }
}
