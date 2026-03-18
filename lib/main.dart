import 'package:flutter/material.dart';
import 'Manager.dart';
import 'ar.dart';

void main() {
  // Print all cars to console

  runApp(MyApp(carsList: carsList));
}

class MyApp extends StatelessWidget {
  final List<ar> carsList;

  const MyApp({super.key, required this.carsList}); // constructor fixes

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Main(carsList: carsList),
    );
  }
}

class Main extends StatelessWidget {
  final List<ar> carsList;

  const Main({super.key, required this.carsList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/background.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 100, left: 50, right: 50),
              child: Text(
                'Find Your Perfect Ride Today',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Times New Roman',
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 0, 0, 0),
                  shadows: const [
                    Shadow(
                      blurRadius: 10,
                      color: Color.fromARGB(135, 0, 0, 0),
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 50),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const Manager()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFE8DADF),
                  foregroundColor: Colors.black,
                  minimumSize: const Size(200, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Get Started',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
