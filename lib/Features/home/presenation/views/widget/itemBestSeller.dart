import 'package:bookly_app/Features/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/reating.dart';
import 'package:bookly_app/core/style.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class itemBestSeller extends StatelessWidget {
  const itemBestSeller({super.key, required this.books});
  final BookModel books;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/bookdetails', extra: books);
      },
      child: SizedBox(
        height: 140,
        child: Row(
          children: [
            AspectRatio(
              aspectRatio: 2.6 / 4,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(15),
                child: CachedNetworkImage(
                  imageUrl: books.volumeInfo.imageLinks.thumbnail,
                  fit: BoxFit.fill,
                  errorWidget: (context, url, error) =>
                      Icon(Icons.error, color: Colors.red, size: 40),
                ),
              ),
            ),
            SizedBox(width: 25),
            textlistview2(books: books),
            //SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class textlistview2 extends StatelessWidget {
  const textlistview2({super.key, required this.books});
  final BookModel books;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width * .5,
            child: Text(
              books.volumeInfo.title ?? "No Title",
              style: style.sizetext20,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
          SizedBox(height: 3),
          SizedBox(
            width: MediaQuery.of(context).size.width * .5,
            child: Text(
              books.volumeInfo.authors?.first ?? "Unknown Author",
              style: style.small,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          SizedBox(height: 3),
          Row(
            children: [
              Text(
                'Free',
                style: style.sizetext18.copyWith(fontWeight: FontWeight.bold),
              ),
              Spacer(),
              rating(
                ratting: books.volumeInfo.averageRating ?? 0,
                count: books.volumeInfo.ratingsCount ?? 0,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
