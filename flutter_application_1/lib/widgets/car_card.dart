import 'package:flutter/material.dart';
import '../models/car_model.dart';

class CarCard extends StatelessWidget {
  final CarModel car;
  final VoidCallback onTap;

  const CarCard({
    super.key,
    required this.car,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),

        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
              BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Row(
          children: [

            Container(
              width: 120,
              height: 90,

              decoration: BoxDecoration(
                color: const Color(
                  0xFFF3F4F6,
                ),

                borderRadius:
                    BorderRadius.circular(
                  15,
                ),
              ),

              child: Padding(
                padding:
                    const EdgeInsets.all(8),
                child: Image.asset(
                  "assets/cars/car.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    "${car.car} ${car.model}",

                    maxLines: 1,

                    overflow:
                        TextOverflow.ellipsis,

                    style:
                        const TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    "Year ${car.year}",
                    style: TextStyle(
                      color:
                          Colors.grey[600],
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    "Color ${car.color}",
                    style: TextStyle(
                      color:
                          Colors.grey[600],
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    car.price,
                    style:
                        const TextStyle(
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                      color:
                          Colors.amber,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      Icon(
                        car.availability
                            ? Icons
                                .check_circle
                            : Icons.cancel,
                        size: 18,
                        color:
                            car.availability
                                ? Colors.green
                                : Colors.red,
                      ),

                      const SizedBox(
                          width: 5),

                      Text(
                        car.availability
                            ? "Available"
                            : "Sold Out",

                        style:
                            TextStyle(
                          color: car
                                  .availability
                              ? Colors.green
                              : Colors.red,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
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
}