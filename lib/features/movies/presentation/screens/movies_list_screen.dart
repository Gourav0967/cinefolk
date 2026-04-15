import 'package:cinefolk/features/movies/presentation/providers/movies_provider.dart';
import 'package:cinefolk/features/movies/presentation/screens/movie_details_screen.dart';
import 'package:cinefolk/features/movies/presentation/widgets/movie_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class MoviesListScreen extends ConsumerStatefulWidget {
  final int userId;
  const MoviesListScreen({super.key, required this.userId});

  @override
  ConsumerState<MoviesListScreen> createState() => _MoviesListScreenState();
}

class _MoviesListScreenState extends ConsumerState<MoviesListScreen> {
  final scrollController = ScrollController();
  @override
  void initState(){
    super.initState();
    Future.microtask((){
      ref.read(fetchMoviesProvider)();
    });
     scrollController.addListener((){
      if(scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 100){
          ref.read(fetchMoviesProvider)();
        }
    });
  }
  @override
  Widget build(BuildContext context) {
    final watchMovies = ref.read(watchMoviesProvider);
    return Scaffold(
      body: Center(
        child: StreamBuilder(stream: watchMovies(), builder: (context,snapshot){
          if(snapshot.hasError){ return const Center(child: Text('Some Error Occured'),);}
          if(snapshot.data == null || snapshot.data!.isEmpty){
            return Text("Movies Not found");
          }
          final movies = snapshot.data??[];
          return ListView.builder(
            controller: scrollController,
            itemCount: movies.length,
            itemBuilder: (context,index){
            final movie = movies[index];
            return InkWell(
              onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=> MovieDetailsScreen(movieId: movie.id)));
              },
              child: MovieListTile(title: movie.title, overview: movie.overview, rating: movie.voteAverage, posterPath: movie.posterPath,movieId: movie.id,userId: widget.userId,));
          });
        }),
      ),
    );
  }
}