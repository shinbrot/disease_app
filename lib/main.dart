import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'screens/home_screen.dart';
import 'blocs/kategori/kategori_bloc.dart';
import 'blocs/penyakit/penyakit_bloc.dart';
import 'services/api_service.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ApiService apiService = ApiService();

  MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<KategoriBloc>(
          create: (context) => KategoriBloc(apiService: apiService),
        ),
        BlocProvider<PenyakitBloc>(
          create: (context) => PenyakitBloc(apiService: apiService),
        ),
      ],
      child: MaterialApp(
        title: 'Sistem Informasi Penyakit',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}