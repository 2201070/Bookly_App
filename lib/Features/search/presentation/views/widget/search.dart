import 'package:bookly_app/Features/home/presenation/viewmodel/cubit/searchbooks_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: TextField(
        onChanged: (query) {
          context.read<SearchbooksCubit>().searchBooks(query: query);
        },
        decoration: InputDecoration(
          hintText: "Search",
          enabled: true,
          suffixIcon: Icon(Icons.search, size: 27),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
