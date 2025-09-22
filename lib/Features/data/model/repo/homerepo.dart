import 'package:bookly_app/Features/data/model/book_model/book_model.dart';
import 'package:bookly_app/core/Failuresstate.dart';
import 'package:dartz/dartz.dart';

abstract class Homerepo {
  Future<Either<Failuresstate, List<BookModel>>> BestNewsetsBook();
  Future<Either<Failuresstate, List<BookModel>>> FeaturedataBook();
  Future<Either<Failuresstate, List<BookModel>>> FeaturesimilarBook({
    required String q,
  });
  Future<Either<Failuresstate, List<BookModel>>> searchBooks({
    required String query,
  });
}
