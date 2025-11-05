class Vehicle {
 final  String brand;
  final String model;
  final int year;
  final String vehicleid;
  final String delivery;

  Vehicle({required this.brand,required this.model,required this.year,required this.delivery,required this.vehicleid});

  void getDetails() {
    print('Model:&model');
    print('vehicleid:&vehicleid');
    print('year:&year');
    print('delivery:&delivery');
  }
  double calculateCost(int numberOfDays) {
    return dailyRate * numberOfDays;
  }
}

class Car extends Vehicle {
  final int numberOfSeats;
  final bool hasAC;
  final String fuelType;

  Car({
    required super.model,
    required super.vehicleid,
    required super.year,
    required super.delivery,
    required this.numberOfSeats,
    required this.hasAC,
    required this.fuelType,
  });

  }




}
