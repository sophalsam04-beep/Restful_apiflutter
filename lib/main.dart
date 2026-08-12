import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:demo12/Model/post.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: ScreenPage(),
    );
  }
}


class ScreenPage extends StatefulWidget {
  const ScreenPage({super.key});

  @override
  State<ScreenPage> createState() => _ScreenPageState();
}

class _ScreenPageState extends State<ScreenPage> {

    // using to late for call
  late Future<List<Post>> _postsFuture;

  // using to initState
      @override
  void initState() {
    super.initState();
    _postsFuture = fetchPostTypes();
  }

  @override
  Widget build(BuildContext context) {
        return Scaffold(
          appBar: AppBar(
            title: Text("RESTFUL API"),
          ),

            // using to futureBuilder
          body: FutureBuilder<List<Post>>(
              future: _postsFuture,
              builder: (context, snapshot) {
                  if(snapshot.connectionState == ConnectionState.waiting){
                        return const Center(child: CircularProgressIndicator());
                  } else if(snapshot.hasError){
                        return const Center(child: Text("Error data}"));

                  }else{
                    final post = snapshot.data!;

                      return ListView.builder(
                          itemCount: post.length,
                          itemBuilder: (context, index) => ListTile(
                              title: Text(post[index].title),
                              subtitle: Text(post[index].body),
                          ),
                      );
                  }



              },
          ),
        );
  }
}
