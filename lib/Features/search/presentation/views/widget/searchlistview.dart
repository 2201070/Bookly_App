import 'package:bookly_app/Features/home/presenation/viewmodel/cubit/searchbooks_cubit.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/itemBestSeller.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/texterrormessage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class searchlistview extends StatelessWidget {
  const searchlistview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchbooksCubit, SearchbooksState>(
      builder: (context, state) {
        if (state is Searchbookssuccess) {
          return ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: itemBestSeller(books: state.books[index]),
              );
            },
          );
        } else if (state is Searchbooksfailer) {
          return Center(
            child: Texterrormessage(errormaeeage: state.errormessage),
          );
        } else if (state is Searchbooksloading) {
          return const Center(child: CircularProgressIndicator());
        } else {
          return const Center(child: Text('Start typing to search for books'));
        }
      },
    );
  }
}
