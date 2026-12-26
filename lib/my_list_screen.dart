import 'package:material_ui/material_ui.dart';
import 'package:netflix_clone/movie_data.dart';

class MyListScreen extends StatefulWidget {
  const MyListScreen({super.key});

  @override
  State<MyListScreen> createState() => _MyListScreenState();
}

class _MyListScreenState extends State<MyListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text("My List"),
      ),

      body: Column(
        children: [
          Expanded(
            child: MovieData.myList.isEmpty
                ? Center(
                    child: Text(
                      "Your list is empty",
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemCount: MovieData.myList.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: ListTile(
                          trailing: IconButton(
                            onPressed: () {
                              setState(() {
                                MovieData.myList.removeAt(index);
                              });
                            },
                            icon: Icon(Icons.delete, color: Colors.red),
                          ),
                          title: Text(MovieData.myList[index]["title"]!),
                          subtitle: Text(
                            "Movie • Available to watch",
                            style: TextStyle(color: Colors.white54),
                          ),
                          titleTextStyle: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.asset(
                              MovieData.myList[index]["image"]!,
                              width: 90,
                              height: 110,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
