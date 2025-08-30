import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/services_data.dart';
import '../widgets/service_card.dart';
import 'service_detail_screen.dart';
import 'reservations_screen.dart';
import '../providers/user_provider.dart';
import 'login_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';
  bool sortByName = true;
  bool _isLoading = false;
  String selectedCategory = "Tous";

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat(reverse: true);
    _fadeAnimation = Tween<double>(
      begin: 0.6,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    searchController.dispose();
    super.dispose();
  }

  List servicesList() {
    // ✅ Génère automatiquement les catégories depuis les services
    final categories = services.map((s) => s.category).toSet().toList();

    // ✅ Filtre par recherche
    List filtered =
        services
            .where(
              (s) => s.name.toLowerCase().contains(searchQuery.toLowerCase()),
            )
            .toList();

    // ✅ Filtre par catégorie
    if (selectedCategory != "Tous") {
      filtered = filtered.where((s) => s.category == selectedCategory).toList();
    }

    // ✅ Tri
    filtered.sort(
      (a, b) =>
          sortByName ? a.name.compareTo(b.name) : b.name.compareTo(a.name),
    );

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final displayedServices = servicesList();

    // ✅ Liste des catégories (Tous + auto depuis services_data)
    final categories = ["Tous", ...services.map((s) => s.category).toSet()];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          "Accueil",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [Shadow(blurRadius: 6, color: Colors.black26)],
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          // 🔹 Favoris
          IconButton(
            icon: Icon(Icons.favorite, color: Colors.pinkAccent),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FavoritesScreen()),
              );
            },
          ),
          // 🔹 Mes Réservations
          IconButton(
            icon: Icon(Icons.list, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ReservationsScreen()),
              );
            },
          ),
          // 🔹 Tri
          IconButton(
            icon: Icon(
              sortByName ? Icons.sort_by_alpha : Icons.sort,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() {
                sortByName = !sortByName;
              });
            },
          ),
          // 🔹 Logout
          IconButton(
            icon: Icon(Icons.logout, color: Colors.redAccent),
            onPressed: () async {
              final userProvider = Provider.of<UserProvider>(
                context,
                listen: false,
              );
              await userProvider.logout();

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(120),
          child: Column(
            children: [
              // ✅ Barre de recherche
              Padding(
                padding: EdgeInsets.all(10),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white24, width: 1),
                  ),
                  child: TextField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Rechercher un service...',
                      hintStyle: TextStyle(color: Colors.white70),
                      prefixIcon: Icon(Icons.search, color: Colors.white70),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ),
              // ✅ Dropdown Catégories
              // Juste après la barre de recherche dans ton AppBar :
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 6,
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children:
                        categories.map((cat) {
                          final isSelected = selectedCategory == cat;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedCategory = cat;
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 6),
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    isSelected ? Colors.white : Colors.white24,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color:
                                      isSelected
                                          ? Colors.blueAccent
                                          : Colors.white54,
                                  width: 1.5,
                                ),
                              ),
                              child: Text(
                                cat,
                                style: TextStyle(
                                  color:
                                      isSelected
                                          ? Colors.blueAccent
                                          : Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                ),
              ),

              SizedBox(height: 8),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          // Dégradé en background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4A90E2), Color(0xFF50E3C2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Liste des services
          Padding(
            padding: EdgeInsets.only(top: 140),
            child:
                _isLoading
                    ? Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                    : displayedServices.isEmpty
                    ? FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 80,
                            color: Colors.white70,
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Aucun service trouvé",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    )
                    : ListView.builder(
                      padding: EdgeInsets.all(12),
                      itemCount: displayedServices.length,
                      itemBuilder: (context, index) {
                        final service = displayedServices[index];
                        return AnimatedOpacity(
                          duration: Duration(milliseconds: 500),
                          opacity: 1,
                          child: ServiceCard(
                            service: service,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) =>
                                          ServiceDetailScreen(service: service),
                                ),
                              );
                            },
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
