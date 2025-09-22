import 'package:bookly_app/Features/home/presenation/viewmodel/cubit/newsseller_cubit.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/itemBestSeller.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/texterrormessage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class listviewbody2 extends StatelessWidget {
  const listviewbody2({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewssellerCubit, NewssellerState>(
      builder: (context, state) {
        if (state is Newssellersuccess) {
          return ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: itemBestSeller(books: state.books[index]),
              );
            },
          );
        } else if (state is Newssellerfail) {
          return Center(
            child: Texterrormessage(errormaeeage: state.errorMaeeage),
          );
        } else {
          return Shimmer.fromColors(
            baseColor: Colors.grey[700]!,
            highlightColor: Colors.grey[600]!,
            child: ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: 5,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Container(
                    height: 120,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                );
              },
            ),
          );
        }
      },
    );
  }
}
