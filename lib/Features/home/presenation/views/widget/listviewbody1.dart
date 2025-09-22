import 'package:bookly_app/Features/home/presenation/viewmodel/cubit/feature_books_cubit.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/texterrormessage.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class listviewbody extends StatelessWidget {
  const listviewbody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeatureBooksCubit, FeatureBooksState>(
      builder: (context, state) {
        if (state is FeatureBookssuccess) {
          return ListView.builder(
            itemCount: state.books.length,
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(6),
                child: GestureDetector(
                  onTap: () {
                    context.push('/bookdetails', extra: state.books[index]);
                  },
                  child: containerimage(
                    urlimage:
                        state.books[index].volumeInfo.imageLinks.thumbnail,
                  ),
                ),
              );
            },
          );
        } else if (state is FeatureBooksfail) {
          return Center(
            child: Texterrormessage(errormaeeage: state.errorMessage),
          );
        } else {
          return Shimmer.fromColors(
            baseColor: Colors.grey[700]!,
            highlightColor: Colors.grey[600]!,
            child: ListView.builder(
              itemCount: 40,
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(6),
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.3,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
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

class containerimage extends StatelessWidget {
  const containerimage({super.key, required this.urlimage});
  final String urlimage;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.3,
      child: AspectRatio(
        aspectRatio: 2.65 / 4,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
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
