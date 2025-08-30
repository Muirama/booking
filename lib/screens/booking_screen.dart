import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/service.dart';
import '../models/reservation.dart';
import '../providers/user_provider.dart';

class BookingScreen extends StatefulWidget {
  final Service service;
  final Map<String, dynamic> selectedOffer;
  final int? reservationIndex; // index si modification
  final Reservation? existingReservation; // réservation existante

  BookingScreen({
    required this.service,
    required this.selectedOffer,
    this.reservationIndex,
    this.existingReservation,
  });

  @override
  _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime? selectedDate;

  @override
  void initState() {
    super.initState();
    // Si modification → pré-remplir la date
    if (widget.existingReservation != null) {
      selectedDate = widget.existingReservation!.dateTime;
    }
  }

  /// Sélection date + heure
  void _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (date != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(selectedDate ?? DateTime.now()),
      );
      if (time != null) {
        setState(() {
          selectedDate = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  /// Sauvegarder ou mettre à jour
  void _saveBooking() {
    if (selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Veuillez choisir une date et une heure")),
      );
      return;
    }

    final userProvider = Provider.of<UserProvider>(context, listen: false);

    final reservation = Reservation(
      serviceId: widget.service.id,
      serviceName: widget.service.name,
      userName: userProvider.userName!,
      dateTime: selectedDate!,
      selectedOffer: widget.selectedOffer,
    );

    if (widget.reservationIndex != null) {
      // MODIFICATION
      userProvider.updateReservation(widget.reservationIndex!, reservation);
    } else {
      // NOUVELLE RÉSERVATION
      userProvider.addReservation(reservation);
    }

    // Retour direct à l’écran des réservations
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.reservationIndex != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing
              ? "Modifier ${widget.service.name}"
              : "Réserver ${widget.service.name}",
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // Carte service + offre choisie
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: EdgeInsets.all(14),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        widget.service.imageUrl,
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.service.name,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            widget.selectedOffer['title'],
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blueAccent,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "\$${widget.selectedOffer['price']} - ${widget.selectedOffer['duration']} min",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            // Bouton choix date + heure
            ElevatedButton.icon(
              onPressed: _pickDate,
              icon: Icon(Icons.calendar_today),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              label: Text(
                selectedDate == null
                    ? "Choisir date et heure"
                    : DateFormat('yyyy-MM-dd HH:mm').format(selectedDate!),
                style: TextStyle(fontSize: 16),
              ),
            ),

            Spacer(),

            // Bouton confirmation
            ElevatedButton(
              onPressed: _saveBooking,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                isEditing
                    ? "Mettre à jour réservation"
                    : "Confirmer réservation",
                style: TextStyle(fontSize: 17),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
