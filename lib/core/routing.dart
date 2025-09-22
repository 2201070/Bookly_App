import 'package:bookly_app/Features/Splash/presentation/views/SplashView.dart';
import 'package:bookly_app/Features/data/model/book_model/book_model.dart';
import 'package:bookly_app/Features/data/model/repo/homerepocode.dart';
import 'package:bookly_app/Features/home/presenation/viewmodel/cubit/similarbook_cubit.dart';
import 'package:bookly_app/Features/home/presenation/views/Homeview.dart';
import 'package:bookly_app/Features/home/presenation/views/bookdetails.dart';
import 'package:bookly_app/Features/search/presentation/views/Searchpage.dart';
import 'package:bookly_app/core/dependencey.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class routing {
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => SplashView()),
      GoRoute(path: '/homeview', builder: (context, state) => Homeview()),
      GoRoute(
        path: '/bookdetails',
        builder: (context, state) => BlocProvider(
          create: (context) => SimilarbookCubit(getit.get<homerepocode>()),
          child: bookdetails(books: state.extra as BookModel),
        ),
      ),
      GoRoute(path: '/Searchpage', builder: (context, state) => Searchpage()),
    ],
  );
}
