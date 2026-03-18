import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:ui';
import 'package:project_app/Manager.dart';
import 'package:project_app/Cars.dart';
import 'package:project_app/mployee.dart';
import 'ar.dart';
import 'Rental.dart';

class Employee extends StatefulWidget {
  const Employee({super.key});

  @override
  State<Employee> createState() => _EmployeeState();
}

class _EmployeeState extends State<Employee> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _loginEmployee() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    mployee? loggedEmployee;

    for (var emp in employeesList) {
      if (emp.email == email && emp.password == password) {
        loggedEmployee = emp;
        break;
      }
    }

    if (loggedEmployee == null) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Login Failed'),
          content: const Text(
            'Email or password is incorrect\nor account not created',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    // ✅ حفظ الموظف الحالي
    currentEmployee = loggedEmployee;

    // ✅ الانتقال بعد تسجيل الدخول
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Employeesignin()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Employee Login',
          style: TextStyle(
            fontFamily: 'Times New Roman',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 0, 0, 0),
            shadows: [
              Shadow(
                blurRadius: 10,
                color: Color.fromRGBO(21, 22, 21, 0.533),
                offset: Offset(2, 2),
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),

        // EMAIL (نفس التصميم)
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
                171,
                168,
                168,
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

        // PASSWORD (نفس التصميم)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            controller: passwordController,
            obscureText: true,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: 'Enter your password',
              filled: true,
              fillColor: Colors.white.withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(20),
            ),
          ),
        ),

        const SizedBox(height: 30),

        // LOGIN BUTTON (نفس التصميم)
        ElevatedButton(
          onPressed: _loginEmployee,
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

class Employeesignin extends StatefulWidget {
  const Employeesignin({super.key});

  @override
  State<Employeesignin> createState() => _EmployeesigninState();
}

class _EmployeesigninState extends State<Employeesignin> {
  int currentIndex = 0;
  final PageController controller = PageController();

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
            SizedBox(width: 10),

            Text(
              'Employee',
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
                image: AssetImage('assets/images/empoyeeback.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            children: [
              ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    color: const Color.fromARGB(
                      255,
                      204,
                      189,
                      189,
                    ).withOpacity(0.4),
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        barItem(Icons.build, 'Maintenance', 0),
                        barItem(Icons.directions_car, 'Cars', 1),
                        barItem(Icons.list_alt, 'Catalog', 2),
                        barItem(Icons.person, 'Profile', 3),
                      ],
                    ),
                  ),
                ),
              ),

              Expanded(child: pages()),
            ],
          ),
        ],
      ),
    );
  }

  Widget pages() {
    return PageView(
      controller: controller,
      onPageChanged: (index) {
        setState(() {
          currentIndex = index;
        });
      },

      children: [
        Maintenance(page: 'Employee'),
        Manage(page: 'Employee'), // directly use Manage widget here
        Cars(page: 'Employee'),
        MyProfile(),
      ],
    );
  }

  Widget barItem(IconData icon, String text, int index) {
    final bool active = currentIndex == index;

    return GestureDetector(
      onTap: () {
        controller.animateToPage(
          index,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: Column(
        children: [
          Icon(
            icon,
            size: 30,
            color: active
                ? const Color.fromARGB(255, 0, 0, 0)
                : Colors.grey[700],
          ),
          Text(
            text,
            style: TextStyle(
              color: active
                  ? const Color.fromARGB(255, 0, 0, 0)
                  : Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}

class Cars extends StatelessWidget {
  final String page;
  const Cars({super.key, required this.page});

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
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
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
                                          const RollsRoyce(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'BMW') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const BMW(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Maserati') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Maserati(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Range Rover') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const RangeRover(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Ferrari') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Ferrari(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Lamborghini') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Lamborghini(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Bentley') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Bentley(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Porsche') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Porsche(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Mercedes') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Mercedes(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Aston Martin') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const AstonMartin(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Bugatti') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Bugatti(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'McLaren') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const McLaren(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Audi') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Audi(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Dodge') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Dodge(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Jaguar') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Jaguar(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Mustang') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Mustang(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Chevrolet') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Chevrolet(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Jeep') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Jeep(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Honda') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Honda(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Toyota') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Toyota(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Kia') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Kia(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Ford') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Ford(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Skoda') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Skoda(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Tesla') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Tesla(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Acura') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Acura(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Nissan') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Nissan(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Volkswagen') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Volkswagen(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Subaru') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Subaru(status: 'Employee'),
                                    ),
                                  );
                                } else if (carName == 'Lexus') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Lexus(status: 'Employee'),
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

class Manage extends StatelessWidget {
  final String page;
  const Manage({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                      0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddCar(page: this.page),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Add car',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.add, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                       0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Remove(page: this.page),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Remove Car',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.delete, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                        0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => ViewCars(page: page)),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'View Car',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.view_agenda, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                       0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RentedCars(page: page),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Rented Cars',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.car_rental_rounded,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AddCar extends StatefulWidget {
  final String page;
  const AddCar({super.key, required this.page});

  @override
  State<AddCar> createState() => _AddCarState(page: page);
}

class _AddCarState extends State<AddCar> {
  final String page;
  _AddCarState({required this.page});

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController colorController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController fuelController = TextEditingController();
  final TextEditingController speedController = TextEditingController();

  String? selectedBrand;
  bool rented = false;

  File? mainImageFile;
  File? sideImageFile;
  File? interiorImageFile;
  File? backImageFile;

  final List<Map<String, String>> cars = const [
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
    {'image': 'assets/images/bmw.png', 'name': 'BMW'},
    {'image': 'assets/images/tesla.png', 'name': 'Tesla'},
    {'image': 'assets/images/audi.png', 'name': 'Audi'},
    {'image': 'assets/images/chevrolet.png', 'name': 'Chevrolet'},
    {'image': 'assets/images/mustang.png', 'name': 'Mustang'},
    {'image': 'assets/images/Jaguar.png', 'name': 'Jaguar'},
    {'image': 'assets/images/dodge.png', 'name': 'Dodge'},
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
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (page == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),
        title: const Text(
          'WheelHouse',
          style: TextStyle(fontStyle: FontStyle.italic),
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              widget.page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  buildTextField(nameController, 'Name of the Car'),
                  buildTextField(colorController, 'Color'),
                  buildNumberField(numberController, 'Number of Cars'),
                  buildNumberField(priceController, 'Price'),
                  buildNumberField(fuelController, 'Fuel'),
                  buildNumberField(speedController, 'Top Speed'),

                  const SizedBox(height: 15),

                  DropdownButtonFormField<String>(
                    value: selectedBrand,
                    dropdownColor: Colors.black,
                    validator: (value) => value == null ? 'Select brand' : null,
                    hint: const Text(
                      'Select Brand',
                      style: TextStyle(color: Colors.grey),
                    ),
                    items: cars.map((car) {
                      return DropdownMenuItem<String>(
                        value: car['name'],
                        child: Row(
                          children: [
                            Image.asset(car['image']!, width: 30),
                            const SizedBox(width: 10),
                            Text(car['name']!),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedBrand = value;
                      });
                    },
                  ),

                  CheckboxListTile(
                    title: const Text('Rented'),
                    value: rented,
                    onChanged: (value) {
                      setState(() {
                        rented = value ?? false;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        imagePickerBox(
                          'Main Image',
                          (f) => setState(() => mainImageFile = f),
                          mainImageFile,
                        ),
                        imagePickerBox(
                          'Side Image',
                          (f) => setState(() => sideImageFile = f),
                          sideImageFile,
                        ),
                        imagePickerBox(
                          'Interior Image',
                          (f) => setState(() => interiorImageFile = f),
                          interiorImageFile,
                        ),
                        imagePickerBox(
                          'Back Image',
                          (f) => setState(() => backImageFile = f),
                          backImageFile,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        carsList.add(
                          ar(
                            name: nameController.text,
                            color: colorController.text,
                            brand: selectedBrand!,
                            numberofcar: int.parse(numberController.text),
                            rented: rented,
                            price: int.parse(priceController.text),
                            fual: int.parse(fuelController.text),
                            topspeed: int.parse(speedController.text),
                            mainImage: mainImageFile?.path ?? '',
                            sideImage: sideImageFile?.path ?? '',
                            interiorImage: interiorImageFile?.path ?? '',
                            backImage: backImageFile?.path ?? '',
                            inMaintenance: false,
                          ),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Car Added Successfully'),
                          ),
                        );

                        clearForm();
                      }
                    },
                    child: const Text('Add Car'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void clearForm() {
    nameController.clear();
    colorController.clear();
    numberController.clear();
    priceController.clear();
    fuelController.clear();
    speedController.clear();
    setState(() {
      selectedBrand = null;
      rented = false;
      mainImageFile = null;
      sideImageFile = null;
      interiorImageFile = null;
      backImageFile = null;
    });
  }
}

Widget buildTextField(TextEditingController c, String hint) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: TextFormField(
      controller: c,
      textAlign: TextAlign.center,
      validator: (v) => v == null || v.isEmpty ? 'Required' : null,
      decoration: inputDecoration(hint),
    ),
  );
}

Widget buildNumberField(TextEditingController c, String hint) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: TextFormField(
      controller: c,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      validator: (v) => v == null || int.tryParse(v) == null ? 'Invalid' : null,
      decoration: inputDecoration(hint),
    ),
  );
}

// WIDGET لاختيار الصور
Widget imagePickerBox(
  String type,
  Function(File) onImageSelected,
  File? imageFile,
) {
  return GestureDetector(
    onTap: () async {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        onImageSelected(File(pickedFile.path));
      }
    },
    child: Container(
      width: 150,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.1),
        border: Border.all(color: Colors.grey),
      ),
      child: imageFile != null
          ? Image.file(imageFile, fit: BoxFit.cover)
          : Center(child: Text(type)),
    ),
  );
}

// DECORATION للفورم
InputDecoration inputDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: Color.fromARGB(179, 0, 0, 0)),
    filled: true,
    fillColor: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.1),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    ),
    contentPadding: const EdgeInsets.all(18),
  );
}

Widget uploadBox(String text) {
  return Padding(
    padding: const EdgeInsets.only(right: 15),
    child: Container(
      width: 180,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.black54),
        ),
      ),
    ),
  );
}

