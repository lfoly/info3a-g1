import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'filme.dart';
import 'package:http/http.dart' as http;


class TelaPrincipal extends StatefulWidget {
  const new({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  List<Filme> filmes = [];

  Future<void> obterFilmes() async {
    const apiKey = '6730f8a16bb253a80310a24d39db76bc'; //substituir pela sua

  final url = Uri.parse(
    'https://api.themoviedb.org/3/movie/upcoming?api_key=$apiKey');
    final response = await http.get(url);
    final jsonData = json.decode(response.body);

    List<Filme> upcomingMovies = [];
    for (var item in jsonData['results']) {
      upcomingMovies.add(Filme.fromJson(item));
    }

    setState(() {
      filmes = upcomingMovies;
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}