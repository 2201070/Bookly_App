import 'package:bookly_app/Features/data/model/repo/homerepocode.dart';
import 'package:bookly_app/Features/home/presenation/viewmodel/cubit/searchbooks_cubit.dart';
import 'package:bookly_app/Features/search/presentation/views/widget/search.dart';
import 'package:bookly_app/Features/search/presentation/views/widget/searchlistview.dart';
import 'package:bookly_app/core/dependencey.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Searchpage extends StatelessWidget {
  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchbooksCubit(getit.get<homerepocode>()),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(13),
          child: Column(
            children: [
              SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.only(top: 41, bottom: 20),
                child: Search(),
              ),
              Expanded(child: searchlistview()),
            ],
          ),
        ),
      ),
    );
  }
}
