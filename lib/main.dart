import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'core/database/hive_config.dart';
import 'data/datasources/book_remote_datasource.dart';
import 'data/datasources/book_local_datasource.dart';
import 'data/repositories/book_repository_impl.dart';
import 'presentation/bloc/bloc.dart';
import 'presentation/pages/book_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await HiveConfig.init();

  final remoteDataSource = BookRemoteDataSourceImpl(
    firestore: FirebaseFirestore.instance,
  );

  final box = await HiveConfig.openBookBox();
  final localDataSource = BookLocalDataSourceImpl(box: box);

  final connectionChecker = InternetConnectionChecker();

  final repository = BookRepositoryImpl(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
    connectionChecker: connectionChecker,
  );

  runApp(MyApp(
    repository: repository,
    connectionChecker: connectionChecker,
  ));
}

class MyApp extends StatelessWidget {
  final BookRepository repository;
  final InternetConnectionChecker connectionChecker;

  const MyApp({
    super.key,
    required this.repository,
    required this.connectionChecker,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<BookRepository>(
          create: (_) => repository,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<BookBloc>(
            create: (context) => BookBloc(
              repository: context.read<BookRepository>(),
              connectionChecker: connectionChecker,
            )..add(const LoadBooks()),
          ),
        ],
        child: MaterialApp(
          title: 'Book App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          home: const BookListPage(),
        ),
      ),
    );
  }
}
