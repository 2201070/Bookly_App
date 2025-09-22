import 'package:dio/dio.dart';
import 'package:bookly_app/Features/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/data/model/repo/homerepo.dart';
import 'package:bookly_app/core/Apirequest.dart';
import 'package:bookly_app/core/Failuresstate.dart';
import 'package:dartz/dartz.dart';

class homerepocode implements Homerepo {
  final Apirequest apirequest;

  homerepocode(this.apirequest);

  @override
  Future<Either<Failuresstate, List<BookModel>>> BestNewsetsBook() async {
    try {
      var response = await apirequest.request(
        q: 'volumes?orderBy=newest&q=fantasy+novels&maxResults=40',
      );
      List<BookModel> bookmodel = [];
      for (var item in response['items']) {
        if (item['volumeInfo']?['imageLinks']?['thumbnail'] != null &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'noimage',
            ) &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'default',
            ) &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains('blank') &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'nocover',
            )) {
          String bookId = item['id'];
          String highQualityUrl =
              'http://books.google.com/books/content?id=$bookId&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api&fife=w800-h1200';
          item['volumeInfo']['imageLinks']['thumbnail'] = highQualityUrl;
          var data = BookModel.fromJson(item);
          bookmodel.add(data);
        }
      }
      if (bookmodel.isEmpty) {
        return left(
          servicefailer('No books with valid high-quality covers found'),
        );
      }
      return right(bookmodel);
    } catch (e) {
      if (e is DioException) {
        return left(servicefailer.fromjson(e));
      } else {
        return left(servicefailer(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failuresstate, List<BookModel>>> FeaturedataBook() async {
    try {
      var response = await apirequest.request(
        q: 'volumes?q=science+fiction+books&maxResults=40',
      );
      List<BookModel> bookmodel = [];
      for (var item in response['items']) {
        if (item['volumeInfo']?['imageLinks']?['thumbnail'] != null &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'noimage',
            ) &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'default',
            ) &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains('blank') &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'nocover',
            )) {
          String bookId = item['id'];
          String highQualityUrl =
              'http://books.google.com/books/content?id=$bookId&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api&fife=w800-h1200';
          item['volumeInfo']['imageLinks']['thumbnail'] = highQualityUrl;
          var data = BookModel.fromJson(item);
          bookmodel.add(data);
        }
      }
      if (bookmodel.isEmpty) {
        return left(
          servicefailer('No books with valid high-quality covers found'),
        );
      }
      return right(bookmodel);
    } catch (e) {
      if (e is DioException) {
        return left(servicefailer.fromjson(e));
      } else {
        return left(servicefailer(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failuresstate, List<BookModel>>> FeaturesimilarBook({
    required String q,
  }) async {
    try {
      var response = await apirequest.request(
        q: 'volumes?orderBy=newest&Sorting=relevance&q=fantasy+novels&maxResults=40',
      );
      List<BookModel> bookmodel = [];
      for (var item in response['items']) {
        if (item['volumeInfo']?['imageLinks']?['thumbnail'] != null &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'noimage',
            ) &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'default',
            ) &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains('blank') &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'nocover',
            )) {
          String bookId = item['id'];
          String highQualityUrl =
              'http://books.google.com/books/content?id=$bookId&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api&fife=w800-h1200';
          item['volumeInfo']['imageLinks']['thumbnail'] = highQualityUrl;
          var data = BookModel.fromJson(item);
          bookmodel.add(data);
        }
      }
      if (bookmodel.isEmpty) {
        return left(
          servicefailer('No books with valid high-quality covers found'),
        );
      }
      return right(bookmodel);
    } catch (e) {
      if (e is DioException) {
        return left(servicefailer.fromjson(e));
      } else {
        return left(servicefailer(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failuresstate, List<BookModel>>> searchBooks({
    required String query,
  }) async {
    try {
      var response = await apirequest.request(
        q: 'volumes?q=$query&maxResults=40',
      );
      List<BookModel> bookmodel = [];
      for (var item in response['items']) {
        if (item['volumeInfo']?['imageLinks']?['thumbnail'] != null &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'noimage',
            ) &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'default',
            ) &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains('blank') &&
            !item['volumeInfo']['imageLinks']['thumbnail'].contains(
              'nocover',
            )) {
          String bookId = item['id'];
          String highQualityUrl =
              'http://books.google.com/books/content?id=$bookId&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api&fife=w800-h1200';
          item['volumeInfo']['imageLinks']['thumbnail'] = highQualityUrl;
          var data = BookModel.fromJson(item);
          bookmodel.add(data);
        }
      }
      if (bookmodel.isEmpty) {
        return left(
          servicefailer('No books with valid high-quality covers found'),
        );
      }
      return right(bookmodel);
    } catch (e) {
      if (e is DioException) {
        return left(servicefailer.fromjson(e));
      } else {
        return left(servicefailer(e.toString()));
      }
    }
  }
}
