import 'package:bookly_app/Features/data/model/repo/homerepocode.dart';
import 'package:bookly_app/Features/home/presenation/viewmodel/cubit/feature_books_cubit.dart';
import 'package:bookly_app/Features/home/presenation/viewmodel/cubit/newsseller_cubit.dart';
import 'package:bookly_app/const.dart';
import 'package:bookly_app/core/dependencey.dart';
import 'package:bookly_app/core/routing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setup();
  runApp(const BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              FeatureBooksCubit(getit.get<homerepocode>())
                ..getdatafeaturebook(),
        ),
        BlocProvider(
          create: (context) =>
              NewssellerCubit(getit.get<homerepocode>())..getdataNewsseller(),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: routing.router,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: primecolor,
          textTheme: GoogleFonts.montserratTextTheme(
            ThemeData.dark().textTheme,
          ),
        ),
      ),
    );
  }
}
