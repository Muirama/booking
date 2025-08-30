import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/services_data.dart';
import '../models/service.dart';
import '../providers/user_provider.dart';
import '../widgets/service_card.dart';
import 'service_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    // ✅ Récupérer les favoris de l'utilisateur connecté
    final favoriteServices =
        services.where((s) => userProvider.isFavorite(s.id)).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Mes Favoris",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body:
          favoriteServices.isEmpty
              ? Center(
                child: Text(
                  "Aucun service en favoris pour le moment ❤️",
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              )
              : ListView.builder(
                padding: EdgeInsets.all(12),
                itemCount: favoriteServices.length,
                itemBuilder: (context, index) {
                  final service = favoriteServices[index];
                  return ServiceCard(
                    service: service,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ServiceDetailScreen(service: service),
                        ),
                      );
                    },
                  );
                },
              ),
    );
  }
}
