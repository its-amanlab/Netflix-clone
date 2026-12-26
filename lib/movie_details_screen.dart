import 'package:material_ui/material_ui.dart';
import 'package:netflix_clone/movie_data.dart';
import 'package:netflix_clone/player_screen.dart';

class MovieDetailsScreen extends StatefulWidget {
  final String movieTitle;
  final String movieImage;

  const MovieDetailsScreen({
    super.key,
    required this.movieTitle,
    required this.movieImage,
  });

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  final Map<String, Map<String, String>> movieDetails = {
    "Avatar: Fire and Ash": {
      "year": "2025",
      "genre": "Sci-Fi / Adventure",
      "duration": "3h 17m",
      "description": "Jake Sully and Neytiri face a new threat on Pandora as they encounter a dangerous new Na'vi tribe.",
    },
    "John Wick": {
      "year": "2014",
      "genre": "Action / Thriller",
      "duration": "1h 41m",
      "description": "An ex-hitman comes out of retirement to track down the gangsters who took everything from him.",
    },
    "Inception": {
      "year": "2010",
      "genre": "Sci-Fi / Thriller",
      "duration": "2h 28m",
      "description": "A skilled thief enters people's dreams to steal secrets and attempts an impossible mission.",
    },
    "Sinners": {
      "year": "2025",
      "genre": "Horror / Thriller",
      "duration": "2h 17m",
      "description": "Twin brothers return home hoping for a fresh start, only to discover a terrifying evil.",
    },
    "The Dark Knight": {
      "year": "2008",
      "genre": "Action / Crime",
      "duration": "2h 32m",
      "description": "Batman faces the Joker, a criminal mastermind who brings chaos to Gotham City.",
    },
    "Wednesday": {
      "year": "2022",
      "genre": "Mystery / Comedy",
      "duration": "Series",
      "description": "Wednesday Addams investigates mysterious events at Nevermore Academy.",
    },
    "Money Heist": {
      "year": "2017",
      "genre": "Crime / Thriller",
      "duration": "Series",
      "description": "A criminal mastermind leads a group of robbers in an ambitious plan to pull off major heists.",
    },
    "Squid Game": {
      "year": "2021",
      "genre": "Thriller / Drama",
      "duration": "Series",
      "description": "Hundreds of desperate contestants compete in mysterious games for a life-changing prize.",
    },
    "Stranger Things": {
      "year": "2016",
      "genre": "Sci-Fi / Horror",
      "duration": "Series",
      "description": "A group of friends uncover supernatural mysteries in their small town.",
    },
    "The Shawshank Redemption": {
      "year": "1994",
      "genre": "Drama",
      "duration": "2h 22m",
      "description": "Two imprisoned men form a powerful friendship while finding hope behind prison walls.",
    },
    "Spider-Man: No Way Home": {
      "year": "2021",
      "genre": "Action / Adventure",
      "duration": "2h 28m",
      "description": "Peter Parker asks Doctor Strange for help after his identity as Spider-Man is revealed.",
    },
    "The Godfather": {
      "year": "1972",
      "genre": "Crime / Drama",
      "duration": "2h 55m",
      "description": "The aging head of a powerful crime family transfers control to his reluctant son.",
    },
    "The Kardashians": {
      "year": "2022",
      "genre": "Reality TV",
      "duration": "Series",
      "description": "Follow the lives, relationships and everyday experiences of the Kardashian-Jenner family.",
    },
    "Game of Thrones": {
      "year": "2011",
      "genre": "Fantasy / Drama",
      "duration": "Series",
      "description": "Noble families fight for control of the Iron Throne in a world filled with political conflict.",
    },
    "Breaking Bad": {
      "year": "2008",
      "genre": "Crime / Drama",
      "duration": "Series",
      "description": "A chemistry teacher turns to crime after receiving a life-changing diagnosis.",
    },
    "Wild 'N Out": {
      "year": "2005",
      "genre": "Comedy / Game Show",
      "duration": "Series",
      "description": "Comedians compete in improvisational games, battles and hilarious challenges.",
    },
    "Extraction 2": {
      "year": "2023",
      "genre": "Action / Thriller",
      "duration": "2h 2m",
      "description": "Tyler Rake returns for another dangerous rescue mission.",
    },
  };

  final List<Map<String, String>> recommendations = [
    {"title": "John Wick", "image": "assets/john_wick.jpg"},
    {"title": "Inception", "image": "assets/Inception.jpeg"},
    {"title": "The Dark Knight", "image": "assets/The_Dark_Knight.jpeg"},
    {"title": "Avatar: Fire and Ash", "image": "assets/avatar.jpeg"},
    {"title": "Sinners", "image": "assets/Sinners.jpg"},
  ];

  bool get isInMyList {
    return MovieData.myList.any((movie) => movie["title"] == widget.movieTitle);
  }

  void toggleMyList() {
    setState(() {
      if (isInMyList) {
        MovieData.myList.removeWhere(
          (movie) => movie["title"] == widget.movieTitle,
        );
      } else {
        MovieData.myList.add({
          "title": widget.movieTitle,
          "image": widget.movieImage,
        });
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isInMyList ? "Added to My List" : "Removed from My List"),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void openMovie(String title, String image) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            MovieDetailsScreen(movieTitle: title, movieImage: image),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final details =
        movieDetails[widget.movieTitle] ??
        {
          "year": "2025",
          "genre": "Entertainment",
          "duration": "Movie / Series",
          "description":
              "Discover more about ${widget.movieTitle} and enjoy this title on your Netflix-style experience.",
        };

    final movieRecommendations = recommendations
        .where((movie) => movie["title"] != widget.movieTitle)
        .toList();

    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            expandedHeight: 320,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(widget.movieImage, fit: BoxFit.cover),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.95),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 25,
                    child: Text(
                      widget.movieTitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.movie, color: Colors.red, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        details["year"]!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Text(
                          details["genre"]!,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Text(
                    details["duration"]!,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PlayerScreen(
                              movieTitle: widget.movieTitle,
                              movieImage: widget.movieImage,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.play_arrow),
                          SizedBox(width: 8),
                          Text(
                            "Play",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: toggleMyList,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[850],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(isInMyList ? Icons.check : Icons.add),
                          const SizedBox(width: 8),
                          Text(
                            isInMyList
                                ? "Remove from My List"
                                : "Add to My List",
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "About this title",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    details["description"]!,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "More Like This",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: movieRecommendations.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.7,
                        ),
                    itemBuilder: (context, index) {
                      final movie = movieRecommendations[index];

                      return GestureDetector(
                        onTap: () {
                          openMovie(movie["title"]!, movie["image"]!);
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            movie["image"]!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
