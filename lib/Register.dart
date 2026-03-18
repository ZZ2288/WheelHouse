import 'package:flutter/material.dart';
import 'package:project_app/Cars.dart';
import 'package:project_app/Manager.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, List<Map<String, String>>> carCategories = {
      'Luxury': [
        {'image': 'assets/images/RollsRoyce.png', 'name': 'Rolls Royce'},
        {'image': 'assets/images/maserati.png', 'name': 'Maserati'},
        {'image': 'assets/images/ferrari.png', 'name': 'Ferrari'},
        {'image': 'assets/images/lamp.png', 'name': 'Lamborghini'},
        {'image': 'assets/images/porsche.png', 'name': 'Porsche'},
        {'image': 'assets/images/mclaren.png', 'name': 'McLaren'},
        {'image': 'assets/images/astonmartin.png', 'name': 'Aston Martin'},
        {'image': 'assets/images/buggati.png', 'name': 'Bugatti'},
        {'image': 'assets/images/mercedes.png', 'name': 'Mercedes'},
        {'image': 'assets/images/bentley.png', 'name': 'Bentley'},
      ],
      'Competition': [
        {'image': 'assets/images/bmw.png', 'name': 'BMW'},
        {'image': 'assets/images/tesla.png', 'name': 'Tesla'},
        {'image': 'assets/images/audi.png', 'name': 'Audi'},
        {'image': 'assets/images/chevrolet.png', 'name': 'Chevrolet'},
        {'image': 'assets/images/mustang.png', 'name': 'Mustang'},
        {'image': 'assets/images/Jaguar.png', 'name': 'Jaguar'},
        {'image': 'assets/images/dodge.png', 'name': 'Dodge'},
      ],
      'Family': [
        {'image': 'assets/images/toyota.png', 'name': 'Toyota'},
        {'image': 'assets/images/honda.png', 'name': 'Honda'},
        {'image': 'assets/images/kia.png', 'name': 'Kia'},
        {'image': 'assets/images/ford.png', 'name': 'Ford'},
        {'image': 'assets/images/rangrover.png', 'name': 'Range Rover'},
        {'image': 'assets/images/jeep.png', 'name': 'Jeep'},
        {'image': 'assets/images/skoda.png', 'name': 'Skoda'},
        {'image': 'assets/images/Acura.png', 'name': 'Acura'},
        {'image': 'assets/images/nissan.png', 'name': 'Nissan'},
        {'image': 'assets/images/volkswagen.png', 'name': 'Volkswagen'},
        {'image': 'assets/images/subaru.png', 'name': 'Subaru'},
        {'image': 'assets/images/lexus.png', 'name': 'Lexus'},
      ],
    };

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Manager()),
            );
          },
        ),
        backgroundColor: Colors.black,
        title: Row(
          children: [
            Image.asset('assets/images/brand.png', height: 40),
            const SizedBox(width: 10),
            const Text(
              'WheelHouse',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(211, 173, 168, 168),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/dark.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                filled: true,
                fillColor: Color.fromARGB(255, 160, 154, 154),
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Positioned(
            top: 90, // below the search bar
            left: 0,
            right: 0,
            bottom: 0,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: carCategories.entries.map((entry) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.key,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 22,
                        fontStyle: FontStyle.italic,
                        color: Color.fromARGB(255, 133, 131, 131),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 160,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: entry.value.length,
                        itemBuilder: (context, index) {
                          final car = entry.value[index];

                          return Material(
                            color: const Color.fromARGB(0, 90, 84, 84),
                            borderRadius: BorderRadius.circular(22),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(22),
                              splashColor: const Color.fromRGBO(
                                16,
                                46,
                                13,
                                0.20,
                              ),
                              highlightColor: const Color.fromRGBO(
                                16,
                                46,
                                13,
                                0.10,
                              ),
                              onTap: () {
                                String carName = car['name']!;
                                if (carName == 'Rolls Royce') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const RollsRoyce(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'BMW') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const BMW(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Maserati') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Maserati(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Range Rover') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const RangeRover(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Ferrari') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Ferrari(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Lamborghini') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Lamborghini(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Bentley') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Bentley(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Porsche') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Porsche(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Mercedes') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Mercedes(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Aston Martin') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const AstonMartin(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Bugatti') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Bugatti(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'McLaren') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const McLaren(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Audi') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Audi(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Dodge') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Dodge(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Jaguar') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Jaguar(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Mustang') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Mustang(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Chevrolet') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Chevrolet(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Jeep') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Jeep(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Honda') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Honda(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Toyota') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Toyota(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Kia') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Kia(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Ford') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Ford(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Skoda') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Skoda(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Tesla') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Tesla(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Acura') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Acura(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Nissan') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Nissan(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Volkswagen') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Volkswagen(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Subaru') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Subaru(status: 'Register'),
                                    ),
                                  );
                                } else if (carName == 'Lexus') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Lexus(status: 'Register'),
                                    ),
                                  );
                                }
                              },
                              child: Container(
                                width: 150,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(22),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.35),
                                      blurRadius: 10,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Stack(
                                        children: [
                                          Positioned.fill(
                                            child: Image.asset(
                                              car['image']!,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Positioned.fill(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                  colors: [
                                                    Colors.transparent,
                                                    Colors.black.withOpacity(
                                                      0.25,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.75),
                                      ),
                                      child: Text(
                                        car['name']!,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontFamily: 'Times New Roman',
                                          fontStyle: FontStyle.italic,
                                          fontSize: 14,
                                          letterSpacing: 0.8,
                                          color: Colors.white,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black,
                                              offset: Offset(1, 1),
                                              blurRadius: 2,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                );
              }).toList(),
            ),
          ),
          
        ],
      ),
    );
  }
}