import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // قائمة البيانات لمحاكاة التصميم
    final List<Map<String, dynamic>> categories = [
      {'name': 'Fruits', 'items': '87 Items', 'icon': Icons.apple, 'color': Color(0xFFFFCC5F), 'isSelected': true},
      {'name': 'Vegetables', 'items': '27 Items', 'icon': Icons.psychology_outlined, 'color': Colors.white, 'isSelected': false},
      {'name': 'Mushroom', 'items': '37 Items', 'icon': Icons.bakery_dining, 'color': Colors.white, 'isSelected': false},
      {'name': 'Dairy', 'items': '47 Items', 'icon': Icons.local_drink, 'color': Colors.white, 'isSelected': false},
      {'name': 'Oats', 'items': '17 Items', 'icon': Icons.set_meal, 'color': Colors.white, 'isSelected': false},
      {'name': 'Bread', 'items': '22 Items', 'icon': Icons.breakfast_dining, 'color': Colors.white, 'isSelected': false},
      {'name': 'Rice', 'items': '12 Items', 'icon': Icons.rice_bowl, 'color': Colors.white, 'isSelected': false},
      {'name': 'Egg', 'items': '120 Items', 'icon': Icons.egg_alt, 'color': Colors.white, 'isSelected': false},
    ];

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5), // خلفية رمادية فاتحة جداً نفس الصورة
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: Colors.black),
        title: Text("Categories", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // عنصرين في كل سطر
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 0.9, // للتحكم في طول وعرض الكارت
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return _buildCategoryCard(
              name: categories[index]['name'],
              items: categories[index]['items'],
              icon: categories[index]['icon'],
              isSelected: categories[index]['isSelected'],
            );
          },
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // Widget مخصص لكل كارت تصنيف
  Widget _buildCategoryCard({required String name, required String items, required IconData icon, bool isSelected = false}) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? Color(0xFFFFCC5F) : Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // هنا يفضل استخدام SvgPicture.asset إذا كانت لديك أيقونات مخصصة
          Icon(icon, size: 50, color: isSelected ? Colors.black : Colors.orange),
          SizedBox(height: 10),
          Text(
            name,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.black : Colors.orange.shade900,
            ),
          ),
          Text(
            items,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? Colors.black54 : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // شريط التنقل السفلي
  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.orange,
      unselectedItemColor: Colors.grey,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.swap_horiz), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ""),
        BottomNavigationBarItem(icon: CircleAvatar(radius: 12, backgroundImage: NetworkImage('https://via.placeholder.com/150')), label: ""),
      ],
    );
  }
}