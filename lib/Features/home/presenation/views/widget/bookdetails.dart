import 'package:bookly_app/Features/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/appbarview2.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/iconbuttonpage2.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/listviewpage2.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/reating.dart';
import 'package:bookly_app/core/style.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class bookdetailsbody extends StatelessWidget {
  const bookdetailsbody({super.key, required this.books});
  final BookModel books;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 17),
      child: Column(
        children: [
          SizedBox(height: 35),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7),
            child: appbarview2(),
          ),
          SizedBox(height: 4),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.34,
            child: AspectRatio(
              aspectRatio: 2.7 / 4,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    fit: BoxFit.fill,
                    image: NetworkImage(books.volumeInfo.imageLinks.thumbnail),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 18),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                books.volumeInfo.title!,
                style: style.sizetext27,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 2),
              SizedBox(
                width: MediaQuery.of(context).size.width * .5,
                child: Text(
                  books.volumeInfo.authors![0],
                  style: style.small2,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 5),
              rating(
                mainAxisAlignment: MainAxisAlignment.center,
                ratting: books.volumeInfo.averageRating ?? 0,
                count: books.volumeInfo.ratingsCount ?? 0,
              ),
              SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: iconbuttonpage2(
                      text: 'Free',
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        topLeft: Radius.circular(12),
                      ),
                      onPressed: () {},
                    ),
                  ),
                  iconbuttonpage2(
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    text: 'Preview',
                    color: Colors.tealAccent,
                    onPressed: () async {
                      Uri url = Uri.parse(books.volumeInfo.previewLink!);
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url);
                      }
                    },
                  ),
                  SizedBox(height: 8),
                ],
              ),
              SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.only(right: 165),
                child: Text(
                  'Discover Your Next Read',
                  style: style.sizetextt20,
                ),
              ),
              SizedBox(height: 10),
              listviewpage2(),
              // SizedBox(height: 20),
            ],
          ),
        ],
      ),
    );
  }
}
