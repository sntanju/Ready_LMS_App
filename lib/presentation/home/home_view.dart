import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  int currentIndex = 0;

  final List<Map<String, dynamic>> items = [
    {"icon": Icons.home_outlined, "label": "Home"},
    {"icon": Icons.video_camera_back_outlined, "label": "Courses"},
    {"icon": Icons.people_alt_outlined, "label": "Instructors"},
    {"icon": Icons.bar_chart, "label": "Activities"},
    {"icon": Icons.settings_outlined, "label": "Settings"},
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 10),

              /// Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 18,
                        backgroundImage: AssetImage("assets/images/lmsLogo.png",),
                      ),
                      SizedBox(width: 10,),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello, Fahmida",
                            style: TextStyle(
                                fontSize: 16),
                          ),
                          //SizedBox(height: 4),
                          Text(
                            "Browse or search your course",
                            style: TextStyle(color: Colors.grey),
                          ),
                    ],
                  ),

                    ],
                  ),
                  Row(children: [
                    Icon(Icons.shopping_cart_outlined),
                    SizedBox(width: 6,),
                    Icon(Icons.notifications_outlined),
                  ],),

                ],
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 8),
                          Text("Search", style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.tune, color: Colors.grey),
                  )
                ],
              ),
              const SizedBox(height: 20),

              /// Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Discounted Courses",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Discount 50% for the first purchases",
                            style: TextStyle(color: Colors.white70),
                          ),
                          SizedBox(height: 10),
                          ElevatedButton(onPressed: (){}, child: Text(
                            "Purchase Now",
                            style: TextStyle(
                                fontWeight: FontWeight.bold),
                          ), ),

                        ],
                      ),
                    ),
                    Image.asset(
                      "assets/images/lmsLogo.png",
                      height: 80,
                    )
                  ],
                ),
              ),
              const SizedBox(height: 20),

              /// Section Title
              _sectionTitle("Top Rated Courses"),
              const SizedBox(height: 10),

              /// Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _chip("All", false),
                    _chip("UX Design", true),
                    _chip("Python", false),
                    _chip("Flutter", false),
                    _chip("React", false),
                    _chip("React Native", false),
                    _chip("Kotlin", false),
                  ],
                ),
              ),
              const SizedBox(height: 15),

              /// Course List
              _courseCard(),
              _courseCard(),
              const SizedBox(height: 10),

              Text("Show More", style: TextStyle(color: Colors.blue)),
              const SizedBox(height: 20),

              /// Free Courses
              _sectionTitle("Free Courses"),
              const SizedBox(height: 10),

              /// Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _chip("All", false),
                    _chip("UX Design", true),
                    _chip("Python", false),
                    _chip("Flutter", false),
                    _chip("React", false),
                    _chip("React Native", false),
                    _chip("Kotlin", false),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              _courseCard(),

            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(items.length, (index) {
            final isSelected = currentIndex == index;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    currentIndex = index;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF2563EB) // blue
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      Icon(
                        items[index]["icon"],
                        color: isSelected ? Colors.white : Colors.grey,
                        size: 22,
                      ),

                      const SizedBox(height: 4),

                      Text(
                        items[index]["label"],
                        style: TextStyle(
                          fontSize: 11,
                          color: isSelected ? Colors.white : Colors.grey,
                          fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  /// Section Title
  Widget _sectionTitle(String title) {
    return Row(
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  /// Category Chip
  Widget _chip(String text, bool selected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      decoration: BoxDecoration(
        color: selected ? Color(0xFF2563EB) : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : Colors.black,
        ),
      ),
    );
  }

  /// Course Card
  Widget _courseCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(12),
            ),
            child: Image.asset(
              "assets/images/onboarding1.png",
              width: double.infinity,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Design | Sofia",
                      style: TextStyle(
                        color: Color(0xFF2563EB),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "24 hrs",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                const Text(
                  "UI/UX Design for Business",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "\$20.00",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, size: 14, color: Colors.orange),
                        SizedBox(width: 4),
                        Text(
                          "4.5 ",
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          "(450 reviews)",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}