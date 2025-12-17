import 'package:flutter/material.dart';
import 'restaurant_details_screen.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // --- CATEGORY CARD ---
  Widget _buildCategoryCard(String name, String imagePath) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
              border: Border.all(color: Colors.grey[300]!, width: 1),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // --- RESTAURANT CARD ---
 Widget _buildRestaurantCard(
  BuildContext context,
  String name,
  double rating,
  String type,
  String time,
  String imageUrl,
) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RestaurantDetailsScreen(
            name: name,
            image: imageUrl,
            rating: rating,
            type: type,
            time: time,
          ),
        ),
      );
    },
    child: Card(
      color: Colors.white,
      elevation: 3,
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Container(
            height: 140,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
              image: DecorationImage(
                image: AssetImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star_border, color: Colors.amber, size: 20),
                    const SizedBox(width: 4),
                    Text(rating.toString()),
                    const SizedBox(width: 16),
                    Text(type),
                    const Spacer(),
                    Text(time),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0, 
        toolbarHeight: 50,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: Colors.grey[300],
            height: 1.0,
            ),
          ),
        flexibleSpace: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Icon(Icons.menu, color: Colors.black, size: 20),
                    Text(
                      "FlavorDash",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(width: 20),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      
      // BODY
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            
            // Search Bar
            Container(
              margin: const EdgeInsets.all(10),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Rechercher un restaurant...',
                  hintStyle: TextStyle(color: Colors.grey[600]),
                  filled: true,
                  fillColor: const Color(0xFFF2F2F2),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(14)),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                  prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
                ),
                style: TextStyle(fontSize: 14, color: Colors.black),
              ),
            ),
            
            // Titre "Explore Categories"
            const Padding(
              padding: EdgeInsets.only(left: 20, top: 10, bottom: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Explore Categories",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            
            // Catégories défilables
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                children: [
                  _buildCategoryCard("Drink", "assets/imag/drink.png"),
                  const SizedBox(width: 15),
                  _buildCategoryCard("Cake", "assets/imag/cake.png"),
                  const SizedBox(width: 15),
                  _buildCategoryCard("Pizza", "assets/imag/pizza.png"),
                  const SizedBox(width: 15),
                  _buildCategoryCard("Burger", "assets/imag/burger.png"),
                  const SizedBox(width: 15),
                  _buildCategoryCard("Sushi", "assets/imag/sushi1.png"),
                ],
              ),
            ),
            
            // Carte promotionnelle avec Stack
            Card(
              color: Colors.white,
              margin: const EdgeInsets.all(10),
              shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              ),
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Stack(
                  children: [
                    // Image de fond
                    Container(
                      height: 180,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(15),
                        ),
                        image: DecorationImage(
                          image: AssetImage("assets/imag/burger.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    
                    // Overlay semi-transparent
                    Container(
                      height: 180,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.7),
                            Colors.black.withOpacity(0.3),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    
                    // Contenu superposé (texte + bouton)
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Titre principal
                          const Text(
                            "Unlock Delicious Deals!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          
                          const SizedBox(height: 5),
                          
                          // Description
                          const Text(
                            "Get up to 30% off on your first order.",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                          
                          const SizedBox(height: 15),
                          
                          ElevatedButton(
                            onPressed: () {
                              print('Order Now clicked!');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4CAF50),
                              foregroundColor: Colors.white,
                              minimumSize: const Size(120, 40),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                ),
                              elevation: 3,
                              shadowColor: Colors.black.withOpacity(0.3),
                              ),
                              child: const Text(
                                "Order Now",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            
            const SizedBox(height: 4),
            
            // Titre "Popular Restaurants"
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Popular Restaurants",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            
            // Restaurants
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildRestaurantCard(
                    context,
                    "Mama Mia Pizzeria",
                    4.8,
                    "Italian",
                    "30-45 min",
                    "assets/imag/pizza.png",
                  ),
                  const SizedBox(height: 10),
                  _buildRestaurantCard(
                    context,
                    "Burger Haven",
                    4.5,
                    "American",
                    "20-35 min",
                    "assets/imag/burger.png",
                  ),
                  const SizedBox(height: 10),
                  _buildRestaurantCard(
                    context,
                    "Sushi Zen",
                    4.7,
                    "Japanese",
                    "25-40 min",
                    "assets/imag/sushi.png",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      
      // FOOTER
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: 0,
        onTap: (index) {
          print('Onglet sélectionné: $index');
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
    ); 
  }
}