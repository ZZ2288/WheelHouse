import 'package:flutter/material.dart';
import 'package:project_app/Customer.dart';
import 'package:project_app/Employee.dart';
import 'package:project_app/Manager.dart';
import 'Register.dart';
import 'ar.dart';
import 'dart:io';
import 'dart:ui';
import 'package:image_picker/image_picker.dart';

class RollsRoyce extends StatelessWidget {
  final String status;
  const RollsRoyce({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<ar> bmwCars = carsList
        .where((c) => c.brand == 'Rolls-Royce')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/RollsRoyce.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Rolls Royce',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/rollsback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 القائمة
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bmwCars.length,
            itemBuilder: (context, index) {
              final ar car = bmwCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ نبعث الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

Widget _carImage(String imagePath) {
  if (imagePath.isEmpty) {
    return Image.asset(
      'assets/images/nothing.png', // placeholder if path is empty
      width: 80,
      height: 60,
      fit: BoxFit.cover,
    );
  }

  if (imagePath.startsWith('assets/')) {
    return Image.asset(
      imagePath, // normal asset image
      width: 80,
      height: 60,
      fit: BoxFit.cover,
    );
  }

  return Image.file(
    File(imagePath), // if you use a file path
    width: 80,
    height: 60,
    fit: BoxFit.cover,
  );
}

class BMW extends StatelessWidget {
  final String status;
  const BMW({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات BMW فقط
    final List<ar> bmwCars = carsList.where((c) => c.brand == 'BMW').toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/bmw.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'BMW',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bmwback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 القائمة
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bmwCars.length,
            itemBuilder: (context, index) {
              final ar car = bmwCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ نبعث الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Maserati extends StatelessWidget {
  final String status;
  const Maserati({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Maserati فقط
    final List<ar> maseratiCars = carsList
        .where((c) => c.brand == 'Maserati')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/maserati.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Maserati',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/maseratiback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 القائمة
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: maseratiCars.length,
            itemBuilder: (context, index) {
              final ar car = maseratiCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ نبعث الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class RangeRover extends StatelessWidget {
  final String status;
  const RangeRover({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Range Rover
    final List<ar> rangeCars = carsList
        .where((c) => c.brand == 'Range Rover')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/rangrover.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Range Rover',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/rangback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 القائمة
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: rangeCars.length,
            itemBuilder: (context, index) {
              final ar car = rangeCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Lamborghini extends StatelessWidget {
  final String status;
  const Lamborghini({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Lamborghini من القائمة العامة
    final List<ar> lamboCars = carsList
        .where((c) => c.brand == 'Lamborghini')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/lamp.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Lamborghini',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/lamboback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 قائمة السيارات
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: lamboCars.length,
            itemBuilder: (context, index) {
              final ar car = lamboCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ تمرير السيارة
                        status: status, // ✅ الحالة
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Ferrari extends StatelessWidget {
  final String status;
  const Ferrari({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Ferrari
    final List<ar> ferrariCars = carsList
        .where((c) => c.brand == 'Ferrari')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/ferrari.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Ferrari',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/ferrariback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 قائمة السيارات
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: ferrariCars.length,
            itemBuilder: (context, index) {
              final ar car = ferrariCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ كائن السيارة
                        status: status, // ✅ الحالة
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 220,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset(car.mainImage, fit: BoxFit.cover),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.6),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              car.name,
                              style: const TextStyle(
                                fontSize: 22,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${car.price} ₪ / day',
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: 'Times New Roman',
                                fontStyle: FontStyle.italic,
                                color: Colors.white70,
                              ),
                            ),
                            if (car.inMaintenance)
                              const Text(
                                'Under Maintenance',
                                style: TextStyle(
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Bentley extends StatelessWidget {
  final String status;
  const Bentley({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Bentley
    final List<ar> bentleyCars = carsList
        .where((c) => c.brand == 'Bentley')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/bentley.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Bentley',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bentleyback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 قائمة السيارات
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bentleyCars.length,
            itemBuilder: (context, index) {
              final ar car = bentleyCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ كائن السيارة
                        status: status, // ✅ الحالة
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Porsche extends StatelessWidget {
  final String status;
  const Porsche({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Porsche من carsList
    final List<ar> porscheCars = carsList
        .where((c) => c.brand == 'Porsche')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/porsche.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Porsche',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/porscheback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 قائمة سيارات بورش
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: porscheCars.length,
            itemBuilder: (context, index) {
              final ar car = porscheCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ كائن السيارة كامل
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Mercedes extends StatelessWidget {
  final String status;
  const Mercedes({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Mercedes من carsList
    final List<ar> mercedesCars = carsList
        .where((c) => c.brand == 'Mercedes')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/mercedes.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Mercedes',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/mercedesback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 قائمة سيارات مرسيدس
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: mercedesCars.length,
            itemBuilder: (context, index) {
              final ar car = mercedesCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ السيارة كاملة
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class McLaren extends StatelessWidget {
  final String status;
  const McLaren({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات McLaren
    final List<ar> mclarenCars = carsList
        .where((c) => c.brand == 'McLaren')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/mclaren.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'McLaren',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/mcLarenback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 قائمة سيارات McLaren
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: mclarenCars.length,
            itemBuilder: (context, index) {
              final ar car = mclarenCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ السيارة كاملة
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Bugatti extends StatelessWidget {
  final String status;
  const Bugatti({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Bugatti
    final List<ar> bugattiCars = carsList
        .where((c) => c.brand == 'Bugatti')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/buggati.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Bugatti',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bugattiback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 قائمة سيارات Bugatti
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bugattiCars.length,
            itemBuilder: (context, index) {
              final ar car = bugattiCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ السيارة كاملة
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class AstonMartin extends StatelessWidget {
  final String status;
  const AstonMartin({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Aston Martin
    final List<ar> astonCars = carsList
        .where((c) => c.brand == 'Aston Martin')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/astonmartin.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Aston Martin',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/astonmartinback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 قائمة السيارات
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: astonCars.length,
            itemBuilder: (context, index) {
              final ar car = astonCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ كائن السيارة كامل
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Audi extends StatelessWidget {
  final String status;
  const Audi({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Audi من الليست العامة
    final List<ar> audiCars = carsList.where((c) => c.brand == 'Audi').toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/audi.png', height: 60, width: 60),
            const SizedBox(width: 10),
            const Text(
              'Audi',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          // 🔹 الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/audiback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 قائمة السيارات
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: audiCars.length,
            itemBuilder: (context, index) {
              final ar car = audiCars[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ كائن السيارة كامل
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////////////
class Mustang extends StatelessWidget {
  final String status;
  const Mustang({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<ar> mustangCars = carsList
        .where((c) => c.brand == 'Mustang')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/mustang.png', height: 50),
            const SizedBox(width: 10),
            const Text(
              'Mustang',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                color: Colors.grey,
                fontSize: 24,
                fontWeight: FontWeight.bold,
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
                image: AssetImage('assets/images/Mustangback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: mustangCars.length,
            itemBuilder: (context, index) {
              final ar car = mustangCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Jeep extends StatelessWidget {
  final String status;
  const Jeep({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<ar> jeepCars = carsList.where((c) => c.brand == 'Jeep').toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/jeep.png', height: 50),
            const SizedBox(width: 10),
            const Text(
              'Jeep',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                color: Colors.grey,
                fontSize: 24,
                fontWeight: FontWeight.bold,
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
                image: AssetImage('assets/images/Jeepback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: jeepCars.length,
            itemBuilder: (context, index) {
              final ar car = jeepCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Jaguar extends StatelessWidget {
  final String status;
  const Jaguar({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Jaguar من carsList
    final List<ar> jaguarCars = carsList
        .where((c) => c.brand == 'Jaguar')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/Jaguar.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Jaguar',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Jaguarback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: jaguarCars.length,
            itemBuilder: (context, index) {
              final ar car = jaguarCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ نبعث الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Dodge extends StatelessWidget {
  final String status;
  const Dodge({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Dodge من carsList
    final List<ar> dodgeCars = carsList
        .where((c) => c.brand == 'Dodge')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/dodge.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Dodge',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Dodgeback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: dodgeCars.length,
            itemBuilder: (context, index) {
              final ar car = dodgeCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Chevrolet extends StatelessWidget {
  final String status;
  const Chevrolet({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Chevrolet من carsList
    final List<ar> chevyCars = carsList
        .where((c) => c.brand == 'Chevrolet')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/chevrolet.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Chevrolet',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Chevroletback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: chevyCars.length,
            itemBuilder: (context, index) {
              final ar car = chevyCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

///////
class Honda extends StatelessWidget {
  final String status;
  const Honda({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Honda من carsList
    final List<ar> hondaCars = carsList
        .where((c) => c.brand == 'Honda')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/Honda.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Honda',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Hondaback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: hondaCars.length,
            itemBuilder: (context, index) {
              final ar car = hondaCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Toyota extends StatelessWidget {
  final String status;
  const Toyota({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Toyota من carsList
    final List<ar> toyotaCars = carsList
        .where((c) => c.brand == 'Toyota')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/toyota.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Toyota',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Toyotaback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: toyotaCars.length,
            itemBuilder: (context, index) {
              final ar car = toyotaCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Kia extends StatelessWidget {
  final String status;
  const Kia({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Kia من carsList
    final List<ar> kiaCars = carsList.where((c) => c.brand == 'Kia').toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/kia.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Kia',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Kiaback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: kiaCars.length,
            itemBuilder: (context, index) {
              final ar car = kiaCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Ford extends StatelessWidget {
  final String status;
  const Ford({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Ford
    final List<ar> fordCars = carsList.where((c) => c.brand == 'Ford').toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/ford.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Ford',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/fordback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: fordCars.length,
            itemBuilder: (context, index) {
              final ar car = fordCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Skoda extends StatelessWidget {
  final String status;
  const Skoda({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Skoda
    final List<ar> skodaCars = carsList
        .where((c) => c.brand == 'Skoda')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/skoda.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Skoda',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Skodaback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: skodaCars.length,
            itemBuilder: (context, index) {
              final ar car = skodaCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status, // ✅
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Tesla extends StatelessWidget {
  final String status;
  const Tesla({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Tesla
    final List<ar> teslaCars = carsList
        .where((c) => c.brand == 'Tesla')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/tesla.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Tesla',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/teslaback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: teslaCars.length,
            itemBuilder: (context, index) {
              final ar car = teslaCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ كائن السيارة كامل
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Nissan extends StatelessWidget {
  final String status;
  const Nissan({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 فلترة سيارات Nissan
    final List<ar> nissanCars = carsList
        .where((c) => c.brand == 'Nissan')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/nissan.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Nissan',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Nissanback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: nissanCars.length,
            itemBuilder: (context, index) {
              final ar car = nissanCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Volkswagen extends StatelessWidget {
  final String status;
  const Volkswagen({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Volkswagen
    final List<ar> volksCars = carsList
        .where((c) => c.brand == 'Volkswagen')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/volkswagen.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Volkswagen',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Volkswagenback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: volksCars.length,
            itemBuilder: (context, index) {
              final ar car = volksCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Subaru extends StatelessWidget {
  final String status;
  const Subaru({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Subaru
    final List<ar> subaruCars = carsList
        .where((c) => c.brand == 'Subaru')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/subaru.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Subaru',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Subaruback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: subaruCars.length,
            itemBuilder: (context, index) {
              final ar car = subaruCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Lexus extends StatelessWidget {
  final String status;
  const Lexus({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 فلترة سيارات Lexus
    final List<ar> lexusCars = carsList
        .where((c) => c.brand == 'Lexus')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/lexus.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Lexus',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Lexusback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: lexusCars.length,
            itemBuilder: (context, index) {
              final ar car = lexusCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ نبعث الكائن كامل
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Acura extends StatelessWidget {
  final String status;
  const Acura({super.key, required this.status});
  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<ar> acuraCars = carsList
        .where((c) => c.brand == 'Acura')
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (status == 'Register') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Register()),
              );
            } else if (status == 'Customer') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CustomerSign()),
              );
            } else if (status == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ManagerSign()),
              );
            }
          },
        ),
        title: Row(
          children: [
            Image.asset('assets/images/Acura.png', height: 55),
            const SizedBox(width: 10),
            const Text(
              'Acura',
              style: TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 24,
                color: Color.fromARGB(210, 136, 132, 132),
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
                image: AssetImage('assets/images/Acuraback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: acuraCars.length,
            itemBuilder: (context, index) {
              final ar car = acuraCars[index];

              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Details(
                        car: car, // ✅ الكائن كامل
                        status: status,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    image: DecorationImage(
                      image: carImageProvider(car.mainImage),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(14),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      car.name,
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Details extends StatefulWidget {
  final ar car;
  final String status;

  const Details({super.key, required this.car, required this.status});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  final ImagePicker _picker = ImagePicker();

  // ================= IMAGE PICKER =================
  Future<void> _pickImage(Function(String) onPicked) async {
    final XFile? img = await _picker.pickImage(source: ImageSource.gallery);
    if (img != null) {
      setState(() {
        onPicked(img.path);
      });
    }
  }

  Widget _buildImage(
    String path, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
  }) {
    if (path.startsWith('assets/')) {
      return Image.asset(path, width: width, height: height, fit: fit);
    } else {
      return Image.file(File(path), width: width, height: height, fit: fit);
    }
  }

  void _showLoginDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Login Required',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'You must login first to access this feature.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showMaintenanceDialog(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    if (widget.car.rented) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Car is rented')));
      return;
    }

    if (widget.car.inMaintenance) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Car already in maintenance')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        title: const Text(
          'Maintenance Report',
          style: TextStyle(color: Colors.white),
        ),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Describe the problem',
            hintStyle: TextStyle(color: Colors.white54),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isEmpty) return;
              widget.car.inMaintenance = true;
              maintenanceList.add(
                MaintenanceItem(
                  car: widget.car,
                  description: controller.text.trim(),
                ),
              );
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const BackButton(),
        title: Row(
          children: [
            if (widget.car.brand == 'Rolls Royce')
              Image.asset('assets/images/RollsRoyce.png', height: 60, width: 60)
            else if (widget.car.brand == 'BMW')
              Image.asset('assets/images/bmw.png', height: 60, width: 60)
            else if (widget.car.brand == 'Tesla')
              Image.asset('assets/images/tesla.png', height: 55)
            else if (widget.car.brand == 'Dodge')
              Image.asset('assets/images/dodge.png', height: 55)
            else if (widget.car.brand == 'Mercedes')
              Image.asset('assets/images/mercedes.png', height: 60, width: 60)
            else if (widget.car.brand == 'Audi')
              Image.asset('assets/images/audi.png', height: 60, width: 60)
            else if (widget.car.brand == 'Porsche')
              Image.asset('assets/images/porsche.png', height: 60, width: 60)
            else if (widget.car.brand == 'Jeep')
              Image.asset('assets/images/jeep.png', height: 50)
            else if (widget.car.brand == 'Nissan')
              Image.asset('assets/images/nissan.png', height: 55)
            else if (widget.car.brand == 'Range Rover')
              Image.asset('assets/images/rangrover.png', height: 60, width: 60)
            else if (widget.car.brand == 'Lamborghini')
              Image.asset('assets/images/lamp.png', height: 60, width: 60)
            else if (widget.car.brand == 'Ferrari')
              Image.asset('assets/images/ferrari.png', height: 60, width: 60)
            else if (widget.car.brand == 'Bugatti')
              Image.asset('assets/images/buggati.png', height: 60, width: 60)
            else if (widget.car.brand == 'Aston Martin')
              Image.asset(
                'assets/images/astonmartin.png',
                height: 60,
                width: 60,
              )
            else if (widget.car.brand == 'Toyota')
              Image.asset('assets/images/toyota.png', height: 55)
            else if (widget.car.brand == 'Maserati')
              Image.asset('assets/images/maserati.png', height: 60, width: 60)
            else if (widget.car.brand == 'Chevrolet')
              Image.asset('assets/images/chevrolet.png', height: 55)
            else if (widget.car.brand == 'Mustang')
              Image.asset('assets/images/mustang.png', height: 50)
            else if (widget.car.brand == 'Ford')
              Image.asset('assets/images/ford.png', height: 55)
            else if (widget.car.brand == 'McLaren')
              Image.asset('assets/images/mclaren.png', height: 60, width: 60)
            else if (widget.car.brand == 'Bentley')
              Image.asset('assets/images/bentley.png', height: 60, width: 60)
            else if (widget.car.brand == 'Volkswagen')
              Image.asset('assets/images/volkswagen.png', height: 55)
            else if (widget.car.brand == 'Skoda')
              Image.asset('assets/images/skoda.png', height: 55)
            else if (widget.car.brand == 'Lexus')
              Image.asset('assets/images/lexus.png', height: 55)
            else if (widget.car.brand == 'Subaru')
              Image.asset('assets/images/subaru.png', height: 55)
            else if (widget.car.brand == 'Acura')
              Image.asset('assets/images/Acura.png', height: 55)
            else if (widget.car.brand == 'Honda')
              Image.asset('assets/images/honda.png', height: 55)
            else if (widget.car.brand == 'Kia')
              Image.asset('assets/images/kia.png', height: 55)
            else
              const SizedBox(), // default empty if brand not found

            const SizedBox(width: 10),
            Text(
              widget.car.brand, // show brand name as text
              style: const TextStyle(
                fontFamily: 'Times New Roman',
                fontSize: 22,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(
                    widget.car.brand == 'Rolls-Royce'
                        ? 'assets/images/rollsback.png'
                        : widget.car.brand == 'BMW'
                        ? 'assets/images/bmwback.png'
                        : widget.car.brand == 'Dodge'
                        ? 'assets/images/Dodgeback.png'
                        : widget.car.brand == 'McLaren'
                        ? 'assets/images/mcLarenback.png'
                        : widget.car.brand == 'Tesla'
                        ? 'assets/images/teslaback.png'
                        : widget.car.brand == 'Mercedes'
                        ? 'assets/images/mercedesback.png'
                        : widget.car.brand == 'Range Rover'
                        ? 'assets/images/rangback.png'
                        : widget.car.brand == 'Lamborghini'
                        ? 'assets/images/lamboback.png'
                        : widget.car.brand == 'Subaru'
                        ? 'assets/images/Subaruback.png'
                        : widget.car.brand == 'Toyota'
                        ? 'assets/images/Toyotaback.png'
                        : widget.car.brand == 'Bentley'
                        ? 'assets/images/bentleyback.png'
                        : widget.car.brand == 'Audi'
                        ? 'assets/images/audiback.png'
                        : widget.car.brand == 'Mustang'
                        ? 'assets/images/Mustangback.png'
                        : widget.car.brand == 'Jaguar'
                        ? 'assets/images/Jaguarback.png'
                        : widget.car.brand == 'Honda'
                        ? 'assets/images/Hondaback.png'
                        : widget.car.brand == 'Chevrolet'
                        ? 'assets/images/Chevroletback.png'
                        : widget.car.brand == 'Ford'
                        ? 'assets/images/fordback.png'
                        : widget.car.brand == 'Jeep'
                        ? 'assets/images/Jeepback.png'
                        : widget.car.brand == 'Skoda'
                        ? 'assets/images/skoda.png'
                        : widget.car.brand == 'Lexus'
                        ? 'assets/images/Lexusback.png'
                        : widget.car.brand == 'Acura'
                        ? 'assets/images/Acuraback.png'
                        : widget.car.brand == 'Kia'
                        ? 'assets/images/Kiaback.png'
                        : widget.car.brand == 'Porsche'
                        ? 'assets/images/porscheback.png'
                        : widget.car.brand == 'Aston Martin'
                        ? 'assets/images/astonmartinback.png'
                        : widget.car.brand == 'Bugatti'
                        ? 'assets/images/bugattiback.png'
                        : widget.car.brand == 'Maserati'
                        ? 'assets/images/maseratiback.png'
                        : 'assets/images/defaultback.png',
                  ),
                ),
              ),
            ),
          ),

          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 60),
                Container(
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
                  child: widget.car.mainImage.isEmpty
                      ? Image.asset(
                          'assets/images/default.png', // default image if nothing set
                          height: 230,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : widget.car.mainImage.startsWith('assets/')
                      ? Image.asset(
                          widget.car.mainImage, // already an asset path
                          height: 230,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : Image.file(
                          File(widget.car.mainImage), // local file path
                          height: 230,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                ),

                const SizedBox(height: 16),

                // ==== DETAILS ====
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      infoRow('Name', widget.car.name),
                      infoRow('Available', widget.car.rented ? 'No' : 'Yes'),
                      infoRow('Price per day', '${widget.car.price} ₪'),
                      infoRow('Color', widget.car.color),
                      infoRow(
                        'Fuel',
                        widget.car.fual == 0 ? 'Electric' : 'Fuel',
                      ),
                      infoRow('Top Speed', '${widget.car.topspeed} km/h'),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: imageCard(widget.car.sideImage, 'Side View'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: imageCard(widget.car.interiorImage, 'Interior'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: imageCard(widget.car.backImage, 'Back View'),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      if (widget.status == 'Employee' ||
                          widget.status == 'Manager') {
                        _showMaintenanceDialog(context);
                      } else {
                        _showLoginDialog(context);
                      }
                    },
                    child: Text(
                      (widget.status == 'Employee' ||
                              widget.status == 'Manager')
                          ? 'Maintenance'
                          : 'Add',
                      style: const TextStyle(
                        color: Color.fromARGB(255, 90, 90, 90),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$title:',
            style: const TextStyle(color: Colors.white70, fontSize: 15),
          ),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget imageCard(String imagePath, String title) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            width: 300,
            height: 180,
            child: imagePath.isEmpty
                ? Image.asset('assets/images/default.png', fit: BoxFit.contain)
                : imagePath.startsWith('assets/')
                ? Image.asset(imagePath, fit: BoxFit.contain)
                : Image.file(File(imagePath), fit: BoxFit.contain),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.black, // background color
            borderRadius: BorderRadius.circular(20), // circular corners
          ),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontFamily: 'Times New Roman',
              fontSize: 13,
              shadows: [
                Shadow(
                  offset: Offset(1, 1),
                  blurRadius: 2,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
