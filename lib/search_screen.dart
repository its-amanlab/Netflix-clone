import 'package:material_ui/material_ui.dart';
import 'package:netflix_clone/movie_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  final List<Map<String, String>> movies = [
    {"title": "Avatar: Fire and Ash", "image": "assets/avatar.jpeg"},
    {"title": "John Wick", "image": "assets/john_wick.jpg"},
    {"title": "Inception", "image": "assets/Inception.jpeg"},
    {"title": "Sinners", "image": "assets/Sinners.jpg"},
    {"title": "The Dark Knight", "image": "assets/The_Dark_Knight.jpeg"},
  ];
  List<Map<String, String>> filteredMovies = [];
  void searchMovies(String query) {
    setState(() {
      filteredMovies = movies
          .where(
            (movie) =>
                movie["title"]!.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Search", style: TextStyle(color: Colors.white)),
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: searchMovies,
              decoration: InputDecoration(
                hintStyle: TextStyle(color: Colors.white54),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey.shade700),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.red, width: 1.5),
                ),
                filled: true,
                fillColor: Color(0xFF242424),
                prefixIcon: Icon(Icons.search, color: Colors.white),
                hintText: "search movies and shows",
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: filteredMovies.isEmpty
                  ? Center(
                      child: Text(
                        searchController.text.isEmpty
                            ? "Search for movies and shows"
                            : "No movies found",
                        style: TextStyle(color: Colors.white54),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredMovies.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MovieDetailsScreen(
                                  movieTitle: filteredMovies[index]["title"]!,
                                  movieImage: filteredMovies[index]["image"]!,
                                ),
                              ),
                            );
                          },
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.asset(
                              filteredMovies[index]["image"]!,
                              width: 65,
                              height: 85,
                              fit: BoxFit.cover,
                            ),
                          ),

                          title: Text(
                            filteredMovies[index]["title"]!,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            "Movie • Available to watch",
                            style: TextStyle(color: Colors.white54),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