class Remove extends StatefulWidget {
  final String page;
  const Remove({super.key, required this.page});

  @override
  State<Remove> createState() => _RemoveState();
}

class _RemoveState extends State<Remove> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController searchController = TextEditingController();
  final TextEditingController reasonController = TextEditingController();

  ar? selectedCar;

  final List<Map<String, String>> cars = const [
    {'image': 'assets/images/toyota.png', 'name': 'Toyota'},
    {'image': 'assets/images/honda.png', 'name': 'Honda'},
    {'image': 'assets/images/kia.png', 'name': 'Kia'},
    {'image': 'assets/images/ford.png', 'name': 'Ford'},
    {'image': 'assets/images/bmw.png', 'name': 'BMW'},
    {'image': 'assets/images/tesla.png', 'name': 'Tesla'},
  ];

  void loadCar() {
    try {
      ar car = carsList.firstWhere(
        (c) => c.name.toLowerCase() == searchController.text.toLowerCase(),
      );

      setState(() {
        selectedCar = car;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Car not found')));
    }
  }

  void removeCar() {
    if (_formKey.currentState!.validate() && selectedCar != null) {
      setState(() {
        if (selectedCar!.numberofcar > 1) {
          // لو الكمية أكبر من 1، نقصها فقط
          selectedCar!.numberofcar--;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Quantity decreased by 1')),
          );
        } else {
          // لو الكمية 1، احذف السيارة من الليست
          carsList.remove(selectedCar);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Car removed completely')),
          );
        }

        // إعادة تعيين الـ UI
        selectedCar = null;
        searchController.clear();
        reasonController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final page = widget.page;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (page == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
          },
        ),
        title: const Text('WheelHouse'),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              widget.page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // 🔍 SEARCH
                TextField(
                  controller: searchController,
                  textAlign: TextAlign.center,
                  onSubmitted: (_) => loadCar(),
                  decoration: inputDecoration('Name of the Car'),
                ),

                const SizedBox(height: 10),

                ElevatedButton(onPressed: loadCar, child: const Text('Load')),

                const SizedBox(height: 25),

                if (selectedCar != null)
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // CONFIRM DATA
                        Text(
                          'Car Found',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Name: ${selectedCar!.name}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        Text(
                          'Color: ${selectedCar!.color}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        Text(
                          'Brand: ${selectedCar!.brand}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        Text(
                          'Quantity: ${selectedCar!.numberofcar}',
                          style: const TextStyle(fontSize: 16),
                        ),

                        const SizedBox(height: 20),

                        // REASON
                        TextFormField(
                          controller: reasonController,
                          textAlign: TextAlign.center,
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Enter reason' : null,
                          decoration: inputDecoration(
                            'Why you want to remove it',
                          ),
                        ),

                        const SizedBox(height: 30),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red[300],
                          ),
                          onPressed: removeCar,
                          child: const Text('Remove Car'),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MyProfile extends StatefulWidget {
  const MyProfile({super.key});

  @override
  State<MyProfile> createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  late mployee employee;

  @override
  void initState() {
    super.initState();

    // الموظف اللي عمل Login
    employee = currentEmployee!;

    emailController = TextEditingController(text: employee.email);
    passwordController = TextEditingController(text: employee.password);
  }

  void _saveChanges() {
    setState(() {
      employee.email = emailController.text.trim();
      employee.password = passwordController.text.trim();
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Changes saved successfully')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/empoyeeback.png',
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

                    // 🔹 نفس التصميم – الاسم ديناميكي
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Welcome Back ${employee.fullName} !',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 32,
                          fontStyle: FontStyle.italic,
                          fontFamily: 'Times New Roman',
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // 🔹 نفس مكان الصورة – لكن من الحساب
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          employee.imageUrl, // 👈 الصورة من الليست
                          height: 200,
                          fit: BoxFit.cover,
                        ),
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

                    // SAVE BUTTON (نفسه)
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

class mycart extends StatelessWidget {
  const mycart({super.key});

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
              MaterialPageRoute(builder: (context) => const Employeesignin()),
            );
          },
        ),
        backgroundColor: Colors.black,
        title: Row(
          children: const [
            Icon(
              Icons.shopping_cart,
              color: Color.fromARGB(255, 150, 142, 142),
            ),
            SizedBox(width: 10),
            Text(
              'My Cart',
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

            body: Column(
              children: [
                Expanded(child: Container()), // pushes button down
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 180, 180, 180),
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 40,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Verify',
                      style: TextStyle(
                        color: Color.fromARGB(255, 90, 90, 90),
                        fontSize: 18,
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
    );
  }
}

class Maintenance extends StatefulWidget {
  final String page;
  const Maintenance({super.key, required this.page});

  @override
  State<Maintenance> createState() => _MaintenanceState();
}

class _MaintenanceState extends State<Maintenance> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ===== BACKGROUND =====
          Positioned.fill(
            child: Image.asset(
              widget.page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),

          Column(
            children: [
              const SizedBox(height: 20),

              // ===== MAINTENANCE LIST =====
              Expanded(
                child: maintenanceList.isEmpty
                    ? const Center(
                        child: Text(
                          'No cars in maintenance',
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: maintenanceList.length,
                        itemBuilder: (context, index) {
                          final item = maintenanceList[index];

                          return Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    ClipRRect(
                                      child: SizedBox(
                                        width: 90,
                                        height: 90,
                                        child: item.car.mainImage.isEmpty
                                            ? Image.asset(
                                                'assets/images/default.png',
                                                fit: BoxFit.cover,
                                              )
                                            : item.car.mainImage.startsWith(
                                                'assets/',
                                              )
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
                                    const Spacer(),

                                    // ===== DELETE BUTTON =====
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          // إعادة حالة السيارة
                                          item.car.inMaintenance = false;

                                          // حذف من قائمة الصيانة
                                          maintenanceList.removeAt(index);
                                        });
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // ===== CAR NAME =====
                                Text(
                                  item.car.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                // ===== DESCRIPTION =====
                                Text(
                                  item.description,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class RentedCars extends StatelessWidget {
  final String page;
  const RentedCars({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (page == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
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
          Positioned.fill(
            child: Image.asset(
              page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),
          rentalsList.isEmpty
              ? const Center(
                  child: Text(
                    'No rented cars yet',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 20,
                  ),
                  itemCount: rentalsList.length,
                  itemBuilder: (context, index) {
                    final rental = rentalsList[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 90,
                                height: 90,
                                child: rental.car.mainImage.isEmpty
                                    ? Image.asset(
                                        'assets/images/default.png',
                                        fit: BoxFit.cover,
                                      )
                                    : rental.car.mainImage.startsWith('assets/')
                                    ? Image.asset(
                                        rental.car.mainImage,
                                        fit: BoxFit.cover,
                                      )
                                    : Image.file(
                                        File(rental.car.mainImage),
                                        fit: BoxFit.cover,
                                      ),
                              ),

                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      rental.car.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      'User: ${rental.client.fullName}',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                      ),
                                    ),
                                    Text(
                                      'From: ${rental.startDate.toString().substring(0, 10)}',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                      ),
                                    ),
                                    Text(
                                      'To: ${rental.endDate.toString().substring(0, 10)}',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }
}

class ViewCars extends StatefulWidget {
  final String page;

  const ViewCars({super.key, required this.page});

  @override
  State<ViewCars> createState() => _ViewCarsState();
}

class _ViewCarsState extends State<ViewCars> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    /// فلترة حسب البحث
    final filteredCars = carsList.where((car) {
      return car.name.toLowerCase().contains(searchText.toLowerCase()) ||
          car.brand.toLowerCase().contains(searchText.toLowerCase());
    }).toList();

    /// تجميع حسب البراند
    final Map<String, List<ar>> groupedCars = {};
    for (var car in filteredCars) {
      groupedCars.putIfAbsent(car.brand, () => []);
      groupedCars[car.brand]!.add(car);
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            if (widget.page == 'Employee') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Employeesignin()),
              );
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ManagerSign()),
              );
            }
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
          Positioned.fill(
            child: Image.asset(
              widget.page == 'Manager'
                  ? 'assets/images/managerback.png'
                  : 'assets/images/empoyeeback.png',
              fit: BoxFit.cover,
            ),
          ),

          /// SEARCH BAR
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search...',
                filled: true,
                fillColor: const Color.fromARGB(255, 160, 154, 154),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          /// LIST
          Positioned(
            top: 90,
            left: 0,
            right: 0,
            bottom: 0,
            child: groupedCars.isEmpty
                ? const Center(
                    child: Text(
                      'No cars found',
                      style: TextStyle(
                        color: Color.fromARGB(255, 0, 0, 0),
                        fontSize: 18,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    itemCount: groupedCars.keys.length,
                    itemBuilder: (context, index) {
                      final brand = groupedCars.keys.elementAt(index);
                      final brandCars = groupedCars[brand]!;

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// BRAND NAME
                            Text(
                              brand,
                              style: const TextStyle(
                                color: Color.fromARGB(255, 0, 0, 0),
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),

                            /// CARS
                            ...brandCars.map(
                              (car) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                child: Row(
                                  children: [
                                    _carImage(car.mainImage),
                                    const SizedBox(width: 16),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          car.name,
                                          style: const TextStyle(
                                            color: Color.fromARGB(255, 0, 0, 0),
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Available: ${car.numberofcar}',
                                          style: TextStyle(
                                            color: const Color.fromARGB(
                                              199,
                                              0,
                                              0,
                                              0,
                                            ),
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  /// IMAGE HANDLER
  Widget _carImage(String imagePath) {
    if (imagePath.isEmpty) {
      return Image.asset(
        'assets/images/car_placeholder.png',
        width: 80,
        height: 60,
        fit: BoxFit.cover,
      );
    }

    if (imagePath.startsWith('assets/')) {
      return Image.asset(imagePath, width: 80, height: 60, fit: BoxFit.cover);
    }

    return Image.file(
      File(imagePath),
      width: 80,
      height: 60,
      fit: BoxFit.cover,
    );
  }
}
