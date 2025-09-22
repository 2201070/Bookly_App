import 'package:bloc/bloc.dart';
import 'package:bookly_app/Features/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/data/model/repo/homerepo.dart';
import 'package:equatable/equatable.dart';
part 'feature_books_state.dart';

class FeatureBooksCubit extends Cubit<FeatureBooksState> {
  FeatureBooksCubit(this.homerepo) : super(FeatureBooksInitial());
  final Homerepo homerepo;
  Future<void> getdatafeaturebook() async {
    emit(FeatureBooksloading());
    var result = await homerepo.FeaturedataBook();
    result.fold(
      (fail) {
        emit(FeatureBooksfail(fail.errorMessage));
      },
      (books) {
        emit(FeatureBookssuccess(books));
      },
    );
  }
}
