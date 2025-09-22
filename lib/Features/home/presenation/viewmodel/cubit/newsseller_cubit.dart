import 'package:bloc/bloc.dart';
import 'package:bookly_app/Features/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/data/model/repo/homerepo.dart';
import 'package:equatable/equatable.dart';

part 'newsseller_state.dart';

class NewssellerCubit extends Cubit<NewssellerState> {
  NewssellerCubit(this.homerepo) : super(NewssellerInitial());
  final Homerepo homerepo;
  Future<void> getdataNewsseller() async {
    emit(Newssellerloading());
    var result = await homerepo.BestNewsetsBook();
    result.fold(
      (fail) {
        emit(Newssellerfail(fail.errorMessage));
      },
      (books) {
        emit(Newssellersuccess(books));
      },
    );
  }
}
