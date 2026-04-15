// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _firstNameMeta =
      const VerificationMeta('firstName');
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
      'first_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lastNameMeta =
      const VerificationMeta('lastName');
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
      'last_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _avatarUrlMeta =
      const VerificationMeta('avatarUrl');
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
      'avatar_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _avatarPathMeta =
      const VerificationMeta('avatarPath');
  @override
  late final GeneratedColumn<String> avatarPath = GeneratedColumn<String>(
      'avatar_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _jobMeta = const VerificationMeta('job');
  @override
  late final GeneratedColumn<String> job = GeneratedColumn<String>(
      'job', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isSyncedMeta =
      const VerificationMeta('isSynced');
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
      'is_synced', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_synced" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, firstName, lastName, avatarUrl, avatarPath, job, isSynced];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(Insertable<User> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('first_name')) {
      context.handle(_firstNameMeta,
          firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta));
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(_lastNameMeta,
          lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta));
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('avatar_url')) {
      context.handle(_avatarUrlMeta,
          avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta));
    }
    if (data.containsKey('avatar_path')) {
      context.handle(
          _avatarPathMeta,
          avatarPath.isAcceptableOrUnknown(
              data['avatar_path']!, _avatarPathMeta));
    }
    if (data.containsKey('job')) {
      context.handle(
          _jobMeta, job.isAcceptableOrUnknown(data['job']!, _jobMeta));
    }
    if (data.containsKey('is_synced')) {
      context.handle(_isSyncedMeta,
          isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      firstName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}first_name'])!,
      lastName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_name'])!,
      avatarUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}avatar_url']),
      avatarPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}avatar_path']),
      job: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}job']),
      isSynced: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_synced'])!,
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final int id;
  final String firstName;
  final String lastName;
  final String? avatarUrl;
  final String? avatarPath;
  final String? job;
  final bool isSynced;
  const User(
      {required this.id,
      required this.firstName,
      required this.lastName,
      this.avatarUrl,
      this.avatarPath,
      this.job,
      required this.isSynced});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['first_name'] = Variable<String>(firstName);
    map['last_name'] = Variable<String>(lastName);
    if (!nullToAbsent || avatarUrl != null) {
      map['avatar_url'] = Variable<String>(avatarUrl);
    }
    if (!nullToAbsent || avatarPath != null) {
      map['avatar_path'] = Variable<String>(avatarPath);
    }
    if (!nullToAbsent || job != null) {
      map['job'] = Variable<String>(job);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      firstName: Value(firstName),
      lastName: Value(lastName),
      avatarUrl: avatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarUrl),
      avatarPath: avatarPath == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarPath),
      job: job == null && nullToAbsent ? const Value.absent() : Value(job),
      isSynced: Value(isSynced),
    );
  }

  factory User.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<int>(json['id']),
      firstName: serializer.fromJson<String>(json['firstName']),
      lastName: serializer.fromJson<String>(json['lastName']),
      avatarUrl: serializer.fromJson<String?>(json['avatarUrl']),
      avatarPath: serializer.fromJson<String?>(json['avatarPath']),
      job: serializer.fromJson<String?>(json['job']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'firstName': serializer.toJson<String>(firstName),
      'lastName': serializer.toJson<String>(lastName),
      'avatarUrl': serializer.toJson<String?>(avatarUrl),
      'avatarPath': serializer.toJson<String?>(avatarPath),
      'job': serializer.toJson<String?>(job),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  User copyWith(
          {int? id,
          String? firstName,
          String? lastName,
          Value<String?> avatarUrl = const Value.absent(),
          Value<String?> avatarPath = const Value.absent(),
          Value<String?> job = const Value.absent(),
          bool? isSynced}) =>
      User(
        id: id ?? this.id,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        avatarUrl: avatarUrl.present ? avatarUrl.value : this.avatarUrl,
        avatarPath: avatarPath.present ? avatarPath.value : this.avatarPath,
        job: job.present ? job.value : this.job,
        isSynced: isSynced ?? this.isSynced,
      );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      avatarPath:
          data.avatarPath.present ? data.avatarPath.value : this.avatarPath,
      job: data.job.present ? data.job.value : this.job,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('job: $job, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, firstName, lastName, avatarUrl, avatarPath, job, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.avatarUrl == this.avatarUrl &&
          other.avatarPath == this.avatarPath &&
          other.job == this.job &&
          other.isSynced == this.isSynced);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<int> id;
  final Value<String> firstName;
  final Value<String> lastName;
  final Value<String?> avatarUrl;
  final Value<String?> avatarPath;
  final Value<String?> job;
  final Value<bool> isSynced;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.avatarPath = const Value.absent(),
    this.job = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  UsersCompanion.insert({
    this.id = const Value.absent(),
    required String firstName,
    required String lastName,
    this.avatarUrl = const Value.absent(),
    this.avatarPath = const Value.absent(),
    this.job = const Value.absent(),
    this.isSynced = const Value.absent(),
  })  : firstName = Value(firstName),
        lastName = Value(lastName);
  static Insertable<User> custom({
    Expression<int>? id,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<String>? avatarUrl,
    Expression<String>? avatarPath,
    Expression<String>? job,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (avatarPath != null) 'avatar_path': avatarPath,
      if (job != null) 'job': job,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  UsersCompanion copyWith(
      {Value<int>? id,
      Value<String>? firstName,
      Value<String>? lastName,
      Value<String?>? avatarUrl,
      Value<String?>? avatarPath,
      Value<String?>? job,
      Value<bool>? isSynced}) {
    return UsersCompanion(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      avatarPath: avatarPath ?? this.avatarPath,
      job: job ?? this.job,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (avatarPath.present) {
      map['avatar_path'] = Variable<String>(avatarPath.value);
    }
    if (job.present) {
      map['job'] = Variable<String>(job.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('job: $job, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $MoviesTable extends Movies with TableInfo<$MoviesTable, Movy> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoviesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _overviewMeta =
      const VerificationMeta('overview');
  @override
  late final GeneratedColumn<String> overview = GeneratedColumn<String>(
      'overview', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _posterPathMeta =
      const VerificationMeta('posterPath');
  @override
  late final GeneratedColumn<String> posterPath = GeneratedColumn<String>(
      'poster_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _backdropPathMeta =
      const VerificationMeta('backdropPath');
  @override
  late final GeneratedColumn<String> backdropPath = GeneratedColumn<String>(
      'backdrop_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _releaseDateMeta =
      const VerificationMeta('releaseDate');
  @override
  late final GeneratedColumn<String> releaseDate = GeneratedColumn<String>(
      'release_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _voteAverageMeta =
      const VerificationMeta('voteAverage');
  @override
  late final GeneratedColumn<double> voteAverage = GeneratedColumn<double>(
      'vote_average', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _popularityMeta =
      const VerificationMeta('popularity');
  @override
  late final GeneratedColumn<double> popularity = GeneratedColumn<double>(
      'popularity', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _isFavoriteMeta =
      const VerificationMeta('isFavorite');
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
      'is_favorite', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_favorite" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        overview,
        posterPath,
        backdropPath,
        releaseDate,
        voteAverage,
        popularity,
        isFavorite
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movies';
  @override
  VerificationContext validateIntegrity(Insertable<Movy> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('overview')) {
      context.handle(_overviewMeta,
          overview.isAcceptableOrUnknown(data['overview']!, _overviewMeta));
    }
    if (data.containsKey('poster_path')) {
      context.handle(
          _posterPathMeta,
          posterPath.isAcceptableOrUnknown(
              data['poster_path']!, _posterPathMeta));
    }
    if (data.containsKey('backdrop_path')) {
      context.handle(
          _backdropPathMeta,
          backdropPath.isAcceptableOrUnknown(
              data['backdrop_path']!, _backdropPathMeta));
    }
    if (data.containsKey('release_date')) {
      context.handle(
          _releaseDateMeta,
          releaseDate.isAcceptableOrUnknown(
              data['release_date']!, _releaseDateMeta));
    }
    if (data.containsKey('vote_average')) {
      context.handle(
          _voteAverageMeta,
          voteAverage.isAcceptableOrUnknown(
              data['vote_average']!, _voteAverageMeta));
    }
    if (data.containsKey('popularity')) {
      context.handle(
          _popularityMeta,
          popularity.isAcceptableOrUnknown(
              data['popularity']!, _popularityMeta));
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
          _isFavoriteMeta,
          isFavorite.isAcceptableOrUnknown(
              data['is_favorite']!, _isFavoriteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Movy map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Movy(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      overview: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}overview']),
      posterPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}poster_path']),
      backdropPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}backdrop_path']),
      releaseDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}release_date']),
      voteAverage: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}vote_average']),
      popularity: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}popularity']),
      isFavorite: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_favorite'])!,
    );
  }

  @override
  $MoviesTable createAlias(String alias) {
    return $MoviesTable(attachedDatabase, alias);
  }
}

class Movy extends DataClass implements Insertable<Movy> {
  final int id;
  final String title;
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final String? releaseDate;
  final double? voteAverage;
  final double? popularity;
  final bool isFavorite;
  const Movy(
      {required this.id,
      required this.title,
      this.overview,
      this.posterPath,
      this.backdropPath,
      this.releaseDate,
      this.voteAverage,
      this.popularity,
      required this.isFavorite});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || overview != null) {
      map['overview'] = Variable<String>(overview);
    }
    if (!nullToAbsent || posterPath != null) {
      map['poster_path'] = Variable<String>(posterPath);
    }
    if (!nullToAbsent || backdropPath != null) {
      map['backdrop_path'] = Variable<String>(backdropPath);
    }
    if (!nullToAbsent || releaseDate != null) {
      map['release_date'] = Variable<String>(releaseDate);
    }
    if (!nullToAbsent || voteAverage != null) {
      map['vote_average'] = Variable<double>(voteAverage);
    }
    if (!nullToAbsent || popularity != null) {
      map['popularity'] = Variable<double>(popularity);
    }
    map['is_favorite'] = Variable<bool>(isFavorite);
    return map;
  }

  MoviesCompanion toCompanion(bool nullToAbsent) {
    return MoviesCompanion(
      id: Value(id),
      title: Value(title),
      overview: overview == null && nullToAbsent
          ? const Value.absent()
          : Value(overview),
      posterPath: posterPath == null && nullToAbsent
          ? const Value.absent()
          : Value(posterPath),
      backdropPath: backdropPath == null && nullToAbsent
          ? const Value.absent()
          : Value(backdropPath),
      releaseDate: releaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(releaseDate),
      voteAverage: voteAverage == null && nullToAbsent
          ? const Value.absent()
          : Value(voteAverage),
      popularity: popularity == null && nullToAbsent
          ? const Value.absent()
          : Value(popularity),
      isFavorite: Value(isFavorite),
    );
  }

  factory Movy.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Movy(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      overview: serializer.fromJson<String?>(json['overview']),
      posterPath: serializer.fromJson<String?>(json['posterPath']),
      backdropPath: serializer.fromJson<String?>(json['backdropPath']),
      releaseDate: serializer.fromJson<String?>(json['releaseDate']),
      voteAverage: serializer.fromJson<double?>(json['voteAverage']),
      popularity: serializer.fromJson<double?>(json['popularity']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'overview': serializer.toJson<String?>(overview),
      'posterPath': serializer.toJson<String?>(posterPath),
      'backdropPath': serializer.toJson<String?>(backdropPath),
      'releaseDate': serializer.toJson<String?>(releaseDate),
      'voteAverage': serializer.toJson<double?>(voteAverage),
      'popularity': serializer.toJson<double?>(popularity),
      'isFavorite': serializer.toJson<bool>(isFavorite),
    };
  }

  Movy copyWith(
          {int? id,
          String? title,
          Value<String?> overview = const Value.absent(),
          Value<String?> posterPath = const Value.absent(),
          Value<String?> backdropPath = const Value.absent(),
          Value<String?> releaseDate = const Value.absent(),
          Value<double?> voteAverage = const Value.absent(),
          Value<double?> popularity = const Value.absent(),
          bool? isFavorite}) =>
      Movy(
        id: id ?? this.id,
        title: title ?? this.title,
        overview: overview.present ? overview.value : this.overview,
        posterPath: posterPath.present ? posterPath.value : this.posterPath,
        backdropPath:
            backdropPath.present ? backdropPath.value : this.backdropPath,
        releaseDate: releaseDate.present ? releaseDate.value : this.releaseDate,
        voteAverage: voteAverage.present ? voteAverage.value : this.voteAverage,
        popularity: popularity.present ? popularity.value : this.popularity,
        isFavorite: isFavorite ?? this.isFavorite,
      );
  Movy copyWithCompanion(MoviesCompanion data) {
    return Movy(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      overview: data.overview.present ? data.overview.value : this.overview,
      posterPath:
          data.posterPath.present ? data.posterPath.value : this.posterPath,
      backdropPath: data.backdropPath.present
          ? data.backdropPath.value
          : this.backdropPath,
      releaseDate:
          data.releaseDate.present ? data.releaseDate.value : this.releaseDate,
      voteAverage:
          data.voteAverage.present ? data.voteAverage.value : this.voteAverage,
      popularity:
          data.popularity.present ? data.popularity.value : this.popularity,
      isFavorite:
          data.isFavorite.present ? data.isFavorite.value : this.isFavorite,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Movy(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('overview: $overview, ')
          ..write('posterPath: $posterPath, ')
          ..write('backdropPath: $backdropPath, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('voteAverage: $voteAverage, ')
          ..write('popularity: $popularity, ')
          ..write('isFavorite: $isFavorite')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, overview, posterPath, backdropPath,
      releaseDate, voteAverage, popularity, isFavorite);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Movy &&
          other.id == this.id &&
          other.title == this.title &&
          other.overview == this.overview &&
          other.posterPath == this.posterPath &&
          other.backdropPath == this.backdropPath &&
          other.releaseDate == this.releaseDate &&
          other.voteAverage == this.voteAverage &&
          other.popularity == this.popularity &&
          other.isFavorite == this.isFavorite);
}

class MoviesCompanion extends UpdateCompanion<Movy> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> overview;
  final Value<String?> posterPath;
  final Value<String?> backdropPath;
  final Value<String?> releaseDate;
  final Value<double?> voteAverage;
  final Value<double?> popularity;
  final Value<bool> isFavorite;
  const MoviesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.overview = const Value.absent(),
    this.posterPath = const Value.absent(),
    this.backdropPath = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.voteAverage = const Value.absent(),
    this.popularity = const Value.absent(),
    this.isFavorite = const Value.absent(),
  });
  MoviesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.overview = const Value.absent(),
    this.posterPath = const Value.absent(),
    this.backdropPath = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.voteAverage = const Value.absent(),
    this.popularity = const Value.absent(),
    this.isFavorite = const Value.absent(),
  }) : title = Value(title);
  static Insertable<Movy> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? overview,
    Expression<String>? posterPath,
    Expression<String>? backdropPath,
    Expression<String>? releaseDate,
    Expression<double>? voteAverage,
    Expression<double>? popularity,
    Expression<bool>? isFavorite,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (overview != null) 'overview': overview,
      if (posterPath != null) 'poster_path': posterPath,
      if (backdropPath != null) 'backdrop_path': backdropPath,
      if (releaseDate != null) 'release_date': releaseDate,
      if (voteAverage != null) 'vote_average': voteAverage,
      if (popularity != null) 'popularity': popularity,
      if (isFavorite != null) 'is_favorite': isFavorite,
    });
  }

  MoviesCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<String?>? overview,
      Value<String?>? posterPath,
      Value<String?>? backdropPath,
      Value<String?>? releaseDate,
      Value<double?>? voteAverage,
      Value<double?>? popularity,
      Value<bool>? isFavorite}) {
    return MoviesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      overview: overview ?? this.overview,
      posterPath: posterPath ?? this.posterPath,
      backdropPath: backdropPath ?? this.backdropPath,
      releaseDate: releaseDate ?? this.releaseDate,
      voteAverage: voteAverage ?? this.voteAverage,
      popularity: popularity ?? this.popularity,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (overview.present) {
      map['overview'] = Variable<String>(overview.value);
    }
    if (posterPath.present) {
      map['poster_path'] = Variable<String>(posterPath.value);
    }
    if (backdropPath.present) {
      map['backdrop_path'] = Variable<String>(backdropPath.value);
    }
    if (releaseDate.present) {
      map['release_date'] = Variable<String>(releaseDate.value);
    }
    if (voteAverage.present) {
      map['vote_average'] = Variable<double>(voteAverage.value);
    }
    if (popularity.present) {
      map['popularity'] = Variable<double>(popularity.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoviesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('overview: $overview, ')
          ..write('posterPath: $posterPath, ')
          ..write('backdropPath: $backdropPath, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('voteAverage: $voteAverage, ')
          ..write('popularity: $popularity, ')
          ..write('isFavorite: $isFavorite')
          ..write(')'))
        .toString();
  }
}

class $MovieDetailsTableTable extends MovieDetailsTable
    with TableInfo<$MovieDetailsTableTable, MovieDetailsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovieDetailsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _overviewMeta =
      const VerificationMeta('overview');
  @override
  late final GeneratedColumn<String> overview = GeneratedColumn<String>(
      'overview', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _posterPathMeta =
      const VerificationMeta('posterPath');
  @override
  late final GeneratedColumn<String> posterPath = GeneratedColumn<String>(
      'poster_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _voteAverageMeta =
      const VerificationMeta('voteAverage');
  @override
  late final GeneratedColumn<double> voteAverage = GeneratedColumn<double>(
      'vote_average', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _runtimeMeta =
      const VerificationMeta('runtime');
  @override
  late final GeneratedColumn<int> runtime = GeneratedColumn<int>(
      'runtime', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _releaseDateMeta =
      const VerificationMeta('releaseDate');
  @override
  late final GeneratedColumn<String> releaseDate = GeneratedColumn<String>(
      'release_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _taglineMeta =
      const VerificationMeta('tagline');
  @override
  late final GeneratedColumn<String> tagline = GeneratedColumn<String>(
      'tagline', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        overview,
        posterPath,
        voteAverage,
        runtime,
        releaseDate,
        tagline
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movie_details_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<MovieDetailsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('overview')) {
      context.handle(_overviewMeta,
          overview.isAcceptableOrUnknown(data['overview']!, _overviewMeta));
    } else if (isInserting) {
      context.missing(_overviewMeta);
    }
    if (data.containsKey('poster_path')) {
      context.handle(
          _posterPathMeta,
          posterPath.isAcceptableOrUnknown(
              data['poster_path']!, _posterPathMeta));
    }
    if (data.containsKey('vote_average')) {
      context.handle(
          _voteAverageMeta,
          voteAverage.isAcceptableOrUnknown(
              data['vote_average']!, _voteAverageMeta));
    } else if (isInserting) {
      context.missing(_voteAverageMeta);
    }
    if (data.containsKey('runtime')) {
      context.handle(_runtimeMeta,
          runtime.isAcceptableOrUnknown(data['runtime']!, _runtimeMeta));
    }
    if (data.containsKey('release_date')) {
      context.handle(
          _releaseDateMeta,
          releaseDate.isAcceptableOrUnknown(
              data['release_date']!, _releaseDateMeta));
    }
    if (data.containsKey('tagline')) {
      context.handle(_taglineMeta,
          tagline.isAcceptableOrUnknown(data['tagline']!, _taglineMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MovieDetailsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovieDetailsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      overview: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}overview'])!,
      posterPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}poster_path']),
      voteAverage: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}vote_average'])!,
      runtime: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}runtime']),
      releaseDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}release_date']),
      tagline: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tagline']),
    );
  }

  @override
  $MovieDetailsTableTable createAlias(String alias) {
    return $MovieDetailsTableTable(attachedDatabase, alias);
  }
}

class MovieDetailsTableData extends DataClass
    implements Insertable<MovieDetailsTableData> {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final double voteAverage;
  final int? runtime;
  final String? releaseDate;
  final String? tagline;
  const MovieDetailsTableData(
      {required this.id,
      required this.title,
      required this.overview,
      this.posterPath,
      required this.voteAverage,
      this.runtime,
      this.releaseDate,
      this.tagline});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['overview'] = Variable<String>(overview);
    if (!nullToAbsent || posterPath != null) {
      map['poster_path'] = Variable<String>(posterPath);
    }
    map['vote_average'] = Variable<double>(voteAverage);
    if (!nullToAbsent || runtime != null) {
      map['runtime'] = Variable<int>(runtime);
    }
    if (!nullToAbsent || releaseDate != null) {
      map['release_date'] = Variable<String>(releaseDate);
    }
    if (!nullToAbsent || tagline != null) {
      map['tagline'] = Variable<String>(tagline);
    }
    return map;
  }

  MovieDetailsTableCompanion toCompanion(bool nullToAbsent) {
    return MovieDetailsTableCompanion(
      id: Value(id),
      title: Value(title),
      overview: Value(overview),
      posterPath: posterPath == null && nullToAbsent
          ? const Value.absent()
          : Value(posterPath),
      voteAverage: Value(voteAverage),
      runtime: runtime == null && nullToAbsent
          ? const Value.absent()
          : Value(runtime),
      releaseDate: releaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(releaseDate),
      tagline: tagline == null && nullToAbsent
          ? const Value.absent()
          : Value(tagline),
    );
  }

  factory MovieDetailsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovieDetailsTableData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      overview: serializer.fromJson<String>(json['overview']),
      posterPath: serializer.fromJson<String?>(json['posterPath']),
      voteAverage: serializer.fromJson<double>(json['voteAverage']),
      runtime: serializer.fromJson<int?>(json['runtime']),
      releaseDate: serializer.fromJson<String?>(json['releaseDate']),
      tagline: serializer.fromJson<String?>(json['tagline']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'overview': serializer.toJson<String>(overview),
      'posterPath': serializer.toJson<String?>(posterPath),
      'voteAverage': serializer.toJson<double>(voteAverage),
      'runtime': serializer.toJson<int?>(runtime),
      'releaseDate': serializer.toJson<String?>(releaseDate),
      'tagline': serializer.toJson<String?>(tagline),
    };
  }

  MovieDetailsTableData copyWith(
          {int? id,
          String? title,
          String? overview,
          Value<String?> posterPath = const Value.absent(),
          double? voteAverage,
          Value<int?> runtime = const Value.absent(),
          Value<String?> releaseDate = const Value.absent(),
          Value<String?> tagline = const Value.absent()}) =>
      MovieDetailsTableData(
        id: id ?? this.id,
        title: title ?? this.title,
        overview: overview ?? this.overview,
        posterPath: posterPath.present ? posterPath.value : this.posterPath,
        voteAverage: voteAverage ?? this.voteAverage,
        runtime: runtime.present ? runtime.value : this.runtime,
        releaseDate: releaseDate.present ? releaseDate.value : this.releaseDate,
        tagline: tagline.present ? tagline.value : this.tagline,
      );
  MovieDetailsTableData copyWithCompanion(MovieDetailsTableCompanion data) {
    return MovieDetailsTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      overview: data.overview.present ? data.overview.value : this.overview,
      posterPath:
          data.posterPath.present ? data.posterPath.value : this.posterPath,
      voteAverage:
          data.voteAverage.present ? data.voteAverage.value : this.voteAverage,
      runtime: data.runtime.present ? data.runtime.value : this.runtime,
      releaseDate:
          data.releaseDate.present ? data.releaseDate.value : this.releaseDate,
      tagline: data.tagline.present ? data.tagline.value : this.tagline,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovieDetailsTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('overview: $overview, ')
          ..write('posterPath: $posterPath, ')
          ..write('voteAverage: $voteAverage, ')
          ..write('runtime: $runtime, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('tagline: $tagline')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, overview, posterPath, voteAverage,
      runtime, releaseDate, tagline);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovieDetailsTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.overview == this.overview &&
          other.posterPath == this.posterPath &&
          other.voteAverage == this.voteAverage &&
          other.runtime == this.runtime &&
          other.releaseDate == this.releaseDate &&
          other.tagline == this.tagline);
}

