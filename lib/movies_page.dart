import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String apiKey = 'fa601c4be6cd5e7be77332e5f945dbb9';
const String imageBase = 'https://image.tmdb.org/t/p/w500';

class Movie {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
  });

  factory Movie.fromJson(Map<String, dynamic> json) => Movie(
        id: json['id'],
        title: json['title'] ?? '',
        overview: json['overview'] ?? '',
        posterPath: json['poster_path'],
      );
}

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  List<Movie> _movies = [];
  Movie? _selected;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchMovies();
  }

  Future<void> _fetchMovies() async {
    try {
      final url = Uri.parse(
          'https://api.themoviedb.org/3/movie/now_playing?api_key=$apiKey&language=fr-FR&page=1');
      final res = await http.get(url);

      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        final list = (data['results'] as List)
            .map((e) => Movie.fromJson(e))
            .toList();
        setState(() {
          _movies = list;
          _selected = list.isNotEmpty ? list.first : null;
          _loading = false;
        });
      } else {
        setState(() {
          _error = 'Erreur ${res.statusCode}';
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Pas de connexion';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null) return Center(child: Text(_error!));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Dropdown with movie titles
        DropdownButton<Movie>(
          isExpanded: true,
          value: _selected,
          menuMaxHeight: 500,
          items: _movies
              .map((m) => DropdownMenuItem(
                    value: m,
                    child: Text(m.title,
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.bold)),
                  ))
              .toList(),
          onChanged: (m) => setState(() => _selected = m),
        ),
        const SizedBox(height: 16),

        // Movie card
        if (_selected != null)
          Card(
            clipBehavior: Clip.antiAlias,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_selected!.posterPath != null)
                  Image.network(
                    '$imageBase${_selected!.posterPath}',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_selected!.title,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(
                        _selected!.overview,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}