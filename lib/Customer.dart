import 'dart:io';

import 'package:project_app/Register.dart';
import 'package:flutter/material.dart';
import 'package:project_app/Manager.dart'; // <-- clientsList

import 'cart_item.dart';
import 'package:image_picker/image_picker.dart';

import 'Rental.dart';
import 'Client.dart';
import 'ar.dart';

class Customer extends StatelessWidget {
  Customer({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _login(BuildContext context) {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    // هل الإيميل موجود
    final bool emailExists = clientsList.any((c) => c.email == email);

    if (!emailExists) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Account not created')));
      return;
    }

    Client? client;
    for (var c in clientsList) {
      if (c.email == email && c.password == password) {
        client = c;
        break;
      }
    }

    if (client == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Wrong email or password')));
      return;
    }

    // المستخدم الحالي
    clientsList.remove(client);
    clientsList.insert(0, client);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const CustomerSign()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Customer Login',
          style: TextStyle(
            fontFamily: 'Times New Roman',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 0, 0, 0),
            shadows: [
              Shadow(
                blurRadius: 10,
                color: Color.fromRGBO(11, 11, 11, 0.533),
                offset: Offset(2, 2),
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),

        // EMAIL
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            controller: emailController,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Enter your email',
              filled: true,
              fillColor: const Color.fromARGB(
                255,
                162,
                148,
                148,
              ).withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(20),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // PASSWORD
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            controller: passwordController,
            obscureText: true,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Enter your password',
              filled: true,
              fillColor: const Color.fromARGB(
                255,
                174,
                165,
                165,
              ).withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(20),
            ),
          ),
        ),

        const SizedBox(height: 30),

        // CREATE ACCOUNT
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => createaccount()),
            );
          },
          style: TextButton.styleFrom(splashFactory: NoSplash.splashFactory),
          child: const Text(
            'Create Account',
            style: TextStyle(
              color: Color.fromRGBO(0, 0, 0, 0.529),
              fontFamily: 'Times New Roman',
              fontStyle: FontStyle.italic,
              decoration: TextDecoration.underline,
            ),
          ),
        ),

        // ✅ SIGN IN AS REGISTER (رجّعناه)
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => Register()),
            );
          },
          style: TextButton.styleFrom(splashFactory: NoSplash.splashFactory),
          child: const Text(
            'Sign in As Register?',
            style: TextStyle(
              color: Color.fromRGBO(0, 0, 0, 0.529),
              fontFamily: 'Times New Roman',
              fontStyle: FontStyle.italic,
              decoration: TextDecoration.underline,
            ),
          ),
        ),

        const SizedBox(height: 10),

        // LOGIN BUTTON
        ElevatedButton(
          onPressed: () => _login(context),
          style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFE8DADF),
            foregroundColor: Colors.black,
            minimumSize: const Size(200, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: const Text('Log in', style: TextStyle(fontSize: 18)),
        ),
      ],
    );
  }
}

class CustomerSign extends StatefulWidget {
  const CustomerSign({super.key});

  @override
  State<CustomerSign> createState() => Customerstatus();
}

class Customerstatus extends State<CustomerSign> {
  int currentPage = 0;