class MovieDetailsTableCompanion
    extends UpdateCompanion<MovieDetailsTableData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> overview;
  final Value<String?> posterPath;
  final Value<double> voteAverage;
  final Value<int?> runtime;
  final Value<String?> releaseDate;
  final Value<String?> tagline;
  const MovieDetailsTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.overview = const Value.absent(),
    this.posterPath = const Value.absent(),
    this.voteAverage = const Value.absent(),
    this.runtime = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.tagline = const Value.absent(),
  });
  MovieDetailsTableCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String overview,
    this.posterPath = const Value.absent(),
    required double voteAverage,
    this.runtime = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.tagline = const Value.absent(),
  })  : title = Value(title),
        overview = Value(overview),
        voteAverage = Value(voteAverage);
  static Insertable<MovieDetailsTableData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? overview,
    Expression<String>? posterPath,
    Expression<double>? voteAverage,
    Expression<int>? runtime,
    Expression<String>? releaseDate,
    Expression<String>? tagline,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (overview != null) 'overview': overview,
      if (posterPath != null) 'poster_path': posterPath,
      if (voteAverage != null) 'vote_average': voteAverage,
      if (runtime != null) 'runtime': runtime,
      if (releaseDate != null) 'release_date': releaseDate,
      if (tagline != null) 'tagline': tagline,
    });
  }

  MovieDetailsTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<String>? overview,
      Value<String?>? posterPath,
      Value<double>? voteAverage,
      Value<int?>? runtime,
      Value<String?>? releaseDate,
      Value<String?>? tagline}) {
    return MovieDetailsTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      overview: overview ?? this.overview,
      posterPath: posterPath ?? this.posterPath,
      voteAverage: voteAverage ?? this.voteAverage,
      runtime: runtime ?? this.runtime,
      releaseDate: releaseDate ?? this.releaseDate,
      tagline: tagline ?? this.tagline,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (overview.present) {
      map['overview'] = Variable<String>(overview.value);
    }
    if (posterPath.present) {
      map['poster_path'] = Variable<String>(posterPath.value);
    }
    if (voteAverage.present) {
      map['vote_average'] = Variable<double>(voteAverage.value);
    }
    if (runtime.present) {
      map['runtime'] = Variable<int>(runtime.value);
    }
    if (releaseDate.present) {
      map['release_date'] = Variable<String>(releaseDate.value);
    }
    if (tagline.present) {
      map['tagline'] = Variable<String>(tagline.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovieDetailsTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('overview: $overview, ')
          ..write('posterPath: $posterPath, ')
          ..write('voteAverage: $voteAverage, ')
          ..write('runtime: $runtime, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('tagline: $tagline')
          ..write(')'))
        .toString();
  }
}

class $GenresTableTable extends GenresTable
    with TableInfo<$GenresTableTable, GenresTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GenresTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'genres_table';
  @override
  VerificationContext validateIntegrity(Insertable<GenresTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GenresTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GenresTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $GenresTableTable createAlias(String alias) {
    return $GenresTableTable(attachedDatabase, alias);
  }
}

class GenresTableData extends DataClass implements Insertable<GenresTableData> {
  final int id;
  final String name;
  const GenresTableData({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  GenresTableCompanion toCompanion(bool nullToAbsent) {
    return GenresTableCompanion(
      id: Value(id),
      name: Value(name),
    );
  }

  factory GenresTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GenresTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  GenresTableData copyWith({int? id, String? name}) => GenresTableData(
        id: id ?? this.id,
        name: name ?? this.name,
      );
  GenresTableData copyWithCompanion(GenresTableCompanion data) {
    return GenresTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GenresTableData(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GenresTableData &&
          other.id == this.id &&
          other.name == this.name);
}

class GenresTableCompanion extends UpdateCompanion<GenresTableData> {
  final Value<int> id;
  final Value<String> name;
  const GenresTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  GenresTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<GenresTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  GenresTableCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return GenresTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GenresTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $MovieGenresTableTable extends MovieGenresTable
    with TableInfo<$MovieGenresTableTable, MovieGenresTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovieGenresTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _movieIdMeta =
      const VerificationMeta('movieId');
  @override
  late final GeneratedColumn<int> movieId = GeneratedColumn<int>(
      'movie_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _genreIdMeta =
      const VerificationMeta('genreId');
  @override
  late final GeneratedColumn<int> genreId = GeneratedColumn<int>(
      'genre_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [movieId, genreId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movie_genres_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<MovieGenresTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('movie_id')) {
      context.handle(_movieIdMeta,
          movieId.isAcceptableOrUnknown(data['movie_id']!, _movieIdMeta));
    } else if (isInserting) {
      context.missing(_movieIdMeta);
    }
    if (data.containsKey('genre_id')) {
      context.handle(_genreIdMeta,
          genreId.isAcceptableOrUnknown(data['genre_id']!, _genreIdMeta));
    } else if (isInserting) {
      context.missing(_genreIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {movieId, genreId};
  @override
  MovieGenresTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovieGenresTableData(
      movieId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}movie_id'])!,
      genreId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}genre_id'])!,
    );
  }

  @override
  $MovieGenresTableTable createAlias(String alias) {
    return $MovieGenresTableTable(attachedDatabase, alias);
  }
}

class MovieGenresTableData extends DataClass
    implements Insertable<MovieGenresTableData> {
  final int movieId;
  final int genreId;
  const MovieGenresTableData({required this.movieId, required this.genreId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['movie_id'] = Variable<int>(movieId);
    map['genre_id'] = Variable<int>(genreId);
    return map;
  }

  MovieGenresTableCompanion toCompanion(bool nullToAbsent) {
    return MovieGenresTableCompanion(
      movieId: Value(movieId),
      genreId: Value(genreId),
    );
  }

  factory MovieGenresTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovieGenresTableData(
      movieId: serializer.fromJson<int>(json['movieId']),
      genreId: serializer.fromJson<int>(json['genreId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'movieId': serializer.toJson<int>(movieId),
      'genreId': serializer.toJson<int>(genreId),
    };
  }

  MovieGenresTableData copyWith({int? movieId, int? genreId}) =>
      MovieGenresTableData(
        movieId: movieId ?? this.movieId,
        genreId: genreId ?? this.genreId,
      );
  MovieGenresTableData copyWithCompanion(MovieGenresTableCompanion data) {
    return MovieGenresTableData(
      movieId: data.movieId.present ? data.movieId.value : this.movieId,
      genreId: data.genreId.present ? data.genreId.value : this.genreId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovieGenresTableData(')
          ..write('movieId: $movieId, ')
          ..write('genreId: $genreId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(movieId, genreId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovieGenresTableData &&
          other.movieId == this.movieId &&
          other.genreId == this.genreId);
}

class MovieGenresTableCompanion extends UpdateCompanion<MovieGenresTableData> {
  final Value<int> movieId;
  final Value<int> genreId;
  final Value<int> rowid;
  const MovieGenresTableCompanion({
    this.movieId = const Value.absent(),
    this.genreId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovieGenresTableCompanion.insert({
    required int movieId,
    required int genreId,
    this.rowid = const Value.absent(),
  })  : movieId = Value(movieId),
        genreId = Value(genreId);
  static Insertable<MovieGenresTableData> custom({
    Expression<int>? movieId,
    Expression<int>? genreId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (movieId != null) 'movie_id': movieId,
      if (genreId != null) 'genre_id': genreId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovieGenresTableCompanion copyWith(
      {Value<int>? movieId, Value<int>? genreId, Value<int>? rowid}) {
    return MovieGenresTableCompanion(
      movieId: movieId ?? this.movieId,
      genreId: genreId ?? this.genreId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (movieId.present) {
      map['movie_id'] = Variable<int>(movieId.value);
    }
    if (genreId.present) {
      map['genre_id'] = Variable<int>(genreId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovieGenresTableCompanion(')
          ..write('movieId: $movieId, ')
          ..write('genreId: $genreId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProductionCompaniesTableTable extends ProductionCompaniesTable
    with
        TableInfo<$ProductionCompaniesTableTable,
            ProductionCompaniesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductionCompaniesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _logoPathMeta =
      const VerificationMeta('logoPath');
  @override
  late final GeneratedColumn<String> logoPath = GeneratedColumn<String>(
      'logo_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, name, logoPath];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'production_companies_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<ProductionCompaniesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('logo_path')) {
      context.handle(_logoPathMeta,
          logoPath.isAcceptableOrUnknown(data['logo_path']!, _logoPathMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductionCompaniesTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductionCompaniesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      logoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}logo_path']),
    );
  }

  @override
  $ProductionCompaniesTableTable createAlias(String alias) {
    return $ProductionCompaniesTableTable(attachedDatabase, alias);
  }
}

class ProductionCompaniesTableData extends DataClass
    implements Insertable<ProductionCompaniesTableData> {
  final int id;
  final String name;
  final String? logoPath;
  const ProductionCompaniesTableData(
      {required this.id, required this.name, this.logoPath});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || logoPath != null) {
      map['logo_path'] = Variable<String>(logoPath);
    }
    return map;
  }

  ProductionCompaniesTableCompanion toCompanion(bool nullToAbsent) {
    return ProductionCompaniesTableCompanion(
      id: Value(id),
      name: Value(name),
      logoPath: logoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPath),
    );
  }

  factory ProductionCompaniesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductionCompaniesTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      logoPath: serializer.fromJson<String?>(json['logoPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'logoPath': serializer.toJson<String?>(logoPath),
    };
  }

  ProductionCompaniesTableData copyWith(
          {int? id,
          String? name,
          Value<String?> logoPath = const Value.absent()}) =>
      ProductionCompaniesTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        logoPath: logoPath.present ? logoPath.value : this.logoPath,
      );
  ProductionCompaniesTableData copyWithCompanion(
      ProductionCompaniesTableCompanion data) {
    return ProductionCompaniesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      logoPath: data.logoPath.present ? data.logoPath.value : this.logoPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductionCompaniesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('logoPath: $logoPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, logoPath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductionCompaniesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.logoPath == this.logoPath);
}

class ProductionCompaniesTableCompanion
    extends UpdateCompanion<ProductionCompaniesTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> logoPath;
  const ProductionCompaniesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.logoPath = const Value.absent(),
  });
  ProductionCompaniesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.logoPath = const Value.absent(),
  }) : name = Value(name);
  static Insertable<ProductionCompaniesTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? logoPath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (logoPath != null) 'logo_path': logoPath,
    });
  }

  ProductionCompaniesTableCompanion copyWith(
      {Value<int>? id, Value<String>? name, Value<String?>? logoPath}) {
    return ProductionCompaniesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      logoPath: logoPath ?? this.logoPath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (logoPath.present) {
      map['logo_path'] = Variable<String>(logoPath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductionCompaniesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('logoPath: $logoPath')
          ..write(')'))
        .toString();
  }
}

class $MovieCompaniesTableTable extends MovieCompaniesTable
    with TableInfo<$MovieCompaniesTableTable, MovieCompaniesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovieCompaniesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _movieIdMeta =
      const VerificationMeta('movieId');
  @override
  late final GeneratedColumn<int> movieId = GeneratedColumn<int>(
      'movie_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _companyIdMeta =
      const VerificationMeta('companyId');
  @override
  late final GeneratedColumn<int> companyId = GeneratedColumn<int>(
      'company_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [movieId, companyId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movie_companies_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<MovieCompaniesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('movie_id')) {
      context.handle(_movieIdMeta,
          movieId.isAcceptableOrUnknown(data['movie_id']!, _movieIdMeta));
    } else if (isInserting) {
      context.missing(_movieIdMeta);
    }
    if (data.containsKey('company_id')) {
      context.handle(_companyIdMeta,
          companyId.isAcceptableOrUnknown(data['company_id']!, _companyIdMeta));
    } else if (isInserting) {
      context.missing(_companyIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {movieId, companyId};
  @override
  MovieCompaniesTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovieCompaniesTableData(
      movieId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}movie_id'])!,
      companyId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}company_id'])!,
    );
  }

  @override
  $MovieCompaniesTableTable createAlias(String alias) {
    return $MovieCompaniesTableTable(attachedDatabase, alias);
  }
}

class MovieCompaniesTableData extends DataClass
    implements Insertable<MovieCompaniesTableData> {
  final int movieId;
  final int companyId;
  const MovieCompaniesTableData(
      {required this.movieId, required this.companyId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['movie_id'] = Variable<int>(movieId);
    map['company_id'] = Variable<int>(companyId);
    return map;
  }

  MovieCompaniesTableCompanion toCompanion(bool nullToAbsent) {
    return MovieCompaniesTableCompanion(
      movieId: Value(movieId),
      companyId: Value(companyId),
    );
  }

  factory MovieCompaniesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovieCompaniesTableData(
      movieId: serializer.fromJson<int>(json['movieId']),
      companyId: serializer.fromJson<int>(json['companyId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'movieId': serializer.toJson<int>(movieId),
      'companyId': serializer.toJson<int>(companyId),
    };
  }

  MovieCompaniesTableData copyWith({int? movieId, int? companyId}) =>
      MovieCompaniesTableData(
        movieId: movieId ?? this.movieId,
        companyId: companyId ?? this.companyId,
      );
  MovieCompaniesTableData copyWithCompanion(MovieCompaniesTableCompanion data) {
    return MovieCompaniesTableData(
      movieId: data.movieId.present ? data.movieId.value : this.movieId,
      companyId: data.companyId.present ? data.companyId.value : this.companyId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovieCompaniesTableData(')
          ..write('movieId: $movieId, ')
          ..write('companyId: $companyId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(movieId, companyId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovieCompaniesTableData &&
          other.movieId == this.movieId &&
          other.companyId == this.companyId);
}

class MovieCompaniesTableCompanion
    extends UpdateCompanion<MovieCompaniesTableData> {
  final Value<int> movieId;
  final Value<int> companyId;
  final Value<int> rowid;
  const MovieCompaniesTableCompanion({
    this.movieId = const Value.absent(),
    this.companyId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovieCompaniesTableCompanion.insert({
    required int movieId,
    required int companyId,
    this.rowid = const Value.absent(),
  })  : movieId = Value(movieId),
        companyId = Value(companyId);
  static Insertable<MovieCompaniesTableData> custom({
    Expression<int>? movieId,
    Expression<int>? companyId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (movieId != null) 'movie_id': movieId,
      if (companyId != null) 'company_id': companyId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovieCompaniesTableCompanion copyWith(
      {Value<int>? movieId, Value<int>? companyId, Value<int>? rowid}) {
    return MovieCompaniesTableCompanion(
      movieId: movieId ?? this.movieId,
      companyId: companyId ?? this.companyId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (movieId.present) {
      map['movie_id'] = Variable<int>(movieId.value);
    }
    if (companyId.present) {
      map['company_id'] = Variable<int>(companyId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovieCompaniesTableCompanion(')
          ..write('movieId: $movieId, ')
          ..write('companyId: $companyId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SpokenLanguagesTableTable extends SpokenLanguagesTable
    with TableInfo<$SpokenLanguagesTableTable, SpokenLanguagesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpokenLanguagesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _isoCodeMeta =
      const VerificationMeta('isoCode');
  @override
  late final GeneratedColumn<String> isoCode = GeneratedColumn<String>(
      'iso_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _englishNameMeta =
      const VerificationMeta('englishName');
  @override
  late final GeneratedColumn<String> englishName = GeneratedColumn<String>(
      'english_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [isoCode, name, englishName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spoken_languages_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<SpokenLanguagesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('iso_code')) {
      context.handle(_isoCodeMeta,
          isoCode.isAcceptableOrUnknown(data['iso_code']!, _isoCodeMeta));
    } else if (isInserting) {
      context.missing(_isoCodeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('english_name')) {
      context.handle(
          _englishNameMeta,
          englishName.isAcceptableOrUnknown(
              data['english_name']!, _englishNameMeta));
    } else if (isInserting) {
      context.missing(_englishNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {isoCode};
  @override
  SpokenLanguagesTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpokenLanguagesTableData(
      isoCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}iso_code'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      englishName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}english_name'])!,
    );
  }

  @override
  $SpokenLanguagesTableTable createAlias(String alias) {
    return $SpokenLanguagesTableTable(attachedDatabase, alias);
  }
}

class SpokenLanguagesTableData extends DataClass
    implements Insertable<SpokenLanguagesTableData> {
  final String isoCode;
  final String name;
  final String englishName;
  const SpokenLanguagesTableData(
      {required this.isoCode, required this.name, required this.englishName});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['iso_code'] = Variable<String>(isoCode);
    map['name'] = Variable<String>(name);
    map['english_name'] = Variable<String>(englishName);
    return map;
  }

  SpokenLanguagesTableCompanion toCompanion(bool nullToAbsent) {
    return SpokenLanguagesTableCompanion(
      isoCode: Value(isoCode),
      name: Value(name),
      englishName: Value(englishName),
    );
  }

  factory SpokenLanguagesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpokenLanguagesTableData(
      isoCode: serializer.fromJson<String>(json['isoCode']),
      name: serializer.fromJson<String>(json['name']),
      englishName: serializer.fromJson<String>(json['englishName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isoCode': serializer.toJson<String>(isoCode),
      'name': serializer.toJson<String>(name),
      'englishName': serializer.toJson<String>(englishName),
    };
  }

  SpokenLanguagesTableData copyWith(
          {String? isoCode, String? name, String? englishName}) =>
      SpokenLanguagesTableData(
        isoCode: isoCode ?? this.isoCode,
        name: name ?? this.name,
        englishName: englishName ?? this.englishName,
      );
  SpokenLanguagesTableData copyWithCompanion(
      SpokenLanguagesTableCompanion data) {
    return SpokenLanguagesTableData(
      isoCode: data.isoCode.present ? data.isoCode.value : this.isoCode,
      name: data.name.present ? data.name.value : this.name,
      englishName:
          data.englishName.present ? data.englishName.value : this.englishName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpokenLanguagesTableData(')
          ..write('isoCode: $isoCode, ')
          ..write('name: $name, ')
          ..write('englishName: $englishName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(isoCode, name, englishName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpokenLanguagesTableData &&
          other.isoCode == this.isoCode &&
          other.name == this.name &&
          other.englishName == this.englishName);
}

class SpokenLanguagesTableCompanion
    extends UpdateCompanion<SpokenLanguagesTableData> {
  final Value<String> isoCode;
  final Value<String> name;
  final Value<String> englishName;
  final Value<int> rowid;
  const SpokenLanguagesTableCompanion({
    this.isoCode = const Value.absent(),
    this.name = const Value.absent(),
    this.englishName = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SpokenLanguagesTableCompanion.insert({
    required String isoCode,
    required String name,
    required String englishName,
    this.rowid = const Value.absent(),
  })  : isoCode = Value(isoCode),
        name = Value(name),
        englishName = Value(englishName);
  static Insertable<SpokenLanguagesTableData> custom({
    Expression<String>? isoCode,
    Expression<String>? name,
    Expression<String>? englishName,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isoCode != null) 'iso_code': isoCode,
      if (name != null) 'name': name,
      if (englishName != null) 'english_name': englishName,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SpokenLanguagesTableCompanion copyWith(
      {Value<String>? isoCode,
      Value<String>? name,
      Value<String>? englishName,
      Value<int>? rowid}) {
    return SpokenLanguagesTableCompanion(
      isoCode: isoCode ?? this.isoCode,
      name: name ?? this.name,
      englishName: englishName ?? this.englishName,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isoCode.present) {
      map['iso_code'] = Variable<String>(isoCode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (englishName.present) {
      map['english_name'] = Variable<String>(englishName.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpokenLanguagesTableCompanion(')
          ..write('isoCode: $isoCode, ')
          ..write('name: $name, ')
          ..write('englishName: $englishName, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MovieLanguagesTableTable extends MovieLanguagesTable
    with TableInfo<$MovieLanguagesTableTable, MovieLanguagesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovieLanguagesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _movieIdMeta =
      const VerificationMeta('movieId');
  @override
  late final GeneratedColumn<int> movieId = GeneratedColumn<int>(
      'movie_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _languageCodeMeta =
      const VerificationMeta('languageCode');
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
      'language_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [movieId, languageCode];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movie_languages_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<MovieLanguagesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('movie_id')) {
      context.handle(_movieIdMeta,
          movieId.isAcceptableOrUnknown(data['movie_id']!, _movieIdMeta));
    } else if (isInserting) {
      context.missing(_movieIdMeta);
    }
    if (data.containsKey('language_code')) {
      context.handle(
          _languageCodeMeta,
          languageCode.isAcceptableOrUnknown(
              data['language_code']!, _languageCodeMeta));
    } else if (isInserting) {
      context.missing(_languageCodeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {movieId, languageCode};
  @override
  MovieLanguagesTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovieLanguagesTableData(
      movieId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}movie_id'])!,
      languageCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language_code'])!,
    );
  }

  @override
  $MovieLanguagesTableTable createAlias(String alias) {
    return $MovieLanguagesTableTable(attachedDatabase, alias);
  }
}

class MovieLanguagesTableData extends DataClass
    implements Insertable<MovieLanguagesTableData> {
  final int movieId;
  final String languageCode;
  const MovieLanguagesTableData(
      {required this.movieId, required this.languageCode});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['movie_id'] = Variable<int>(movieId);
    map['language_code'] = Variable<String>(languageCode);
    return map;
  }

  MovieLanguagesTableCompanion toCompanion(bool nullToAbsent) {
    return MovieLanguagesTableCompanion(
      movieId: Value(movieId),
      languageCode: Value(languageCode),
    );
  }

  factory MovieLanguagesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovieLanguagesTableData(
      movieId: serializer.fromJson<int>(json['movieId']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'movieId': serializer.toJson<int>(movieId),
      'languageCode': serializer.toJson<String>(languageCode),
    };
  }

  MovieLanguagesTableData copyWith({int? movieId, String? languageCode}) =>
      MovieLanguagesTableData(
        movieId: movieId ?? this.movieId,
        languageCode: languageCode ?? this.languageCode,
      );
  MovieLanguagesTableData copyWithCompanion(MovieLanguagesTableCompanion data) {
    return MovieLanguagesTableData(
      movieId: data.movieId.present ? data.movieId.value : this.movieId,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovieLanguagesTableData(')
          ..write('movieId: $movieId, ')
          ..write('languageCode: $languageCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(movieId, languageCode);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovieLanguagesTableData &&
          other.movieId == this.movieId &&
          other.languageCode == this.languageCode);
}

class MovieLanguagesTableCompanion
    extends UpdateCompanion<MovieLanguagesTableData> {
  final Value<int> movieId;
  final Value<String> languageCode;
  final Value<int> rowid;
  const MovieLanguagesTableCompanion({
    this.movieId = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovieLanguagesTableCompanion.insert({
    required int movieId,
    required String languageCode,
    this.rowid = const Value.absent(),
  })  : movieId = Value(movieId),
        languageCode = Value(languageCode);
  static Insertable<MovieLanguagesTableData> custom({
    Expression<int>? movieId,
    Expression<String>? languageCode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (movieId != null) 'movie_id': movieId,
      if (languageCode != null) 'language_code': languageCode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovieLanguagesTableCompanion copyWith(
      {Value<int>? movieId, Value<String>? languageCode, Value<int>? rowid}) {
    return MovieLanguagesTableCompanion(
      movieId: movieId ?? this.movieId,
      languageCode: languageCode ?? this.languageCode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (movieId.present) {
      map['movie_id'] = Variable<int>(movieId.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovieLanguagesTableCompanion(')
          ..write('movieId: $movieId, ')
          ..write('languageCode: $languageCode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BookmarksTable extends Bookmarks
    with TableInfo<$BookmarksTable, Bookmark> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BookmarksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _movieIdMeta =
      const VerificationMeta('movieId');
  @override
  late final GeneratedColumn<int> movieId = GeneratedColumn<int>(
      'movie_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
      'user_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [id, movieId, userId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bookmarks';
  @override
  VerificationContext validateIntegrity(Insertable<Bookmark> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('movie_id')) {
      context.handle(_movieIdMeta,
          movieId.isAcceptableOrUnknown(data['movie_id']!, _movieIdMeta));
    } else if (isInserting) {
      context.missing(_movieIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Bookmark map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bookmark(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      movieId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}movie_id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}user_id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $BookmarksTable createAlias(String alias) {
    return $BookmarksTable(attachedDatabase, alias);
  }
}

class Bookmark extends DataClass implements Insertable<Bookmark> {
  final int id;
  final int movieId;
  final int userId;
  final DateTime createdAt;
  const Bookmark(
      {required this.id,
      required this.movieId,
      required this.userId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['movie_id'] = Variable<int>(movieId);
    map['user_id'] = Variable<int>(userId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BookmarksCompanion toCompanion(bool nullToAbsent) {
    return BookmarksCompanion(
      id: Value(id),
      movieId: Value(movieId),
      userId: Value(userId),
      createdAt: Value(createdAt),
    );
  }

  factory Bookmark.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bookmark(
      id: serializer.fromJson<int>(json['id']),
      movieId: serializer.fromJson<int>(json['movieId']),
      userId: serializer.fromJson<int>(json['userId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'movieId': serializer.toJson<int>(movieId),
      'userId': serializer.toJson<int>(userId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Bookmark copyWith(
          {int? id, int? movieId, int? userId, DateTime? createdAt}) =>
      Bookmark(
        id: id ?? this.id,
        movieId: movieId ?? this.movieId,
        userId: userId ?? this.userId,
        createdAt: createdAt ?? this.createdAt,
      );
  Bookmark copyWithCompanion(BookmarksCompanion data) {
    return Bookmark(
      id: data.id.present ? data.id.value : this.id,
      movieId: data.movieId.present ? data.movieId.value : this.movieId,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bookmark(')
          ..write('id: $id, ')
          ..write('movieId: $movieId, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, movieId, userId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bookmark &&
          other.id == this.id &&
          other.movieId == this.movieId &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt);
}

class BookmarksCompanion extends UpdateCompanion<Bookmark> {
  final Value<int> id;
  final Value<int> movieId;
  final Value<int> userId;
  final Value<DateTime> createdAt;
  const BookmarksCompanion({
    this.id = const Value.absent(),
    this.movieId = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BookmarksCompanion.insert({
    this.id = const Value.absent(),
    required int movieId,
    required int userId,
    this.createdAt = const Value.absent(),
  })  : movieId = Value(movieId),
        userId = Value(userId);
  static Insertable<Bookmark> custom({
    Expression<int>? id,
    Expression<int>? movieId,
    Expression<int>? userId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (movieId != null) 'movie_id': movieId,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BookmarksCompanion copyWith(
      {Value<int>? id,
      Value<int>? movieId,
      Value<int>? userId,
      Value<DateTime>? createdAt}) {
    return BookmarksCompanion(
      id: id ?? this.id,
      movieId: movieId ?? this.movieId,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (movieId.present) {
      map['movie_id'] = Variable<int>(movieId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BookmarksCompanion(')
          ..write('id: $id, ')
          ..write('movieId: $movieId, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $MoviesTable movies = $MoviesTable(this);
  late final $MovieDetailsTableTable movieDetailsTable =
      $MovieDetailsTableTable(this);
  late final $GenresTableTable genresTable = $GenresTableTable(this);
  late final $MovieGenresTableTable movieGenresTable =
      $MovieGenresTableTable(this);
  late final $ProductionCompaniesTableTable productionCompaniesTable =
      $ProductionCompaniesTableTable(this);
  late final $MovieCompaniesTableTable movieCompaniesTable =
      $MovieCompaniesTableTable(this);
  late final $SpokenLanguagesTableTable spokenLanguagesTable =
      $SpokenLanguagesTableTable(this);
  late final $MovieLanguagesTableTable movieLanguagesTable =
      $MovieLanguagesTableTable(this);
  late final $BookmarksTable bookmarks = $BookmarksTable(this);
  late final UserDao userDao = UserDao(this as AppDatabase);
  late final MoviesDao moviesDao = MoviesDao(this as AppDatabase);
  late final MovieDetailsDao movieDetailsDao =
      MovieDetailsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        users,
        movies,
        movieDetailsTable,
        genresTable,
        movieGenresTable,
        productionCompaniesTable,
        movieCompaniesTable,
        spokenLanguagesTable,
        movieLanguagesTable,
        bookmarks
      ];
}

typedef $$UsersTableCreateCompanionBuilder = UsersCompanion Function({
  Value<int> id,
  required String firstName,
  required String lastName,
  Value<String?> avatarUrl,
  Value<String?> avatarPath,
  Value<String?> job,
  Value<bool> isSynced,
});
typedef $$UsersTableUpdateCompanionBuilder = UsersCompanion Function({
  Value<int> id,
  Value<String> firstName,
  Value<String> lastName,
  Value<String?> avatarUrl,
  Value<String?> avatarPath,
  Value<String?> job,
  Value<bool> isSynced,
});

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get firstName => $composableBuilder(
      column: $table.firstName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastName => $composableBuilder(
      column: $table.lastName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatarUrl => $composableBuilder(
      column: $table.avatarUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatarPath => $composableBuilder(
      column: $table.avatarPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get job => $composableBuilder(
      column: $table.job, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnFilters(column));
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get firstName => $composableBuilder(
      column: $table.firstName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastName => $composableBuilder(
      column: $table.lastName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
      column: $table.avatarUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatarPath => $composableBuilder(
      column: $table.avatarPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get job => $composableBuilder(
      column: $table.job, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isSynced => $composableBuilder(
      column: $table.isSynced, builder: (column) => ColumnOrderings(column));
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<String> get avatarPath => $composableBuilder(
      column: $table.avatarPath, builder: (column) => column);

  GeneratedColumn<String> get job =>
      $composableBuilder(column: $table.job, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);
}

class $$UsersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UsersTable,
    User,
    $$UsersTableFilterComposer,
    $$UsersTableOrderingComposer,
    $$UsersTableAnnotationComposer,
    $$UsersTableCreateCompanionBuilder,
    $$UsersTableUpdateCompanionBuilder,
    (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
    User,
    PrefetchHooks Function()> {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> firstName = const Value.absent(),
            Value<String> lastName = const Value.absent(),
            Value<String?> avatarUrl = const Value.absent(),
            Value<String?> avatarPath = const Value.absent(),
            Value<String?> job = const Value.absent(),
            Value<bool> isSynced = const Value.absent(),
          }) =>
              UsersCompanion(
            id: id,
            firstName: firstName,
            lastName: lastName,
            avatarUrl: avatarUrl,
            avatarPath: avatarPath,
            job: job,
            isSynced: isSynced,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String firstName,
            required String lastName,
            Value<String?> avatarUrl = const Value.absent(),
            Value<String?> avatarPath = const Value.absent(),
            Value<String?> job = const Value.absent(),
            Value<bool> isSynced = const Value.absent(),
          }) =>
              UsersCompanion.insert(
            id: id,
            firstName: firstName,
            lastName: lastName,
            avatarUrl: avatarUrl,
            avatarPath: avatarPath,
            job: job,
            isSynced: isSynced,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UsersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UsersTable,
    User,
    $$UsersTableFilterComposer,
    $$UsersTableOrderingComposer,
    $$UsersTableAnnotationComposer,
    $$UsersTableCreateCompanionBuilder,
    $$UsersTableUpdateCompanionBuilder,
    (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
    User,
    PrefetchHooks Function()>;
typedef $$MoviesTableCreateCompanionBuilder = MoviesCompanion Function({
  Value<int> id,
  required String title,
  Value<String?> overview,
  Value<String?> posterPath,
  Value<String?> backdropPath,
  Value<String?> releaseDate,
  Value<double?> voteAverage,
  Value<double?> popularity,
  Value<bool> isFavorite,
});
typedef $$MoviesTableUpdateCompanionBuilder = MoviesCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String?> overview,
  Value<String?> posterPath,
  Value<String?> backdropPath,
  Value<String?> releaseDate,
  Value<double?> voteAverage,
  Value<double?> popularity,
  Value<bool> isFavorite,
});

class $$MoviesTableFilterComposer
    extends Composer<_$AppDatabase, $MoviesTable> {
  $$MoviesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get overview => $composableBuilder(
      column: $table.overview, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get backdropPath => $composableBuilder(
      column: $table.backdropPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get popularity => $composableBuilder(
      column: $table.popularity, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnFilters(column));
}

class $$MoviesTableOrderingComposer
    extends Composer<_$AppDatabase, $MoviesTable> {
  $$MoviesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get overview => $composableBuilder(
      column: $table.overview, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get backdropPath => $composableBuilder(
      column: $table.backdropPath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get popularity => $composableBuilder(
      column: $table.popularity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnOrderings(column));
}

class $$MoviesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoviesTable> {
  $$MoviesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get overview =>
      $composableBuilder(column: $table.overview, builder: (column) => column);

  GeneratedColumn<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => column);

  GeneratedColumn<String> get backdropPath => $composableBuilder(
      column: $table.backdropPath, builder: (column) => column);

  GeneratedColumn<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => column);

  GeneratedColumn<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => column);

  GeneratedColumn<double> get popularity => $composableBuilder(
      column: $table.popularity, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => column);
}

class $$MoviesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MoviesTable,
    Movy,
    $$MoviesTableFilterComposer,
    $$MoviesTableOrderingComposer,
    $$MoviesTableAnnotationComposer,
    $$MoviesTableCreateCompanionBuilder,
    $$MoviesTableUpdateCompanionBuilder,
    (Movy, BaseReferences<_$AppDatabase, $MoviesTable, Movy>),
    Movy,
    PrefetchHooks Function()> {
  $$MoviesTableTableManager(_$AppDatabase db, $MoviesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoviesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoviesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoviesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> overview = const Value.absent(),
            Value<String?> posterPath = const Value.absent(),
            Value<String?> backdropPath = const Value.absent(),
            Value<String?> releaseDate = const Value.absent(),
            Value<double?> voteAverage = const Value.absent(),
            Value<double?> popularity = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
          }) =>
              MoviesCompanion(
            id: id,
            title: title,
            overview: overview,
            posterPath: posterPath,
            backdropPath: backdropPath,
            releaseDate: releaseDate,
            voteAverage: voteAverage,
            popularity: popularity,
            isFavorite: isFavorite,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            Value<String?> overview = const Value.absent(),
            Value<String?> posterPath = const Value.absent(),
            Value<String?> backdropPath = const Value.absent(),
            Value<String?> releaseDate = const Value.absent(),
            Value<double?> voteAverage = const Value.absent(),
            Value<double?> popularity = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
          }) =>
              MoviesCompanion.insert(
            id: id,
            title: title,
            overview: overview,
            posterPath: posterPath,
            backdropPath: backdropPath,
            releaseDate: releaseDate,
            voteAverage: voteAverage,
            popularity: popularity,
            isFavorite: isFavorite,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MoviesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MoviesTable,
    Movy,
    $$MoviesTableFilterComposer,
    $$MoviesTableOrderingComposer,
    $$MoviesTableAnnotationComposer,
    $$MoviesTableCreateCompanionBuilder,
    $$MoviesTableUpdateCompanionBuilder,
    (Movy, BaseReferences<_$AppDatabase, $MoviesTable, Movy>),
    Movy,
    PrefetchHooks Function()>;
typedef $$MovieDetailsTableTableCreateCompanionBuilder
    = MovieDetailsTableCompanion Function({
  Value<int> id,
  required String title,
  required String overview,
  Value<String?> posterPath,
  required double voteAverage,
  Value<int?> runtime,
  Value<String?> releaseDate,
  Value<String?> tagline,
});
typedef $$MovieDetailsTableTableUpdateCompanionBuilder
    = MovieDetailsTableCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> overview,
  Value<String?> posterPath,
  Value<double> voteAverage,
  Value<int?> runtime,
  Value<String?> releaseDate,
  Value<String?> tagline,
});

class $$MovieDetailsTableTableFilterComposer
    extends Composer<_$AppDatabase, $MovieDetailsTableTable> {
  $$MovieDetailsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get overview => $composableBuilder(
      column: $table.overview, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get runtime => $composableBuilder(
      column: $table.runtime, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tagline => $composableBuilder(
      column: $table.tagline, builder: (column) => ColumnFilters(column));
}

class $$MovieDetailsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MovieDetailsTableTable> {
  $$MovieDetailsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get overview => $composableBuilder(
      column: $table.overview, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get runtime => $composableBuilder(
      column: $table.runtime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tagline => $composableBuilder(
      column: $table.tagline, builder: (column) => ColumnOrderings(column));
}

class $$MovieDetailsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovieDetailsTableTable> {
  $$MovieDetailsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get overview =>
      $composableBuilder(column: $table.overview, builder: (column) => column);

  GeneratedColumn<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => column);

  GeneratedColumn<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => column);

  GeneratedColumn<int> get runtime =>
      $composableBuilder(column: $table.runtime, builder: (column) => column);

  GeneratedColumn<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => column);

  GeneratedColumn<String> get tagline =>
      $composableBuilder(column: $table.tagline, builder: (column) => column);
}

class $$MovieDetailsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MovieDetailsTableTable,
    MovieDetailsTableData,
    $$MovieDetailsTableTableFilterComposer,
    $$MovieDetailsTableTableOrderingComposer,
    $$MovieDetailsTableTableAnnotationComposer,
    $$MovieDetailsTableTableCreateCompanionBuilder,
    $$MovieDetailsTableTableUpdateCompanionBuilder,
    (
      MovieDetailsTableData,
      BaseReferences<_$AppDatabase, $MovieDetailsTableTable,
          MovieDetailsTableData>
    ),
    MovieDetailsTableData,
    PrefetchHooks Function()> {
  $$MovieDetailsTableTableTableManager(
      _$AppDatabase db, $MovieDetailsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovieDetailsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovieDetailsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovieDetailsTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> overview = const Value.absent(),
            Value<String?> posterPath = const Value.absent(),
            Value<double> voteAverage = const Value.absent(),
            Value<int?> runtime = const Value.absent(),
            Value<String?> releaseDate = const Value.absent(),
            Value<String?> tagline = const Value.absent(),
          }) =>
              MovieDetailsTableCompanion(
            id: id,
            title: title,
            overview: overview,
            posterPath: posterPath,
            voteAverage: voteAverage,
            runtime: runtime,
            releaseDate: releaseDate,
            tagline: tagline,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            required String overview,
            Value<String?> posterPath = const Value.absent(),
            required double voteAverage,
            Value<int?> runtime = const Value.absent(),
            Value<String?> releaseDate = const Value.absent(),
            Value<String?> tagline = const Value.absent(),
          }) =>
              MovieDetailsTableCompanion.insert(
            id: id,
            title: title,
            overview: overview,
            posterPath: posterPath,
            voteAverage: voteAverage,
            runtime: runtime,
            releaseDate: releaseDate,
            tagline: tagline,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MovieDetailsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MovieDetailsTableTable,
    MovieDetailsTableData,
    $$MovieDetailsTableTableFilterComposer,
    $$MovieDetailsTableTableOrderingComposer,
    $$MovieDetailsTableTableAnnotationComposer,
    $$MovieDetailsTableTableCreateCompanionBuilder,
    $$MovieDetailsTableTableUpdateCompanionBuilder,
    (
      MovieDetailsTableData,
      BaseReferences<_$AppDatabase, $MovieDetailsTableTable,
          MovieDetailsTableData>
    ),
    MovieDetailsTableData,
    PrefetchHooks Function()>;
typedef $$GenresTableTableCreateCompanionBuilder = GenresTableCompanion
    Function({
  Value<int> id,
  required String name,
});
typedef $$GenresTableTableUpdateCompanionBuilder = GenresTableCompanion
    Function({
  Value<int> id,
  Value<String> name,
});

class $$GenresTableTableFilterComposer
    extends Composer<_$AppDatabase, $GenresTableTable> {
  $$GenresTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));
}

class $$GenresTableTableOrderingComposer
    extends Composer<_$AppDatabase, $GenresTableTable> {
  $$GenresTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));
}

class $$GenresTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $GenresTableTable> {
  $$GenresTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$GenresTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $GenresTableTable,
    GenresTableData,
    $$GenresTableTableFilterComposer,
    $$GenresTableTableOrderingComposer,
    $$GenresTableTableAnnotationComposer,
    $$GenresTableTableCreateCompanionBuilder,
    $$GenresTableTableUpdateCompanionBuilder,
    (
      GenresTableData,
      BaseReferences<_$AppDatabase, $GenresTableTable, GenresTableData>
    ),
    GenresTableData,
    PrefetchHooks Function()> {
  $$GenresTableTableTableManager(_$AppDatabase db, $GenresTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GenresTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GenresTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GenresTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
          }) =>
              GenresTableCompanion(
            id: id,
            name: name,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
          }) =>
              GenresTableCompanion.insert(
            id: id,
            name: name,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$GenresTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $GenresTableTable,
    GenresTableData,
    $$GenresTableTableFilterComposer,
    $$GenresTableTableOrderingComposer,
    $$GenresTableTableAnnotationComposer,
    $$GenresTableTableCreateCompanionBuilder,
    $$GenresTableTableUpdateCompanionBuilder,
    (
      GenresTableData,
      BaseReferences<_$AppDatabase, $GenresTableTable, GenresTableData>
    ),
    GenresTableData,
    PrefetchHooks Function()>;
typedef $$MovieGenresTableTableCreateCompanionBuilder
    = MovieGenresTableCompanion Function({
  required int movieId,
  required int genreId,
  Value<int> rowid,
});
typedef $$MovieGenresTableTableUpdateCompanionBuilder
    = MovieGenresTableCompanion Function({
  Value<int> movieId,
  Value<int> genreId,
  Value<int> rowid,
});

class $$MovieGenresTableTableFilterComposer
    extends Composer<_$AppDatabase, $MovieGenresTableTable> {
  $$MovieGenresTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get movieId => $composableBuilder(
      column: $table.movieId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get genreId => $composableBuilder(
      column: $table.genreId, builder: (column) => ColumnFilters(column));
}

class $$MovieGenresTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MovieGenresTableTable> {
  $$MovieGenresTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get movieId => $composableBuilder(
      column: $table.movieId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get genreId => $composableBuilder(
      column: $table.genreId, builder: (column) => ColumnOrderings(column));
}

class $$MovieGenresTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovieGenresTableTable> {
  $$MovieGenresTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get movieId =>
      $composableBuilder(column: $table.movieId, builder: (column) => column);

  GeneratedColumn<int> get genreId =>
      $composableBuilder(column: $table.genreId, builder: (column) => column);
}

class $$MovieGenresTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MovieGenresTableTable,
    MovieGenresTableData,
    $$MovieGenresTableTableFilterComposer,
    $$MovieGenresTableTableOrderingComposer,
    $$MovieGenresTableTableAnnotationComposer,
    $$MovieGenresTableTableCreateCompanionBuilder,
    $$MovieGenresTableTableUpdateCompanionBuilder,
    (
      MovieGenresTableData,
      BaseReferences<_$AppDatabase, $MovieGenresTableTable,
          MovieGenresTableData>
    ),
    MovieGenresTableData,
    PrefetchHooks Function()> {
  $$MovieGenresTableTableTableManager(
      _$AppDatabase db, $MovieGenresTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovieGenresTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovieGenresTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovieGenresTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> movieId = const Value.absent(),
            Value<int> genreId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MovieGenresTableCompanion(
            movieId: movieId,
            genreId: genreId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int movieId,
            required int genreId,
            Value<int> rowid = const Value.absent(),
          }) =>
              MovieGenresTableCompanion.insert(
            movieId: movieId,
            genreId: genreId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MovieGenresTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MovieGenresTableTable,
    MovieGenresTableData,
    $$MovieGenresTableTableFilterComposer,
    $$MovieGenresTableTableOrderingComposer,
    $$MovieGenresTableTableAnnotationComposer,
    $$MovieGenresTableTableCreateCompanionBuilder,
    $$MovieGenresTableTableUpdateCompanionBuilder,
    (
      MovieGenresTableData,
      BaseReferences<_$AppDatabase, $MovieGenresTableTable,
          MovieGenresTableData>
    ),
    MovieGenresTableData,
    PrefetchHooks Function()>;
typedef $$ProductionCompaniesTableTableCreateCompanionBuilder
    = ProductionCompaniesTableCompanion Function({
  Value<int> id,
  required String name,
  Value<String?> logoPath,
});
typedef $$ProductionCompaniesTableTableUpdateCompanionBuilder
    = ProductionCompaniesTableCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String?> logoPath,
});

class $$ProductionCompaniesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ProductionCompaniesTableTable> {
  $$ProductionCompaniesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get logoPath => $composableBuilder(
      column: $table.logoPath, builder: (column) => ColumnFilters(column));
}

class $$ProductionCompaniesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductionCompaniesTableTable> {
  $$ProductionCompaniesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get logoPath => $composableBuilder(
      column: $table.logoPath, builder: (column) => ColumnOrderings(column));
}

class $$ProductionCompaniesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductionCompaniesTableTable> {
  $$ProductionCompaniesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get logoPath =>
      $composableBuilder(column: $table.logoPath, builder: (column) => column);
}

class $$ProductionCompaniesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProductionCompaniesTableTable,
    ProductionCompaniesTableData,
    $$ProductionCompaniesTableTableFilterComposer,
    $$ProductionCompaniesTableTableOrderingComposer,
    $$ProductionCompaniesTableTableAnnotationComposer,
    $$ProductionCompaniesTableTableCreateCompanionBuilder,
    $$ProductionCompaniesTableTableUpdateCompanionBuilder,
    (
      ProductionCompaniesTableData,
      BaseReferences<_$AppDatabase, $ProductionCompaniesTableTable,
          ProductionCompaniesTableData>
    ),
    ProductionCompaniesTableData,
    PrefetchHooks Function()> {
  $$ProductionCompaniesTableTableTableManager(
      _$AppDatabase db, $ProductionCompaniesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductionCompaniesTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductionCompaniesTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductionCompaniesTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> logoPath = const Value.absent(),
          }) =>
              ProductionCompaniesTableCompanion(
            id: id,
            name: name,
            logoPath: logoPath,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String?> logoPath = const Value.absent(),
          }) =>
              ProductionCompaniesTableCompanion.insert(
            id: id,
            name: name,
            logoPath: logoPath,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ProductionCompaniesTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $ProductionCompaniesTableTable,
        ProductionCompaniesTableData,
        $$ProductionCompaniesTableTableFilterComposer,
        $$ProductionCompaniesTableTableOrderingComposer,
        $$ProductionCompaniesTableTableAnnotationComposer,
        $$ProductionCompaniesTableTableCreateCompanionBuilder,
        $$ProductionCompaniesTableTableUpdateCompanionBuilder,
        (
          ProductionCompaniesTableData,
          BaseReferences<_$AppDatabase, $ProductionCompaniesTableTable,
              ProductionCompaniesTableData>
        ),
        ProductionCompaniesTableData,
        PrefetchHooks Function()>;
typedef $$MovieCompaniesTableTableCreateCompanionBuilder
    = MovieCompaniesTableCompanion Function({
  required int movieId,
  required int companyId,
  Value<int> rowid,
});
typedef $$MovieCompaniesTableTableUpdateCompanionBuilder
    = MovieCompaniesTableCompanion Function({
  Value<int> movieId,
  Value<int> companyId,
  Value<int> rowid,
});

class $$MovieCompaniesTableTableFilterComposer
    extends Composer<_$AppDatabase, $MovieCompaniesTableTable> {
  $$MovieCompaniesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get movieId => $composableBuilder(
      column: $table.movieId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get companyId => $composableBuilder(
      column: $table.companyId, builder: (column) => ColumnFilters(column));
}

class $$MovieCompaniesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MovieCompaniesTableTable> {
  $$MovieCompaniesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get movieId => $composableBuilder(
      column: $table.movieId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get companyId => $composableBuilder(
      column: $table.companyId, builder: (column) => ColumnOrderings(column));
}

class $$MovieCompaniesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovieCompaniesTableTable> {
  $$MovieCompaniesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get movieId =>
      $composableBuilder(column: $table.movieId, builder: (column) => column);

  GeneratedColumn<int> get companyId =>
      $composableBuilder(column: $table.companyId, builder: (column) => column);
}

class $$MovieCompaniesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MovieCompaniesTableTable,
    MovieCompaniesTableData,
    $$MovieCompaniesTableTableFilterComposer,
    $$MovieCompaniesTableTableOrderingComposer,
    $$MovieCompaniesTableTableAnnotationComposer,
    $$MovieCompaniesTableTableCreateCompanionBuilder,
    $$MovieCompaniesTableTableUpdateCompanionBuilder,
    (
      MovieCompaniesTableData,
      BaseReferences<_$AppDatabase, $MovieCompaniesTableTable,
          MovieCompaniesTableData>
    ),
    MovieCompaniesTableData,
    PrefetchHooks Function()> {
  $$MovieCompaniesTableTableTableManager(
      _$AppDatabase db, $MovieCompaniesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovieCompaniesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovieCompaniesTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovieCompaniesTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> movieId = const Value.absent(),
            Value<int> companyId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MovieCompaniesTableCompanion(
            movieId: movieId,
            companyId: companyId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int movieId,
            required int companyId,
            Value<int> rowid = const Value.absent(),
          }) =>
              MovieCompaniesTableCompanion.insert(
            movieId: movieId,
            companyId: companyId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MovieCompaniesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MovieCompaniesTableTable,
    MovieCompaniesTableData,
    $$MovieCompaniesTableTableFilterComposer,
    $$MovieCompaniesTableTableOrderingComposer,
    $$MovieCompaniesTableTableAnnotationComposer,
    $$MovieCompaniesTableTableCreateCompanionBuilder,
    $$MovieCompaniesTableTableUpdateCompanionBuilder,
    (
      MovieCompaniesTableData,
      BaseReferences<_$AppDatabase, $MovieCompaniesTableTable,
          MovieCompaniesTableData>
    ),
    MovieCompaniesTableData,
    PrefetchHooks Function()>;
typedef $$SpokenLanguagesTableTableCreateCompanionBuilder
    = SpokenLanguagesTableCompanion Function({
  required String isoCode,
  required String name,
  required String englishName,
  Value<int> rowid,
});
typedef $$SpokenLanguagesTableTableUpdateCompanionBuilder
    = SpokenLanguagesTableCompanion Function({
  Value<String> isoCode,
  Value<String> name,
  Value<String> englishName,
  Value<int> rowid,
});

class $$SpokenLanguagesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SpokenLanguagesTableTable> {
  $$SpokenLanguagesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get isoCode => $composableBuilder(
      column: $table.isoCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get englishName => $composableBuilder(
      column: $table.englishName, builder: (column) => ColumnFilters(column));
}

class $$SpokenLanguagesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SpokenLanguagesTableTable> {
  $$SpokenLanguagesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get isoCode => $composableBuilder(
      column: $table.isoCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get englishName => $composableBuilder(
      column: $table.englishName, builder: (column) => ColumnOrderings(column));
}

class $$SpokenLanguagesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpokenLanguagesTableTable> {
  $$SpokenLanguagesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get isoCode =>
      $composableBuilder(column: $table.isoCode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get englishName => $composableBuilder(
      column: $table.englishName, builder: (column) => column);
}

class $$SpokenLanguagesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SpokenLanguagesTableTable,
    SpokenLanguagesTableData,
    $$SpokenLanguagesTableTableFilterComposer,
    $$SpokenLanguagesTableTableOrderingComposer,
    $$SpokenLanguagesTableTableAnnotationComposer,
    $$SpokenLanguagesTableTableCreateCompanionBuilder,
    $$SpokenLanguagesTableTableUpdateCompanionBuilder,
    (
      SpokenLanguagesTableData,
      BaseReferences<_$AppDatabase, $SpokenLanguagesTableTable,
          SpokenLanguagesTableData>
    ),
    SpokenLanguagesTableData,
    PrefetchHooks Function()> {
  $$SpokenLanguagesTableTableTableManager(
      _$AppDatabase db, $SpokenLanguagesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpokenLanguagesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpokenLanguagesTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpokenLanguagesTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> isoCode = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> englishName = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SpokenLanguagesTableCompanion(
            isoCode: isoCode,
            name: name,
            englishName: englishName,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String isoCode,
            required String name,
            required String englishName,
            Value<int> rowid = const Value.absent(),
          }) =>
              SpokenLanguagesTableCompanion.insert(
            isoCode: isoCode,
            name: name,
            englishName: englishName,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SpokenLanguagesTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $SpokenLanguagesTableTable,
        SpokenLanguagesTableData,
        $$SpokenLanguagesTableTableFilterComposer,
        $$SpokenLanguagesTableTableOrderingComposer,
        $$SpokenLanguagesTableTableAnnotationComposer,
        $$SpokenLanguagesTableTableCreateCompanionBuilder,
        $$SpokenLanguagesTableTableUpdateCompanionBuilder,
        (
          SpokenLanguagesTableData,
          BaseReferences<_$AppDatabase, $SpokenLanguagesTableTable,
              SpokenLanguagesTableData>
        ),
        SpokenLanguagesTableData,
        PrefetchHooks Function()>;
typedef $$MovieLanguagesTableTableCreateCompanionBuilder
    = MovieLanguagesTableCompanion Function({
  required int movieId,
  required String languageCode,
  Value<int> rowid,
});
typedef $$MovieLanguagesTableTableUpdateCompanionBuilder
    = MovieLanguagesTableCompanion Function({
  Value<int> movieId,
  Value<String> languageCode,
  Value<int> rowid,
});

class $$MovieLanguagesTableTableFilterComposer
    extends Composer<_$AppDatabase, $MovieLanguagesTableTable> {
  $$MovieLanguagesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get movieId => $composableBuilder(
      column: $table.movieId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get languageCode => $composableBuilder(
      column: $table.languageCode, builder: (column) => ColumnFilters(column));
}

class $$MovieLanguagesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MovieLanguagesTableTable> {
  $$MovieLanguagesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get movieId => $composableBuilder(
      column: $table.movieId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get languageCode => $composableBuilder(
      column: $table.languageCode,
      builder: (column) => ColumnOrderings(column));
}

class $$MovieLanguagesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovieLanguagesTableTable> {
  $$MovieLanguagesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get movieId =>
      $composableBuilder(column: $table.movieId, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
      column: $table.languageCode, builder: (column) => column);
}

class $$MovieLanguagesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MovieLanguagesTableTable,
    MovieLanguagesTableData,
    $$MovieLanguagesTableTableFilterComposer,
    $$MovieLanguagesTableTableOrderingComposer,
    $$MovieLanguagesTableTableAnnotationComposer,
    $$MovieLanguagesTableTableCreateCompanionBuilder,
    $$MovieLanguagesTableTableUpdateCompanionBuilder,
    (
      MovieLanguagesTableData,
      BaseReferences<_$AppDatabase, $MovieLanguagesTableTable,
          MovieLanguagesTableData>
    ),
    MovieLanguagesTableData,
    PrefetchHooks Function()> {
  $$MovieLanguagesTableTableTableManager(
      _$AppDatabase db, $MovieLanguagesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovieLanguagesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovieLanguagesTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovieLanguagesTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> movieId = const Value.absent(),
            Value<String> languageCode = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MovieLanguagesTableCompanion(
            movieId: movieId,
            languageCode: languageCode,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int movieId,
            required String languageCode,
            Value<int> rowid = const Value.absent(),
          }) =>
              MovieLanguagesTableCompanion.insert(
            movieId: movieId,
            languageCode: languageCode,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MovieLanguagesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MovieLanguagesTableTable,
    MovieLanguagesTableData,
    $$MovieLanguagesTableTableFilterComposer,
    $$MovieLanguagesTableTableOrderingComposer,
    $$MovieLanguagesTableTableAnnotationComposer,
    $$MovieLanguagesTableTableCreateCompanionBuilder,
    $$MovieLanguagesTableTableUpdateCompanionBuilder,
    (
      MovieLanguagesTableData,
      BaseReferences<_$AppDatabase, $MovieLanguagesTableTable,
          MovieLanguagesTableData>
    ),
    MovieLanguagesTableData,
    PrefetchHooks Function()>;
typedef $$BookmarksTableCreateCompanionBuilder = BookmarksCompanion Function({
  Value<int> id,
  required int movieId,
  required int userId,
  Value<DateTime> createdAt,
});
typedef $$BookmarksTableUpdateCompanionBuilder = BookmarksCompanion Function({
  Value<int> id,
  Value<int> movieId,
  Value<int> userId,
  Value<DateTime> createdAt,
});

class $$BookmarksTableFilterComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get movieId => $composableBuilder(
      column: $table.movieId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$BookmarksTableOrderingComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get movieId => $composableBuilder(
      column: $table.movieId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$BookmarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get movieId =>
      $composableBuilder(column: $table.movieId, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BookmarksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BookmarksTable,
    Bookmark,
    $$BookmarksTableFilterComposer,
    $$BookmarksTableOrderingComposer,
    $$BookmarksTableAnnotationComposer,
    $$BookmarksTableCreateCompanionBuilder,
    $$BookmarksTableUpdateCompanionBuilder,
    (Bookmark, BaseReferences<_$AppDatabase, $BookmarksTable, Bookmark>),
    Bookmark,
    PrefetchHooks Function()> {
  $$BookmarksTableTableManager(_$AppDatabase db, $BookmarksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BookmarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BookmarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BookmarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> movieId = const Value.absent(),
            Value<int> userId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              BookmarksCompanion(
            id: id,
            movieId: movieId,
            userId: userId,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int movieId,
            required int userId,
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              BookmarksCompanion.insert(
            id: id,
            movieId: movieId,
            userId: userId,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BookmarksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BookmarksTable,
    Bookmark,
    $$BookmarksTableFilterComposer,
    $$BookmarksTableOrderingComposer,
    $$BookmarksTableAnnotationComposer,
    $$BookmarksTableCreateCompanionBuilder,
    $$BookmarksTableUpdateCompanionBuilder,
    (Bookmark, BaseReferences<_$AppDatabase, $BookmarksTable, Bookmark>),
    Bookmark,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$MoviesTableTableManager get movies =>
      $$MoviesTableTableManager(_db, _db.movies);
  $$MovieDetailsTableTableTableManager get movieDetailsTable =>
      $$MovieDetailsTableTableTableManager(_db, _db.movieDetailsTable);
  $$GenresTableTableTableManager get genresTable =>
      $$GenresTableTableTableManager(_db, _db.genresTable);
  $$MovieGenresTableTableTableManager get movieGenresTable =>
      $$MovieGenresTableTableTableManager(_db, _db.movieGenresTable);
  $$ProductionCompaniesTableTableTableManager get productionCompaniesTable =>
      $$ProductionCompaniesTableTableTableManager(
          _db, _db.productionCompaniesTable);
  $$MovieCompaniesTableTableTableManager get movieCompaniesTable =>
      $$MovieCompaniesTableTableTableManager(_db, _db.movieCompaniesTable);
  $$SpokenLanguagesTableTableTableManager get spokenLanguagesTable =>
      $$SpokenLanguagesTableTableTableManager(_db, _db.spokenLanguagesTable);
  $$MovieLanguagesTableTableTableManager get movieLanguagesTable =>
      $$MovieLanguagesTableTableTableManager(_db, _db.movieLanguagesTable);
  $$BookmarksTableTableManager get bookmarks =>
      $$BookmarksTableTableManager(_db, _db.bookmarks);
}
