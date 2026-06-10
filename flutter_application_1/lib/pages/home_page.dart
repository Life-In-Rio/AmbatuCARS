import 'package:flutter/material.dart';

import '../models/car_model.dart';
import '../services/api_service.dart';
import '../widgets/car_card.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService apiService =
      ApiService();

  late Future<List<CarModel>> cars;

  List<CarModel> allCars = [];
  List<CarModel> filteredCars = [];

  final TextEditingController
      searchController =
      TextEditingController();

  void searchCars(String query) {
    setState(() {
      filteredCars = allCars.where((car) {
        return car.car
                .toLowerCase()
                .contains(
                  query.toLowerCase(),
                ) ||
            car.model
                .toLowerCase()
                .contains(
                  query.toLowerCase(),
                );
      }).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    cars = apiService.getCars();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFF4F6F9),

      body: FutureBuilder<List<CarModel>>(
        future: cars,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );
          }

          final carList = snapshot.data!;

          if (allCars.isEmpty) {
            allCars = carList;
            filteredCars = carList;
          }

          return Column(
            children: [
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.fromLTRB(
                  20,
                  50,
                  20,
                  25,
                ),
                decoration:
                    const BoxDecoration(
                  color:
                      Color(0xFF111827),
                  borderRadius:
                      BorderRadius.only(
                    bottomLeft:
                        Radius.circular(
                      30,
                    ),
                    bottomRight:
                        Radius.circular(
                      30,
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 25,
                          backgroundColor:
                              Colors.amber,
                          child: Icon(
                            Icons
                                .directions_car,
                            color:
                                Colors.black,
                            size: 28,
                          ),
                        ),
                        const SizedBox(
                          width: 15,
                        ),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            children: [
                              Text(
                                "AmbatuCars",
                                style:
                                    TextStyle(
                                  color: Colors
                                      .white,
                                  fontSize:
                                      24,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),
                              Text(
                                "Premium Car Dealer",
                                style:
                                    TextStyle(
                                  color: Colors
                                      .white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding:
                              const EdgeInsets
                                  .all(10),
                          decoration:
                              BoxDecoration(
                            color:
                                Colors.white10,
                            borderRadius:
                                BorderRadius
                                    .circular(
                              12,
                            ),
                          ),
                          child:
                              const Icon(
                            Icons
                                .notifications,
                            color: Colors
                                .white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    Container(
                      height: 220,
                      decoration:
                          BoxDecoration(
                        color:
                            const Color(
                          0xFF1F2937,
                        ),
                        borderRadius:
                            BorderRadius
                                .circular(
                          25,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets
                                      .all(
                                20,
                              ),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment
                                        .center,
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,
                                children: [
                                  Container(
                                    padding:
                                        const EdgeInsets
                                            .symmetric(
                                      horizontal:
                                          10,
                                      vertical:
                                          5,
                                    ),
                                    decoration:
                                        BoxDecoration(
                                      color: Colors
                                          .amber,
                                      borderRadius:
                                          BorderRadius
                                              .circular(
                                        20,
                                      ),
                                    ),
                                    child:
                                        const Text(
                                      "BEST DEAL",
                                      style:
                                          TextStyle(
                                        fontWeight:
                                            FontWeight
                                                .bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 15,
                                  ),
                                  const Text(
                                    "Find Your\nDream Car",
                                    style:
                                        TextStyle(
                                      color: Colors
                                          .white,
                                      fontSize:
                                          26,
                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Text(
                                    "More than 1000 cars available",
                                    style:
                                        TextStyle(
                                      color: Colors
                                          .white70,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets
                                    .only(
                              right: 10,
                            ),
                            child:
                                Image.asset(
                              "assets/cars/car.png",
                              height: 140,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.all(
                  16,
                ),
                child: TextField(
                  controller:
                      searchController,
                  onChanged:
                      searchCars,
                  decoration:
                      InputDecoration(
                    hintText:
                        "Search brand or model",
                    prefixIcon:
                        const Icon(
                      Icons.search,
                    ),
                    suffixIcon:
                        searchController
                                .text
                                .isNotEmpty
                            ? IconButton(
                                onPressed:
                                    () {
                                  searchController
                                      .clear();

                                  setState(
                                    () {
                                      filteredCars =
                                          allCars;
                                    },
                                  );
                                },
                                icon:
                                    const Icon(
                                  Icons
                                      .close,
                                ),
                              )
                            : null,
                    filled: true,
                    fillColor:
                        Colors.white,
                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                        15,
                      ),
                      borderSide:
                          BorderSide.none,
                    ),
                  ),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Row(
                  children: [
                    Text(
                      "${filteredCars.length} Cars Found",
                      style:
                          const TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Expanded(
                child:
                    filteredCars.isEmpty
                        ? const Center(
                            child:
                                Column(
                              mainAxisAlignment:
                                  MainAxisAlignment
                                      .center,
                              children: [
                                Icon(
                                  Icons
                                      .search_off,
                                  size: 80,
                                  color: Colors
                                      .grey,
                                ),
                                SizedBox(
                                  height:
                                      10,
                                ),
                                Text(
                                  "No Cars Found",
                                  style:
                                      TextStyle(
                                    fontSize:
                                        22,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                                SizedBox(
                                  height:
                                      5,
                                ),
                                Text(
                                  "Try another keyword",
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount:
                                filteredCars
                                    .length,
                            itemBuilder:
                                (
                              context,
                              index,
                            ) {
                              final car =
                                  filteredCars[
                                      index];

                              return CarCard(
                                car: car,
                                onTap:
                                    () {
                                  Navigator
                                      .push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) =>
                                              DetailPage(
                                        car:
                                            car,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
              ),
            ],
          );
        },
      ),
    );
  }
}