  final Map<String, List<Map<String, String>>> carCategories = {
    'Luxury': [
      {'image': 'assets/images/RollsRoyce.png', 'name': 'Rolls-Royce'},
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

  @override
  Widget build(BuildContext context) {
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
      endDrawer: Drawer(
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/sidebar.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Column(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/sidebar.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const DrawerHeader(
                  decoration: BoxDecoration(color: Colors.transparent),
                  child: Text(
                    'My Account',
                    style: TextStyle(
                      fontFamily: 'Times New Roman',
                      fontStyle: FontStyle.italic,
                      color: Color.fromARGB(255, 231, 225, 225),
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      ListTile(
                        leading: const Icon(
                          Icons.person,
                          color: Color.fromARGB(255, 231, 225, 225),
                        ),
                        title: const Text(
                          'Profile',
                          style: TextStyle(
                            color: Color.fromARGB(255, 231, 225, 225),
                          ),
                        ),
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Profile(),
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.call,
                          color: Color.fromARGB(255, 231, 225, 225),
                        ),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Call Us',
                              style: TextStyle(
                                color: Color.fromARGB(255, 231, 225, 225),
                              ),
                            ),
                            SizedBox(height: 6),
                            Padding(
                              padding: EdgeInsets.only(left: 12),
                              child: Text(
                                'Email: WheelHouse@email.com',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 12),
                              child: Text(
                                'Phone: +596123456789',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      ListTile(
                        leading: const Icon(
                          Icons.shopping_cart,
                          color: Color.fromARGB(255, 185, 179, 179),
                        ),
                        title: const Text(
                          'My Cart',
                          style: TextStyle(
                            color: Color.fromARGB(255, 185, 179, 179),
                          ),
                        ),
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MyCart(),
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.logout,
                          color: Color.fromARGB(255, 185, 179, 179),
                        ),
                        title: const Text(
                          'Logout',
                          style: TextStyle(
                            color: Color.fromARGB(255, 185, 179, 179),
                          ),
                        ),
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Manager(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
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
            top: 90,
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
                                final String brandName = car['name']!;

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        BrandCarsPage(brandName: brandName),
                                  ),
                                );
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

class BrandCarsPage extends StatelessWidget {
  final String brandName;

  const BrandCarsPage({super.key, required this.brandName});

  ImageProvider carImageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return FileImage(File(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<ar> brandCars = carsList
        .where((car) => car.brand == brandName)
        .toList();
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          brandName,
          style: const TextStyle(
            fontFamily: 'Times New Roman',
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
      ),
      body: brandCars.isEmpty
          ? const Center(
              child: Text(
                'No cars available',
                style: TextStyle(color: Colors.white70),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: brandCars.length,
              itemBuilder: (context, index) {
                final car = brandCars[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CarDetails(car: car),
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
    );
  }
}

class CarDetails extends StatelessWidget {
  final ar car;

  const CarDetails({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const BackButton(),
        title: Row(
          children: [
            if (car.brand == 'Rolls-Royce')
              Image.asset('assets/images/RollsRoyce.png', height: 60, width: 60)
            else if (car.brand == 'BMW')
              Image.asset('assets/images/bmw.png', height: 60, width: 60)
            else if (car.brand == 'Tesla')
              Image.asset('assets/images/tesla.png', height: 55)
            else if (car.brand == 'Dodge')
              Image.asset('assets/images/dodge.png', height: 55)
            else if (car.brand == 'Mercedes')
              Image.asset('assets/images/mercedes.png', height: 60, width: 60)
            else if (car.brand == 'Audi')
              Image.asset('assets/images/audi.png', height: 60, width: 60)
            else if (car.brand == 'Porsche')
              Image.asset('assets/images/porsche.png', height: 60, width: 60)
            else if (car.brand == 'Jeep')
              Image.asset('assets/images/jeep.png', height: 50)
            else if (car.brand == 'Nissan')
              Image.asset('assets/images/nissan.png', height: 55)
            else if (car.brand == 'Range Rover')
              Image.asset('assets/images/rangrover.png', height: 60, width: 60)
            else if (car.brand == 'Lamborghini')
              Image.asset('assets/images/lamp.png', height: 60, width: 60)
            else if (car.brand == 'Ferrari')
              Image.asset('assets/images/ferrari.png', height: 60, width: 60)
            else if (car.brand == 'Bugatti')
              Image.asset('assets/images/buggati.png', height: 60, width: 60)
            else if (car.brand == 'Aston Martin')
              Image.asset(
                'assets/images/astonmartin.png',
                height: 60,
                width: 60,
              )
            else if (car.brand == 'Toyota')
              Image.asset('assets/images/toyota.png', height: 55)
            else if (car.brand == 'Maserati')
              Image.asset('assets/images/maserati.png', height: 60, width: 60)
            else if (car.brand == 'Chevrolet')
              Image.asset('assets/images/chevrolet.png', height: 55)
            else if (car.brand == 'Mustang')
              Image.asset('assets/images/mustang.png', height: 50)
            else if (car.brand == 'Ford')
              Image.asset('assets/images/ford.png', height: 55)
            else if (car.brand == 'McLaren')
              Image.asset('assets/images/mclaren.png', height: 60, width: 60)
            else if (car.brand == 'Bentley')
              Image.asset('assets/images/bentley.png', height: 60, width: 60)
            else if (car.brand == 'Volkswagen')
              Image.asset('assets/images/volkswagen.png', height: 55)
            else if (car.brand == 'Skoda')
              Image.asset('assets/images/skoda.png', height: 55)
            else if (car.brand == 'Lexus')
              Image.asset('assets/images/lexus.png', height: 55)
            else if (car.brand == 'Subaru')
              Image.asset('assets/images/subaru.png', height: 55)
            else if (car.brand == 'Acura')
              Image.asset('assets/images/Acura.png', height: 55)
            else if (car.brand == 'Kia')
              Image.asset('assets/images/kia.png', height: 55)
            else
              const SizedBox(), // default empty if brand not found

            const SizedBox(width: 10),
            Text(
              car.brand, // show brand name as text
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
                    car.brand == 'Rolls-Royce'
                        ? 'assets/images/rollsback.png'
                        : car.brand == 'BMW'
                        ? 'assets/images/bmwback.png'
                        : car.brand == 'Dodge'
                        ? 'assets/images/Dodgeback.png'
                        : car.brand == 'McLaren'
                        ? 'assets/images/mcLarenback.png'
                        : car.brand == 'Tesla'
                        ? 'assets/images/teslaback.png'
                        : car.brand == 'Mercedes'
                        ? 'assets/images/mercedesback.png'
                        : car.brand == 'Range Rover'
                        ? 'assets/images/rangback.png'
                        : car.brand == 'Lamborghini'
                        ? 'assets/images/lamboback.png'
                        : car.brand == 'Subaru'
                        ? 'assets/images/Subaruback.png'
                        : car.brand == 'Toyota'
                        ? 'assets/images/Toyotaback.png'
                        : car.brand == 'Bentley'
                        ? 'assets/images/bentleyback.png'
                        : car.brand == 'Audi'
                        ? 'assets/images/audiback.png'
                        : car.brand == 'Mustang'
                        ? 'assets/images/Mustangback.png'
                        : car.brand == 'Jaguar'
                        ? 'assets/images/Jaguarback.png'
                        : car.brand == 'Honda'
                        ? 'assets/images/Hondaback.png'
                        : car.brand == 'Chevrolet'
                        ? 'assets/images/Chevroletback.png'
                        : car.brand == 'Ford'
                        ? 'assets/images/fordback.png'
                        : car.brand == 'Jeep'
                        ? 'assets/images/Jeepback.png'
                        : car.brand == 'Skoda'
                        ? 'assets/images/skoda.png'
                        : car.brand == 'Lexus'
                        ? 'assets/images/Lexusback.png'
                        : car.brand == 'Acura'
                        ? 'assets/images/Acuraback.png'
                        : car.brand == 'Kia'
                        ? 'assets/images/Kiaback.png'
                        : car.brand == 'Porsche'
                        ? 'assets/images/porscheback.png'
                        : car.brand == 'Aston Martin'
                        ? 'assets/images/astonmartinback.png'
                        : car.brand == 'Bugatti'
                        ? 'assets/images/bugattiback.png'
                        : car.brand == 'Maserati'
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
                  child: car.mainImage.isEmpty
                      ? Image.asset(
                          'assets/images/default.png', // default image if nothing set
                          height: 230,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : car.mainImage.startsWith('assets/')
                      ? Image.asset(
                          car.mainImage, // already an asset path
                          height: 230,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : Image.file(
                          File(car.mainImage), // local file path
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
                      infoRow('Name', car.name),
                      infoRow('Available', car.rented ? 'No' : 'Yes'),
                      infoRow('Price per day', '${car.price} ₪'),
                      infoRow('Color', car.color),
                      infoRow('Fuel', car.fual == 0 ? 'Electric' : 'Fuel'),
                      infoRow('Top Speed', '${car.topspeed} km/h'),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(child: imageCard(car.sideImage, 'Side View')),
                    const SizedBox(width: 12),
                    Expanded(child: imageCard(car.interiorImage, 'Interior')),
                    const SizedBox(width: 12),
                    Expanded(child: imageCard(car.backImage, 'Back View')),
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
                      _showRentDialog(context, car);
                    },
                    child: const Text(
                      'Add',
                      style: TextStyle(
                        color: Colors.black,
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

  // ================= IMAGE CARD =================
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

  // ================= RENT DIALOG =================
  void _showRentDialog(BuildContext context, ar car) {
    DateTime? startDate;
    DateTime? endDate;
    int totalDays = 0;
    double totalPrice = 0;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                'Select Rental Dates',
                style: TextStyle(color: Colors.white),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.date_range, color: Colors.white),
                    title: Text(
                      startDate == null
                          ? 'Select start date'
                          : startDate!.toLocal().toString().split(' ')[0],
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );

                      if (picked != null) {
                        setState(() {
                          startDate = picked;
                          if (endDate != null &&
                              endDate!.isBefore(startDate!)) {
                            endDate = null;
                            totalDays = 0;
                            totalPrice = 0;
                          }
                        });
                      }
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.event, color: Colors.white),
                    title: Text(
                      endDate == null
                          ? 'Select end date'
                          : endDate!.toLocal().toString().split(' ')[0],
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: startDate == null
                        ? null
                        : () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: startDate!.add(
                                const Duration(days: 1),
                              ),
                              firstDate: startDate!.add(
                                const Duration(days: 1),
                              ),
                              lastDate: DateTime.now().add(
                                const Duration(days: 365),
                              ),
                            );
                            if (picked != null) {
                              setState(() {
                                endDate = picked;
                                totalDays = endDate!
                                    .difference(startDate!)
                                    .inDays;
                                totalPrice = (totalDays * car.price).toDouble();
                              });
                            }
                          },
                  ),
                  if (totalDays > 0)
                    Column(
                      children: [
                        Text(
                          'Days: $totalDays',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Total Price: $totalPrice ₪',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed:
                      (startDate == null || endDate == null || totalDays <= 0)
                      ? null
                      : () {
                          cartItems.add(
                            CartItem(
                              car: car,
                              startDate: startDate!,
                              endDate: endDate!,
                              totalPrice: totalPrice,
                            ),
                          );
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Car added to cart successfully'),
                            ),
                          );
                        },
                  child: const Text('Confirm'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class Profile extends StatefulWidget {
  const Profile({Key? key}) : super(key: key);

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  late Client currentClient;

  @override
  void initState() {
    super.initState();

    // المستخدم الحالي (أول عنصر = آخر واحد سجل دخول)
    currentClient = clientsList.first;

    emailController = TextEditingController(text: currentClient.email);
    passwordController = TextEditingController(text: currentClient.password);
  }

  void _saveChanges() {
    setState(() {
      currentClient.email = emailController.text.trim();
      currentClient.password = passwordController.text.trim();
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Changes saved successfully')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const CustomerSign()),
            );
          },
        ),
        backgroundColor: Colors.black,
        title: Row(
          children: const [
            Icon(Icons.person, color: Color.fromARGB(255, 150, 142, 142)),
            SizedBox(width: 10),
            Text(
              'Customer',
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
          Positioned.fill(
            child: Image.asset(
              'assets/images/backgrounduser.png',
              fit: BoxFit.cover,
            ),
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 40),

                    // NAME
                    Text(
                      'Welcome Back ${currentClient.fullName} !',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 32,
                        fontStyle: FontStyle.italic,
                        fontFamily: 'Times New Roman',
                      ),
                    ),

                    const SizedBox(height: 40),

                    // IMAGE (✅ الحل هنا)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child:
                          currentClient.imageUrl.isNotEmpty &&
                              File(currentClient.imageUrl).existsSync()
                          ? Image.file(
                              File(currentClient.imageUrl),
                              height: 200,
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              'assets/images/user.png',
                              height: 200,
                              fit: BoxFit.cover,
                            ),
                    ),

                    const SizedBox(height: 40),

                    // EMAIL
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: TextField(
                        controller: emailController,
                        decoration: InputDecoration(
                          labelText: 'Your Email',
                          filled: true,
                          fillColor: const Color.fromARGB(179, 224, 207, 207),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // PASSWORD
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: TextField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock),
                          filled: true,
                          fillColor: const Color.fromARGB(179, 224, 207, 207),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // SAVE BUTTON
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: ElevatedButton(
                        onPressed: _saveChanges,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            180,
                            180,
                            180,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Save Changes',
                          style: TextStyle(
                            color: Color.fromARGB(255, 90, 90, 90),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyCart extends StatefulWidget {
  const MyCart({super.key});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const CustomerSign()),
            );
          },
        ),
        title: const Text(
          'My Cart',
          style: TextStyle(
            fontFamily: 'Times New Roman',
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
      ),
      body: cartItems.isEmpty
          ? const Center(
              child: Text(
                'Cart is empty',
                style: TextStyle(color: Colors.white70),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            // IMAGE
                            ClipRRect(
                              borderRadius: const BorderRadius.horizontal(
                                left: Radius.circular(16),
                              ),
                              child: SizedBox(
                                width: 90,
                                height: 90,
                                child: item.car.mainImage.isEmpty
                                    ? Image.asset(
                                        'assets/images/default.png',
                                        fit: BoxFit.cover,
                                      )
                                    : item.car.mainImage.startsWith('assets/')
                                    ? Image.asset(
                                        item.car.mainImage,
                                        fit: BoxFit.cover,
                                      )
                                    : Image.file(
                                        File(item.car.mainImage),
                                        fit: BoxFit.cover,
                                      ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // INFO
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.car.name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'From: ${item.startDate.toString().substring(0, 10)}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                    ),
                                  ),
                                  Text(
                                    'To: ${item.endDate.toString().substring(0, 10)}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                    ),
                                  ),
                                  Text(
                                    'Total: ${item.totalPrice} ₪',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // DELETE
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  cartItems.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                // VERIFY BUTTON
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: GestureDetector(
                    onTap: cartItems.isEmpty ? null : _verifyRental,
                    child: Container(
                      height: 55,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: LinearGradient(
                          colors: cartItems.isEmpty
                              ? [Colors.grey.shade700, Colors.grey.shade600]
                              : [Colors.white, Colors.grey.shade400],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.verified, color: Colors.black),
                          SizedBox(width: 8),
                          Text(
                            'Verify Rental',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  /// ================= VERIFY LOGIC =================
  void _verifyRental() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm'),
        content: const Text('Are you sure you want to rent these cars?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              _confirmRental();
              Navigator.pop(context);
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  /// ================= CONFIRM RENTAL =================
  void _confirmRental() {
    if (cartItems.isEmpty) return;

    if (clientsList.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('No client available!')));
      return;
    }

    final Client currentClient = clientsList.first;

    for (var item in cartItems) {
      item.car.rented = true;

      rentalsList.add(
        Rental(
          car: item.car,
          startDate: item.startDate,
          endDate: item.endDate,
          totalPrice: item.totalPrice,
          client: currentClient,
        ),
      );
    }

    setState(() {
      cartItems.clear();
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Cars rented successfully!')));
  }
}

class createaccount extends StatefulWidget {
  const createaccount({super.key});

  @override
  State<createaccount> createState() => CreateAccountState();
}

class CreateAccountState extends State<createaccount> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController verifyPasswordController =
      TextEditingController();

  File? selectedImage;

  @override
  Widget build(BuildContext context) {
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
          children: const [
            Icon(Icons.person, color: Color.fromARGB(255, 150, 142, 142)),
            SizedBox(width: 10),
            Text(
              'Customer',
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
          Positioned.fill(
            child: Image.asset(
              'assets/images/usercreate.png',
              fit: BoxFit.cover,
            ),
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Welcome to ',
                              style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 32,
                                fontStyle: FontStyle.italic,
                                fontFamily: 'Times New Roman',
                              ),
                            ),
                            const TextSpan(
                              text: 'WheelHouse',
                              style: TextStyle(
                                color: Color.fromARGB(255, 166, 8, 8),
                                fontSize: 32,
                                fontStyle: FontStyle.italic,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            WidgetSpan(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: Image.asset(
                                  'assets/images/brand.png',
                                  width: 40,
                                  height: 40,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  /// IMAGE PICKER (نفس التصميم)
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 120,
                        left: 40,
                        right: 40,
                      ),
                      child: GestureDetector(
                        onTap: () async {
                          final XFile? picked = await ImagePicker().pickImage(
                            source: ImageSource.gallery,
                          );
                          if (picked != null) {
                            setState(() {
                              selectedImage = File(picked.path);
                            });
                          }
                        },
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.grey[300],
                          ),
                          child: selectedImage != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.file(
                                    selectedImage!,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                )
                              : Center(
                                  child: Text(
                                    'Tap to upload image',
                                    style: TextStyle(color: Colors.grey[700]),
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 350,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        _field(nameController, 'Name'),
                        _field(emailController, 'Email'),
                        _field(
                          passwordController,
                          'Password',
                          obscure: true,
                          icon: Icons.lock,
                        ),
                        _field(
                          verifyPasswordController,
                          'Verify Password',
                          obscure: true,
                          icon: Icons.lock_outline,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 20,
                          ),
                          child: ElevatedButton(
                            onPressed: _createAccount,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                180,
                                180,
                                180,
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 20,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              'Create Account',
                              style: TextStyle(
                                color: Color.fromARGB(255, 90, 90, 90),
                                fontSize: 18,
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(
    TextEditingController c,
    String text, {
    bool obscure = false,
    IconData? icon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
      child: TextField(
        controller: c,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: text,
          prefixIcon: icon != null ? Icon(icon) : null,
          filled: true,
          fillColor: const Color.fromARGB(179, 224, 207, 207),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  bool _isValidEmail(String email) {
    final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  void _createAccount() {
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text;
    String verify = verifyPasswordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty || verify.isEmpty) {
      _msg('Please fill all fields');
      return;
    }

    // ✅ فحص صيغة الإيميل
    if (!_isValidEmail(email)) {
      _msg('Please enter a valid email');
      return;
    }

    if (password != verify) {
      _msg('Passwords do not match');
      return;
    }

    if (Manager.emailExists(email)) {
      _msg('Email already exists');
      return;
    }

    Manager.AddCustomer(
      Client(
        fullName: name,
        email: email,
        password: password,
        imageUrl: selectedImage?.path ?? '',
      ),
    );

    _msg('Account created successfully');
    Navigator.pop(context);
  }

  void _msg(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }
}
