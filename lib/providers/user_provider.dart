import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/reservation.dart';

class UserProvider extends ChangeNotifier {
  final Map<String, String> _users = {
    "michel": "1234",
    "alice": "abcd",
    "bob": "5678",
  };

  String? _userName; // utilisateur connecté
  List<Reservation> _reservations = [];

  // 🔹 Nouveau : liste d'IDs de services favoris pour l'utilisateur connecté
  List<String> _favoriteServices = [];

  UserProvider() {
    _loadUserSession();
    _loadReservations();
    _loadFavorites();
  }

  String? get userName => _userName;

  // Ne renvoie que les réservations de l'utilisateur connecté
  List<Reservation> get reservations =>
      _reservations.where((r) => r.userName == _userName).toList();

  // Ne renvoie que les favoris de l'utilisateur connecté
  List<String> get favoriteServices => _favoriteServices;

  // -----------------------------
  // 🔹 LOGIN
  Future<bool> login(String username, String password) async {
    if (_users.containsKey(username) && _users[username] == password) {
      _userName = username;
      await _saveUserSession();
      notifyListeners();
      return true;
    }
    return false;
  }

  // 🔹 LOGOUT
  Future<void> logout() async {
    _userName = null;
    _favoriteServices.clear();
    await _clearUserSession();
    notifyListeners();
  }

  // -----------------------------
  // 🔹 FAVORIS
  Future<void> toggleFavorite(String serviceId) async {
    if (_favoriteServices.contains(serviceId)) {
      _favoriteServices.remove(serviceId);
    } else {
      _favoriteServices.add(serviceId);
    }
    await _saveFavorites();
    notifyListeners();
  }

  bool isFavorite(String serviceId) {
    return _favoriteServices.contains(serviceId);
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    // clé unique par utilisateur
    if (_userName != null) {
      await prefs.setStringList('favorites_${_userName!}', _favoriteServices);
    }
  }

  Future<void> _loadFavorites() async {
    if (_userName == null) return;
    final prefs = await SharedPreferences.getInstance();
    _favoriteServices = prefs.getStringList('favorites_${_userName!}') ?? [];
    notifyListeners();
  }

  // -----------------------------
  // 🔹 RESERVATIONS
  Future<void> addReservation(Reservation reservation) async {
    _reservations.add(reservation);
    await _saveReservations();
    notifyListeners();
  }

  Future<void> deleteReservation(int index) async {
    _reservations.removeAt(index);
    await _saveReservations();
    notifyListeners();
  }

  Future<void> updateReservation(int index, Reservation reservation) async {
    _reservations[index] = reservation;
    await _saveReservations();
    notifyListeners();
  }

  // -----------------------------
  // 🔹 SESSION PERSISTANTE
  Future<void> _saveUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('loggedInUser', _userName!);
    await _loadFavorites(); // charger les favoris de l’utilisateur connecté
  }

  Future<void> _clearUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('loggedInUser');
  }

  Future<void> _loadUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString('loggedInUser');
    if (_userName != null) {
      await _loadFavorites();
    }
    notifyListeners();
  }

  // -----------------------------
  // 🔹 SAUVEGARDE / CHARGEMENT RESERVATIONS
  Future<void> _saveReservations() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> resList =
        _reservations
            .map(
              (r) => jsonEncode({
                'serviceId': r.serviceId,
                'serviceName': r.serviceName,
                'userName': r.userName,
                'dateTime': r.dateTime.toIso8601String(),
                'selectedOffer': r.selectedOffer,
              }),
            )
            .toList();
    await prefs.setStringList('reservations', resList);
  }

  Future<void> _loadReservations() async {
    final prefs = await SharedPreferences.getInstance();
    final resList = prefs.getStringList('reservations') ?? [];
    _reservations =
        resList.map((r) {
          final data = jsonDecode(r);
          return Reservation(
            serviceId: data['serviceId'],
            serviceName: data['serviceName'],
            userName: data['userName'],
            dateTime: DateTime.parse(data['dateTime']),
            selectedOffer: Map<String, dynamic>.from(data['selectedOffer']),
          );
        }).toList();
    notifyListeners();
  }
}
