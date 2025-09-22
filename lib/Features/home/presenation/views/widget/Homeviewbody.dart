import 'package:bookly_app/Features/home/presenation/views/widget/appbar.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/listviewbody1.dart';
import 'package:bookly_app/Features/home/presenation/views/widget/listviewbody2.dart';
import 'package:bookly_app/core/style.dart';
import 'package:flutter/material.dart';

class Homeviewbody extends StatelessWidget {
  const Homeviewbody({super.key});
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 17),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: appbar(),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.28,
                child: listviewbody(),
              ),
              SizedBox(height: 35),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: Text("Newset Seller", style: style.sizetext18),
              ),
              SizedBox(height: 7),
            ],
          ),
        ),
        SliverFillRemaining(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 17),
            child: listviewbody2(),
          ),
        ),
      ],
    );
  }
}
