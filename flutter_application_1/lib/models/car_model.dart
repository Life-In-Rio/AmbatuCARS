class CarModel {
  final int id;
  final String car;
  final String model;
  final String color;
  final int year;
  final String vin;
  final String price;
  final bool availability;

  CarModel({
    required this.id,
    required this.car,
    required this.model,
    required this.color,
    required this.year,
    required this.vin,
    required this.price,
    required this.availability,
  });

  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      id: json['id'],
      car: json['car'],
      model: json['car_model'],
      color: json['car_color'],
      year: json['car_model_year'],
      vin: json['car_vin'],
      price: json['price'],
      availability: json['availability'],
    );
  }
}