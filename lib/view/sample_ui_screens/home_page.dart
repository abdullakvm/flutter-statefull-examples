import 'package:architecture_ex/view/sample_ui_screens/grid_display.dart';
import 'package:flutter/material.dart';

class Homepageofui extends StatefulWidget {
  const Homepageofui({super.key});

  @override
  State<Homepageofui> createState() => _HomepageofuiState();
}

class _HomepageofuiState extends State<Homepageofui> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Discover",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            Icon(Icons.notifications_on, color: Colors.black),
            SizedBox(width: 20),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(
              100,
            ), // Height for search + tabs
            child: Column(
              children: [
                // Search bar
                Padding(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 8,
                    bottom: 8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search anithing",
                            prefixIcon: const Icon(
                              Icons.search,
                              color: Colors.black,
                            ),
                            filled: true,
                            fillColor: Colors.transparent,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        style: ButtonStyle(
                          foregroundColor: WidgetStatePropertyAll(Colors.white),
                          backgroundColor: WidgetStatePropertyAll(Colors.black),
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        onPressed: () {},
                        icon: Icon(Icons.sort_sharp),
                      ),
                    ],
                  ),
                ),

                // Tab bar
                Padding(
                  padding: const EdgeInsets.only(right: 20, left: 20),
                  child: TabBar(
                    labelColor: Colors.white, // text color of selected tab
                    unselectedLabelColor:
                        Colors.black, // text color of unselected tabs
                    indicator: BoxDecoration(
                      color: Colors.black, // background for selected tab
                      borderRadius: BorderRadius.circular(10), // rounded edges
                    ),
                    indicatorSize:
                        TabBarIndicatorSize.tab, // indicator covers whole tab
                    dividerColor: Colors.transparent,
                    overlayColor: WidgetStateProperty.all(Colors.transparent),

                    tabs: const [
                      Tab(text: "Home"),
                      Tab(text: "Explore"),
                      Tab(text: "Profile"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(children: [Gridshow(),Gridshow(),Gridshow()]),
      ),
    );
  }
}
