import 'package:bookly_app/Features/home/presenation/viewmodel/cubit/similarbook_cubit.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/texterrormessage.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class listviewpage2 extends StatelessWidget {
  const listviewpage2({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilarbookCubit, SimilarbookState>(
      builder: (context, state) {
        if (state is Similarbooksuccess) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.18,
            child: ListView.builder(
              itemCount: state.books.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(6),
                  child: containerimage(
                    urlimage:
                        state.books[index].volumeInfo.imageLinks.thumbnail,
                  ),
                );
              },
            ),
          );
        } else if (state is Similarbookfailer) {
          return Center(
            child: Texterrormessage(errormaeeage: state.errormaessgae),
          );
        } else {
          return Shimmer.fromColors(
            baseColor: Colors.grey[700]!,
            highlightColor: Colors.grey[600]!,
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.18,
              child: ListView.builder(
                itemCount: 5,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.all(6),
                    child: Container(
                      width: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        }
      },
    );
  }
}

class containerimage extends StatelessWidget {
  const containerimage({super.key, required this.urlimage});
  final String urlimage;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.18,
      child: AspectRatio(
        aspectRatio: 2.65 / 4,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: urlimage,
            fit: BoxFit.fill,
            errorWidget: (context, url, error) =>
                Icon(Icons.error, color: Colors.red, size: 40),
          ),
        ),
      ),
    );
  }
}
