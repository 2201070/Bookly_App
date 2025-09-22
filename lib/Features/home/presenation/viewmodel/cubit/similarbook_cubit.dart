import 'package:bloc/bloc.dart';
import 'package:bookly_app/Features/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/data/model/repo/homerepo.dart';
import 'package:equatable/equatable.dart';

part 'similarbook_state.dart';

class SimilarbookCubit extends Cubit<SimilarbookState> {
  SimilarbookCubit(this.homerepo) : super(SimilarbookInitial());
  final Homerepo homerepo;
  Future<void> getdatasimilarebook({required String q}) async {
    emit(Similarbooklooading());
    var result = await homerepo.FeaturesimilarBook(q: q);
    result.fold(
      (fail) {
        emit(Similarbookfailer(fail.errorMessage));
      },
      (books) {
        emit(Similarbooksuccess(books));
      },
    );
  }
}
