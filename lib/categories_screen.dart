import 'package:material_ui/material_ui.dart';
import 'package:netflix_clone/movie_details_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String selectedCategory = "All";

  final List<Map<String, String>> movies = [
    {
      "title": "Avatar: Fire and Ash",
      "image": "assets/avatar.jpeg",
      "genre": "Sci-Fi Adventure",
    },
    {
      "title": "John Wick",
      "image": "assets/john_wick.jpg",
      "genre": "Action Thriller",
    },
    {
      "title": "Inception",
      "image": "assets/Inception.jpeg",
      "genre": "Sci-Fi Thriller",
    },
    {
      "title": "Sinners",
      "image": "assets/Sinners.jpg",
      "genre": "Horror Thriller",
    },
    {
      "title": "The Dark Knight",
      "image": "assets/The_Dark_Knight.jpeg",
      "genre": "Action Crime",
    },
  ];

  final List<String> categories = [
    "All",
    "Action",
    "Comedy",
    "Drama",
    "Horror",
    "Sci-Fi",
    "Thriller",
    "Romance",
    "Animation",
  ];

  List<Map<String, String>> get filteredMovies {
    if (selectedCategory == "All") {
      return movies;
    }

    return movies.where((movie) {
      return movie["genre"]!.toLowerCase().contains(
        selectedCategory.toLowerCase(),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(
          "Categories",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page Heading
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              "Explore Movies & Shows",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Category Buttons
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 12),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    selectedColor: Colors.red,
                    backgroundColor: Color(0xFF242424),
                    labelStyle: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    side: BorderSide.none,
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 20),

          // Movie Count
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "${filteredMovies.length} titles",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),

          SizedBox(height: 12),

          // Movie Grid
          Expanded(
            child: filteredMovies.isEmpty
                ? Center(
                    child: Text(
                      "No movies in this category yet.",
                      style: TextStyle(color: Colors.white54, fontSize: 16),
                    ),
                  )
                : GridView.builder(
                    padding: EdgeInsets.all(12),
                    itemCount: filteredMovies.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 18,
                      childAspectRatio: 0.68,
                    ),
                    itemBuilder: (context, index) {
                      final movie = filteredMovies[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MovieDetailsScreen(
                                movieTitle: movie["title"]!,
                                movieImage: movie["image"]!,
                              ),
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.asset(
                                  movie["image"]!,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            SizedBox(height: 8),

                            Text(
                              movie["title"]!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 3),

                            Text(
                              movie["genre"]!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 12,
                              ),
                            ),
                          ],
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
