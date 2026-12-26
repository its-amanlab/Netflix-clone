
import 'package:material_ui/material_ui.dart';
import 'package:netflix_clone/screens/home_screen.dart';

class ProfileSelectionScreen extends StatelessWidget {
  const ProfileSelectionScreen({super.key});

  final List<Map<String, dynamic>> profiles = const [
    {
      "name": "Aman",
      "color": Color(0xFF008CBA),
      "icon": Icons.person,
    },
    {
      "name": "Kids",
      "color": Color(0xFF00A86B),
      "icon": Icons.child_care,
    },
    {
      "name": "Family",
      "color": Color(0xFFE50914),
      "icon": Icons.people,
    },
    {
      "name": "Guest",
      "color": Color(0xFF8E44AD),
      "icon": Icons.face,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;

            final crossAxisCount = screenWidth >= 700 ? 4 : 2;

            final avatarSize =
                (screenWidth / crossAxisCount * 0.48)
                    .clamp(80.0, 130.0);

            final spacing = screenWidth < 360 ? 20.0 : 35.0;

            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth < 400 ? 20 : 40,
                ),
                child: Column(
                  children: [
                    SizedBox(height: spacing),

                    // Netflix logo
                    const Text(
                      "NETFLIX",
                      style: TextStyle(
                        color: Color(0xFFE50914),
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 3,
                      ),
                    ),

                    SizedBox(height: spacing * 1.5),

                    // Heading
                    const Text(
                      "Who's watching?",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: spacing),

                    // Profiles grid
                    GridView.builder(
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(),
                      itemCount: profiles.length,
                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: spacing,
                        mainAxisSpacing: spacing,
                        childAspectRatio: 0.9,
                      ),
                      itemBuilder: (context, index) {
                        final profile = profiles[index];

                        return GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const HomeScreen(),
                              ),
                            );
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width: avatarSize,
                                height: avatarSize,
                                decoration: BoxDecoration(
                                  color: profile["color"],
                                  borderRadius:
                                      BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  profile["icon"],
                                  color: Colors.white,
                                  size: avatarSize * 0.6,
                                ),
                              ),

                              const SizedBox(height: 12),

                              Text(
                                profile["name"],
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    SizedBox(height: spacing),

                    // Add profile
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Add Profile feature coming soon!",
                            ),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Container(
                            width: 55,
                            height: 55,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.white54,
                                width: 2,
                              ),
                              borderRadius:
                                  BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 35,
                            ),
                          ),

                          const SizedBox(height: 10),

                          const Text(
                            "Add Profile",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: spacing * 1.5),

                    // Manage profiles
                    Padding(
                      padding: const EdgeInsets.only(bottom: 25),
                      child: OutlinedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Manage Profiles coming soon!",
                              ),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.edit,
                          color: Colors.white70,
                        ),
                        label: const Text(
                          "Manage Profiles",
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: Colors.white38,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
