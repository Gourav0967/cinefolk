import 'package:cinefolk/database/app_database.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/movies_table.dart';
import 'package:cinefolk/features/movies/data/models/movie_details_model.dart';
import 'package:cinefolk/features/movies/domain/entities/movie_details_entity.dart';
import 'package:drift/drift.dart';

part 'movie_details_dao.g.dart';

@DriftAccessor(tables: [Movies])
class MovieDetailsDao extends DatabaseAccessor<AppDatabase>
    with _$MovieDetailsDaoMixin {
  MovieDetailsDao(super.db);

  Future<void> insertOrUpdateMovieDetails(
    MovieDetailsModel movieDetails,
  ) async {
    await batch((batch) {
      batch.insert(
        db.movieDetailsTable,
        MovieDetailsTableCompanion(
          id: Value(movieDetails.id),
          title: Value(movieDetails.title),
          overview: Value(movieDetails.overview),
          posterPath: Value(movieDetails.posterPath),
          voteAverage: Value(movieDetails.voteAverage),
          runtime: Value(movieDetails.runtime),
          releaseDate: Value(movieDetails.releaseDate),
          tagline: Value(movieDetails.tagline),
        ),
        mode: InsertMode.insertOrReplace,
      );

      for (var genre in movieDetails.genres) {
        batch.insert(
          db.genresTable,
          GenresTableCompanion.insert(id: Value(genre.id), name: genre.name),
          mode: InsertMode.insertOrIgnore,
        );

        batch.insert(
          db.movieGenresTable,
          MovieGenresTableCompanion.insert(
            movieId: movieDetails.id,
            genreId: genre.id,
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }

      for (var company in movieDetails.productionCompanies) {
        batch.insert(
          db.productionCompaniesTable,
          ProductionCompaniesTableCompanion.insert(
            id: Value(company.id),
            name: company.name,
          ),
          mode: InsertMode.insertOrIgnore,
        );

        batch.insert(
          db.movieCompaniesTable,
          MovieCompaniesTableCompanion.insert(
            movieId: movieDetails.id,
            companyId: company.id,
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
      for (var lang in movieDetails.spokenLanguages) {
        batch.insert(
          db.spokenLanguagesTable,
          SpokenLanguagesTableCompanion.insert(
            isoCode: lang.isoCode,
            name: lang.name,
            englishName: lang.englishName,
          ),
          mode: InsertMode.insertOrIgnore,
        );

        batch.insert(
          db.movieLanguagesTable,
          MovieLanguagesTableCompanion.insert(
            movieId: movieDetails.id,
            languageCode: lang.isoCode,
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
    });
  }

  Future<MovieDetailsEntity?> getMovieDetails(int movieId) async {
    final movie = await (select(
      db.movieDetailsTable,
    )..where((tbl) => tbl.id.equals(movieId))).getSingleOrNull();

    if (movie == null) return null;

    final genreRows = await (select(db.movieGenresTable).join([
      innerJoin(
        db.genresTable,
        db.genresTable.id.equalsExp(db.movieGenresTable.genreId),
      ),
    ])..where(db.movieGenresTable.movieId.equals(movieId))).get();

    final genres = genreRows.map((row) {
      final genre = row.readTable(db.genresTable);
      return GenreEntity(id: genre.id, name: genre.name);
    }).toList();

    final companiesRows = await (select(db.movieCompaniesTable).join([
      innerJoin(
        db.productionCompaniesTable,
        db.productionCompaniesTable.id.equalsExp(
          db.movieCompaniesTable.companyId,
        ),
      ),
    ])..where(db.movieCompaniesTable.movieId.equals(movieId))).get();

    final productionCompanies = companiesRows.map((row) {
      final company = row.readTable(db.productionCompaniesTable);
      return ProductionCompanyEntity(
        id: company.id,
        name: company.name,
        logoPath: company.logoPath,
      );
    }).toList();
    final languagesRows = await (select(db.movieLanguagesTable).join([
      innerJoin(
        db.spokenLanguagesTable,
        db.spokenLanguagesTable.isoCode.equalsExp(
          db.movieLanguagesTable.languageCode,
        ),
      ),
    ])..where(db.movieLanguagesTable.movieId.equals(movieId))).get();

    final spokenLanges = languagesRows.map((row) {
      final language = row.readTable(db.spokenLanguagesTable);
      return SpokenLanguageEntity(
        isoCode: language.isoCode,
        name: language.name,
        englishName: language.englishName,
      );
    }).toList();
    return MovieDetailsEntity(
      id: movie.id,
      title: movie.title,
      overview: movie.overview,
      posterPath: movie.posterPath,
      voteAverage: movie.voteAverage,
      runtime: movie.runtime,
      releaseDate: movie.releaseDate,
      tagline: movie.tagline,
      genres: genres,
      productionCompanies: productionCompanies,
      spokenLanguages: spokenLanges
    );
  }
}
