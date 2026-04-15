import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinefolk/features/movies/presentation/screens/movies_list_screen.dart';
import 'package:cinefolk/features/users/domain/users_entity.dart';
import 'package:cinefolk/features/users/presentation/providers/user_provider.dart';
import 'package:cinefolk/features/users/presentation/screens/add_user_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UsersListScreen extends ConsumerStatefulWidget {
  const UsersListScreen({super.key});

  @override
  ConsumerState<UsersListScreen> createState() => _UsersListScreenState();
}

class _UsersListScreenState extends ConsumerState<UsersListScreen> {
  final scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(fetchUserProvider)();
    });
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 100) {
        ref.read(fetchUserProvider)();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final usesListWatch = ref.watch(watchUserProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Users List")),
      body: RefreshIndicator(
        onRefresh: ()async{
          ref.invalidate(watchUserProvider);
          ref.read(fetchUserProvider)();
        },
        child: Center(
          child: StreamBuilder<List<UserEntity>>(
            stream: usesListWatch(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text('Some Error Occured ${snapshot.error}');
              }
              if (snapshot.data == null || snapshot.data!.isEmpty) {
                return Text("Users Not found");
              }
              final users = snapshot.data ?? [];
              return ListView.builder(
                controller: scrollController,
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return ListTile(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=> MoviesListScreen(userId: user.id)));
                    },
                    minTileHeight: MediaQuery.of(context).size.height / 7,
                    title: Text(user.name),
                    leading: CachedNetworkImage(
                      imageUrl: user.avatarUrl ?? '',
                      placeholder: (context, url) => CircularProgressIndicator(),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(onPressed: (){
        Navigator.of(context).push(MaterialPageRoute(builder: (context)=> AddUserScreen()));
      }, label: Text('Add User')),
    );
  }
}
