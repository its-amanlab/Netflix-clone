import 'package:material_ui/material_ui.dart';
import 'package:netflix_clone/movie_details_screen.dart';
import 'package:netflix_clone/my_list_screen.dart';
import 'package:netflix_clone/search_screen.dart';
import 'package:netflix_clone/categories_screen.dart';
import 'package:netflix_clone/player_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void openMovie(BuildContext context, String title, String image) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            MovieDetailsScreen(movieTitle: title, movieImage: image),
      ),
    );
  }

  Widget moviePoster(
    BuildContext context,
    String title,
    String image, {
    double leftMargin = 0,
  }) {
    return GestureDetector(
      onTap: () => openMovie(context, title, image),
      child: Container(
        width: 110,
        margin: EdgeInsets.only(left: leftMargin, right: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget movieSection(
    BuildContext context,
    String title,
    List<Map<String, String>> movies,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle(title),
        SizedBox(
          height: 150,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: movies.map((movie) {
              return moviePoster(context, movie["title"]!, movie["image"]!);
            }).toList(),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final trendingMovies = [
      {"title": "Avatar: Fire and Ash", "image": "assets/avatar.jpeg"},
      {"title": "John Wick", "image": "assets/john_wick.jpg"},
      {"title": "Wednesday", "image": "assets/wednesday.jpeg"},
      {"title": "Money Heist", "image": "assets/money_heist.jpg"},
      {"title": "Squid Game", "image": "assets/squid_game.jpeg"},
      {"title": "Stranger Things", "image": "assets/stranger_things.jpg"},
    ];

    final topRatedMovies = [
      {
        "title": "The Shawshank Redemption",
        "image": "assets/The_Shawshank_Redemption.jpeg",
      },
      {"title": "The Dark Knight", "image": "assets/The_Dark_Knight.jpeg"},
      {"title": "Inception", "image": "assets/Inception.jpeg"},
      {"title": "Sinners", "image": "assets/Sinners.jpg"},
      {"title": "The Godfather", "image": "assets/The_Godfather.jpeg"},
      {
        "title": "Spider-Man: No Way Home",
        "image": "assets/Spider-Man-No_Way_Home.jpeg",
      },
    ];

    final actionMovies = [
      {"title": "John Wick", "image": "assets/john_wick.jpg"},
      {"title": "Extraction 2", "image": "assets/Extraction_banner.jpeg"},
      {
        "title": "Spider-Man: No Way Home",
        "image": "assets/Spider-Man-No_Way_Home.jpeg",
      },
      {"title": "Avatar: Fire and Ash", "image": "assets/avatar.jpeg"},
      {"title": "Sinners", "image": "assets/Sinners.jpg"},
      {"title": "The Dark Knight", "image": "assets/The_Dark_Knight.jpeg"},
    ];

    final tvShows = [
      {"title": "The Kardashians", "image": "assets/the_kardashians.jpeg"},
      {"title": "Game of Thrones", "image": "assets/game_of_thrones.jpg"},
      {"title": "Breaking Bad", "image": "assets/breaking_bad.jpeg"},
      {"title": "Wild 'N Out", "image": "assets/wildn_out.jpeg"},
    ];

    final mostSearched = [
      {"title": "Avatar: Fire and Ash", "image": "assets/avatar.jpeg"},
      {"title": "John Wick", "image": "assets/john_wick.jpg"},
      {"title": "Inception", "image": "assets/Inception.jpeg"},
      {"title": "The Dark Knight", "image": "assets/The_Dark_Knight.jpeg"},
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.only(top: 25, left: 20, right: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "NETFLIX",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SearchScreen(),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.search,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),

            // NAVIGATION
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const Text(
                    "Home",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text("TV Shows", style: TextStyle(color: Colors.white)),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CategoriesScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "Movies",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MyListScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "My List",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            // EXTRACTION BANNER
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 250,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/Extraction_banner.jpeg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 250,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withValues(alpha: 0.7),
                        Colors.transparent,
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 100,
                  child: const Text(
                    "EXTRACTION 2",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const Positioned(
                  left: 20,
                  bottom: 65,
                  child: Text(
                    "Tyler Rake returns for another dangerous rescue mission.",
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 10,
                  child: Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PlayerScreen(
                                movieTitle: "Extraction 2",
                                movieImage: "assets/Extraction_banner.jpeg",
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [Icon(Icons.play_arrow), Text("Play")],
                        ),
                      ),
                      const SizedBox(width: 15),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MyListScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                          foregroundColor: Colors.white,
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [Icon(Icons.add), Text("My List")],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // MOVIE SECTIONS
            movieSection(context, "Trending Now", trendingMovies),
            movieSection(context, "Top Rated", topRatedMovies),
            movieSection(context, "Action & Adventure", actionMovies),
            movieSection(context, "Popular TV Shows", tvShows),
            movieSection(context, "Most Searched", mostSearched),
          ],
        ),
      ),
    );
  }
}
