import 'package:bookly_app/Features/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/home/presenation/viewmodel/cubit/similarbook_cubit.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/bookdetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class bookdetails extends StatefulWidget {
  const bookdetails({super.key, required this.books});
  final BookModel books;
  @override
  State<bookdetails> createState() => _bookdetailsState();
}

class _bookdetailsState extends State<bookdetails> {
  void initState() {
    BlocProvider.of<SimilarbookCubit>(
      context,
    ).getdatasimilarebook(q: widget.books.volumeInfo.categories![0]);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: bookdetailsbody(books: widget.books));
  }
}
