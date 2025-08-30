class Reservation {
  final String serviceId;
  final String serviceName;
  final String userName;
  final DateTime dateTime;
  final Map<String, dynamic> selectedOffer;

  Reservation({
    required this.serviceId,
    required this.serviceName,
    required this.userName,
    required this.dateTime,
    required this.selectedOffer,
  });
}
