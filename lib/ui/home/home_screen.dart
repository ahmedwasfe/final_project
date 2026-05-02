import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F5F5),

      // 🔥 Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.swap_horiz), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ""),
          BottomNavigationBarItem(icon: CircleAvatar(radius: 10), label: ""),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// 🔥 Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Good Morning",
                            style: TextStyle(color: Colors.grey)),
                        SizedBox(height: 5),
                        Text("Rafatul Islam",
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Icon(Icons.notifications_none)
                  ],
                ),

                SizedBox(height: 20),

                /// 🔥 Featured Cards
                SizedBox(
                  height: 150,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      buildBanner(
                          "Recommended\nRecipe Today",
                          "https://images.unsplash.com/photo-1504674900247-0877df9cc836"),
                      buildBanner(
                          "Fresh Food\nDelivery",
                          "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                /// 🔥 Categories
                sectionTitle("Categories"),
                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    buildCategory(Icons.local_florist),
                    buildCategory(Icons.set_meal),
                    buildCategory(Icons.local_drink),
                    buildCategory(Icons.fastfood),
                  ],
                ),

                SizedBox(height: 20),

                /// 🔥 Trending Deals
                sectionTitle("Trending Deals"),
                SizedBox(height: 10),

                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.75,
                  children: [
                    buildProduct("Avocado", "\$6.7",
                        "https://images.unsplash.com/photo-1580910051074-3eb694886505"),
                    buildProduct("Broccoli", "\$8.7",
                        "https://images.unsplash.com/photo-1584270354949-c26b0d5b4a0c"),
                    buildProduct("Tomatoes", "\$4.9",
                        "https://images.unsplash.com/photo-1567306226416-28f0efdc88ce"),
                    buildProduct("Grapes", "\$7.2",
                        "https://images.unsplash.com/photo-1519681393784-d120267933ba"),
                  ],
                ),

                SizedBox(height: 20),

                /// 🔥 More Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: Text("More"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 🔥 Widgets

  Widget sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Icon(Icons.arrow_forward)
      ],
    );
  }

  Widget buildBanner(String title, String image) {
    return Container(
      width: 250,
      margin: EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.6), Colors.transparent],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            title,
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      ),
    );
  }

  Widget buildCategory(IconData icon) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(icon, color: Colors.purple),
    );
  }

  Widget buildProduct(String name, String price, String image) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // ❤️ Favorite
          Positioned(
            top: 10,
            left: 10,
            child: Icon(Icons.favorite_border, color: Colors.white),
          ),

          // 🔥 Info
          Positioned(
            bottom: 10,
            left: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
                Text(price, style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}