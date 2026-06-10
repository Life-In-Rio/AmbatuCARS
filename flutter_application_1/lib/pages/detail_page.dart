import 'package:flutter/material.dart';

import '../models/car_model.dart';

class DetailPage extends StatelessWidget {
  final CarModel car;

  const DetailPage({
    super.key,
    required this.car,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFF4F6F9,
      ),

      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,

            backgroundColor:
                const Color(
              0xFF111827,
            ),

            foregroundColor:
                Colors.white,

            flexibleSpace:
                FlexibleSpaceBar(
              background: Container(
                decoration:
                    const BoxDecoration(
                  gradient:
                      LinearGradient(
                    begin:
                        Alignment.topLeft,
                    end:
                        Alignment.bottomRight,
                    colors: [
                      Color(
                        0xFF111827,
                      ),
                      Color(
                        0xFF1F2937,
                      ),
                    ],
                  ),
                ),

                child: Center(
                  child: Image.asset(
                    "assets/cars/car.png",
                    height: 220,
                    fit:
                        BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding:
                  const EdgeInsets.all(
                20,
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "${car.car} ${car.model}",

                          style:
                              const TextStyle(
                            fontSize:
                                28,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ),

                      Container(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal:
                              12,
                          vertical: 6,
                        ),

                        decoration:
                            BoxDecoration(
                          color: car
                                  .availability
                              ? Colors
                                  .green
                                  .withOpacity(
                                  .15)
                              : Colors
                                  .red
                                  .withOpacity(
                                  .15),

                          borderRadius:
                              BorderRadius.circular(
                            20,
                          ),
                        ),

                        child: Text(
                          car.availability
                              ? "Available"
                              : "Sold Out",

                          style:
                              TextStyle(
                            color: car
                                    .availability
                                ? Colors
                                    .green
                                : Colors
                                    .red,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  Text(
                    car.price,

                    style:
                        const TextStyle(
                      fontSize: 34,
                      fontWeight:
                          FontWeight.bold,
                      color:
                          Colors.amber,
                    ),
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  const Text(
                    "Vehicle Information",

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  Container(
                    padding:
                        const EdgeInsets.all(
                      18,
                    ),

                    decoration:
                        BoxDecoration(
                      color:
                          Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors
                              .black12,
                          blurRadius:
                              12,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        _buildInfo(
                          Icons
                              .business,
                          "Brand",
                          car.car,
                        ),

                        const Divider(),

                        _buildInfo(
                          Icons
                              .directions_car,
                          "Model",
                          car.model,
                        ),

                        const Divider(),

                        _buildInfo(
                          Icons
                              .calendar_month,
                          "Year",
                          car.year
                              .toString(),
                        ),

                        const Divider(),

                        _buildInfo(
                          Icons.palette,
                          "Color",
                          car.color,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  const Text(
                    "Description",

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  Container(
                    padding:
                        const EdgeInsets.all(
                      18,
                    ),

                    decoration:
                        BoxDecoration(
                      color:
                          Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors
                              .black12,
                          blurRadius:
                              12,
                        ),
                      ],
                    ),

                    child: Text(
                      "${car.car} ${car.model} is a premium vehicle with modern styling, reliable performance, and a comfortable driving experience. Suitable for daily use and long-distance travel.",

                      style:
                          const TextStyle(
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 30,
                  ),

                  SizedBox(
                    width:
                        double.infinity,
                    height: 55,

                    child:
                        ElevatedButton(
                      onPressed:
                          () {},

                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(
                          0xFF111827,
                        ),

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            15,
                          ),
                        ),
                      ),

                      child:
                          const Text(
                        "Contact Dealer",

                        style:
                            TextStyle(
                          color:
                              Colors.white,
                          fontSize:
                              16,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 30,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfo(
    IconData icon,
    String title,
    String value,
  ) {
    return Row(
      children: [
        Icon(icon),

        const SizedBox(
          width: 12,
        ),

        Text(
          title,
          style:
              const TextStyle(
            fontWeight:
                FontWeight.w600,
          ),
        ),

        const Spacer(),

        Text(value),
      ],
    );
  }
}