import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project_app/Customer.dart';
import 'dart:ui';
import 'package:project_app/Cars.dart';
import 'package:project_app/Employee.dart';
import 'Client.dart';
import 'mployee.dart';
import 'ar.dart';
import 'Rental.dart';

List<mployee> employeesList = [];
List<Client> clientsList = [];
Client? currentClient;
mployee? currentEmployee;
class Manager extends StatefulWidget {
  const Manager({super.key});

  static bool emailExists(String email) {
    return clientsList.any((c) => c.email == email);
  }

  static void AddCustomer(Client client) {
    clientsList.add(client);
  }

  @override
  State<Manager> createState() => MangerState();
}

class MangerState extends State<Manager> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  int currentPage = 0;

  void _login(BuildContext context) {
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    if (email != "WheelHouse@gmail.com" || password != "Wheel1234") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email or password is incorrect')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const ManagerSign()),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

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
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(
                  width: 300,
                  height: 500,
                  color: Colors.white.withOpacity(0.2),
                  child: PageView(
                    onPageChanged: (index) {
                      setState(() {
                        currentPage = index;
                      });
                    },
                    children: [
                      loginPage(),
                      Employee(),
                      Customer(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: currentPage == index ? 30 : 15,
                  height: 4,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? Colors.white
                        : Colors.white54,
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget loginPage() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Manager Login',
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            controller: emailController,
            decoration: InputDecoration(
              hintText: 'Enter your email',
              filled: true,
              fillColor: Colors.white.withOpacity(0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(20),
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            controller: passwordController,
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
            obscureText: true,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 30),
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

class ManagerSign extends StatefulWidget {
  const ManagerSign({super.key});

  @override
  State<ManagerSign> createState() => ManagerPage();
}

class ManagerPage extends State<ManagerSign> {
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
              'Manager',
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
                image: AssetImage('assets/images/managerback.png'),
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
                      253,
                      253,
                      253,
                    ).withOpacity(0.4),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          barItem(Icons.build, 'Maintenance', 0),
                          barItem(Icons.directions_car, 'Cars', 1),
                          barItem(Icons.group, 'Employees', 2),
                          barItem(Icons.people_alt, 'Customers', 3),
                          barItem(Icons.list_alt, 'Catalog', 4),
                          barItem(Icons.person, 'Profile', 5),
                        ],
                      ),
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
        Maintenance(page: 'Manager'),
        Manage(page: 'Manager'),
        ManageEmployee(),
        ManageCustomer(),
        ManagerCars(page: 'Manager'),

        ManagerProfile(),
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

class ManageEmployee extends StatelessWidget {
  const ManageEmployee({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/managerback.png',
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 250,
                  height: 70, // increased height
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                        0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => AddEmployee()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Add Employee',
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
                  width: 250,
                  height: 70, // incr increased height
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                        0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => RemoveEmployee()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Remove Employee',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.remove, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: 250,
                  height: 70, // incr
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                        0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => ViewEmployee()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'View Employee',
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
                  width: 250,
                  height: 70, // incr
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                        0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => UpdateEmployee()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Update Employee',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.update, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class UpdateEmployee extends StatefulWidget {
  const UpdateEmployee({super.key});

  @override
  State<UpdateEmployee> createState() => _UpdateEmployeeState();
}

class _UpdateEmployeeState extends State<UpdateEmployee> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  mployee? loadedEmployee;
  File? selectedImageFile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('WheelHouse'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 🔑 EMAIL
              TextFormField(
                controller: emailController,
                textAlign: TextAlign.center,
                decoration: _inputDecoration('Employee Email'),
                validator: (v) => v == null || v.isEmpty ? 'Enter email' : null,
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _loadEmployee,
                child: const Text('Load Employee'),
              ),
              const SizedBox(height: 20),

              // NAME
              TextFormField(
                controller: nameController,
                textAlign: TextAlign.center,
                decoration: _inputDecoration('Employee Name'),
                validator: (v) => v == null || v.isEmpty ? 'Enter name' : null,
              ),
              const SizedBox(height: 20),

              // PASSWORD
              TextFormField(
                controller: passwordController,
                obscureText: true,
                textAlign: TextAlign.center,
                decoration: _inputDecoration('Employee Password'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter password' : null,
              ),
              const SizedBox(height: 20),

              // IMAGE PICKER
              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    imagePickerBox(
                      'Tap to upload Employee Image',
                      (file) {
                        setState(() {
                          selectedImageFile = file;
                        });
                      },
                      selectedImageFile,
                      loadedEmployee?.imageUrl,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _updateEmployee,
                child: const Text('Update Employee'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // تحميل بيانات الموظف
  void _loadEmployee() {
    String email = emailController.text.trim();
    try {
      loadedEmployee = employeesList.firstWhere((e) => e.email == email);
      setState(() {
        nameController.text = loadedEmployee!.fullName;
        passwordController.text = loadedEmployee!.password;
        selectedImageFile = null; // الصورة الجديدة لم تختار بعد
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Employee loaded')));
    } catch (e) {
      loadedEmployee = null;
      nameController.clear();
      passwordController.clear();
      selectedImageFile = null;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Employee not found')));
    }
  }

  // تحديث بيانات الموظف
  void _updateEmployee() {
    if (!_formKey.currentState!.validate() || loadedEmployee == null) return;

    int index = employeesList.indexWhere(
      (e) => e.email == loadedEmployee!.email,
    );

    setState(() {
      employeesList[index] = mployee(
        email: loadedEmployee!.email,
        fullName: nameController.text.trim(),
        password: passwordController.text.trim(),
        imageUrl: selectedImageFile?.path ?? loadedEmployee!.imageUrl,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Employee updated successfully')),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.grey.withOpacity(0.1),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.all(20),
    );
  }

  // WIDGET للصورة
  Widget imagePickerBox(
    String hint,
    Function(File) onImageSelected,
    File? selectedFile,
    String? existingImagePath,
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
        width: 200,
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black12),
        ),
        child: selectedFile != null
            ? Image.file(selectedFile, fit: BoxFit.cover)
            : (existingImagePath != null && existingImagePath.isNotEmpty
                  ? Image.file(File(existingImagePath), fit: BoxFit.cover)
                  : Center(child: Text(hint, textAlign: TextAlign.center))),
      ),
    );
  }
}

class AddEmployee extends StatefulWidget {
  const AddEmployee({super.key});

  @override
  State<AddEmployee> createState() => _AddEmployeeState();
}

class _AddEmployeeState extends State<AddEmployee> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  File? selectedImageFile;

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
              MaterialPageRoute(builder: (context) => const ManagerSign()),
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
          Positioned.fill(
            child: Image.asset(
              'assets/images/managerback.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // NAME
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        controller: nameController,
                        textAlign: TextAlign.center,
                        validator: (value) => value == null || value.isEmpty
                            ? 'Enter employee name'
                            : null,
                        decoration: _inputDecoration('Employee Name'),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // EMAIL
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        controller: emailController,
                        textAlign: TextAlign.center,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Enter email';
                          if (!value.contains('@')) return 'Invalid email';
                          return null;
                        },
                        decoration: _inputDecoration('Employee Email'),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // PASSWORD
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        textAlign: TextAlign.center,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Enter password';
                          if (value.length < 6)
                            return 'Password must be at least 6 characters';
                          return null;
                        },
                        decoration: _inputDecoration('Employee Password'),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // IMAGE PICKER
                    SizedBox(
                      height: 220,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        children: [
                          imagePickerBox('Tap to upload Employee Image', (
                            file,
                          ) {
                            setState(() {
                              selectedImageFile = file;
                            });
                          }, selectedImageFile),
                        ],
                      ),
                    ),

                    // ADD BUTTON
                    Padding(
                      padding: const EdgeInsets.all(30),
                      child: ElevatedButton(
                        onPressed: _addEmployee,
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
                          'Add Employee',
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
            ),
          ),
        ],
      ),
    );
  }

  void _addEmployee() {
    if (!_formKey.currentState!.validate()) return;

    bool exists = employeesList.any(
      (emp) => emp.email == emailController.text.trim(),
    );

    if (exists) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Email already exists')));
      return;
    }

    setState(() {
      employeesList.add(
        mployee(
          email: emailController.text.trim(),
          fullName: nameController.text.trim(),
          password: passwordController.text.trim(),
          imageUrl: selectedImageFile?.path ?? '',
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Employee added successfully')),
    );

    nameController.clear();
    emailController.clear();
    passwordController.clear();
    setState(() => selectedImageFile = null);
  }

  // INPUT DECORATION
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white70),
      filled: true,
      fillColor: const Color.fromARGB(255, 162, 148, 148).withOpacity(0.1),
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
      contentPadding: const EdgeInsets.all(20),
    );
  }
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
      if (pickedFile != null) onImageSelected(File(pickedFile.path));
    },
    child: Container(
      width: 200,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.1),
        border: Border.all(color: Colors.grey),
      ),
      child: imageFile != null
          ? Image.file(imageFile, fit: BoxFit.cover)
          : Center(child: Text(type, textAlign: TextAlign.center)),
    ),
  );
}

class AddCustomer extends StatefulWidget {
  const AddCustomer({super.key});
  @override
  State<AddCustomer> createState() => _AddCustomerState();
}

class _AddCustomerState extends State<AddCustomer> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  File? selectedImageFile;
  String? selectedImagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _buildAppBar(), body: _buildBody());
  }

  AppBar _buildAppBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        color: const Color.fromARGB(210, 136, 132, 132),
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ManagerSign()),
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
    );
  }

  Widget _buildBody() {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/managerback.png',
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildTextField(nameController, 'Customer Name'),
                  const SizedBox(height: 20),
                  _buildTextField(
                    emailController,
                    'Customer Email',
                    isEmail: true,
                  ),
                  const SizedBox(height: 20),
                  _buildTextField(
                    passwordController,
                    'Customer Password',
                    isPassword: true,
                  ),
                  const SizedBox(height: 20),
                  // IMAGE PICKER
                  SizedBox(
                    height: 220,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        imagePickerBox('Tap to upload Customer Image', (file) {
                          setState(() {
                            selectedImageFile = file;
                            selectedImagePath = file.path;
                          });
                        }, selectedImageFile),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(30),
                    child: ElevatedButton(
                      onPressed: _addCustomer,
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
                        'Add Customer',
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
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hint, {
    bool isEmail = false,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        textAlign: TextAlign.center,
        validator: (value) {
          if (value == null || value.isEmpty) return 'Enter $hint';
          if (isEmail && !value.contains('@')) return 'Invalid email';
          if (isPassword && value.length < 6)
            return 'Password must be at least 6 characters';
          return null;
        },
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color.fromARGB(179, 0, 0, 0)),
          filled: true,
          fillColor: const Color.fromARGB(255, 162, 148, 148).withOpacity(0.1),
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
          contentPadding: const EdgeInsets.all(20),
        ),
      ),
    );
  }

  void _addCustomer() {
    if (!_formKey.currentState!.validate()) return;

    final String name = nameController.text.trim();
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();

    if (clientsList.any((c) => c.email == email)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Email already exists')));
      return;
    }

    setState(() {
      clientsList.add(
        Client(
          fullName: name,
          email: email,
          password: password,
          imageUrl: selectedImagePath ?? '',
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Customer added successfully')),
    );

    nameController.clear();
    emailController.clear();
    passwordController.clear();
    selectedImageFile = null;
    selectedImagePath = null;
  }

  Widget imagePickerBox(String hint, Function(File) onPicked, File? imageFile) {
    return GestureDetector(
      onTap: () async {
        final XFile? pickedFile = await ImagePicker().pickImage(
          source: ImageSource.gallery,
        );
        if (pickedFile != null) {
          onPicked(File(pickedFile.path));
        }
      },
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(15),
        ),
        child: imageFile != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.file(imageFile, fit: BoxFit.cover),
              )
            : Center(child: Text(hint, textAlign: TextAlign.center)),
      ),
    );
  }
}

class UpdateCustomer extends StatefulWidget {
  const UpdateCustomer({super.key});

  @override
  State<UpdateCustomer> createState() => _UpdateCustomerState();
}

class _UpdateCustomerState extends State<UpdateCustomer> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  File? selectedImageFile;
  String? selectedImagePath;
  Client? loadedClient;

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
              MaterialPageRoute(builder: (context) => const ManagerSign()),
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
          Positioned.fill(
            child: Image.asset(
              'assets/images/managerback.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    /// EMAIL
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        controller: emailController,
                        textAlign: TextAlign.center,
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Enter email';
                          }
                          return null;
                        },
                        decoration: _decoration('Customer Email'),
                      ),
                    ),
                    const SizedBox(height: 10),

                    /// LOAD BUTTON
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 80),
                      child: ElevatedButton(
                        onPressed: _loadCustomer,
                        child: const Text('Load'),
                      ),
                    ),
                    const SizedBox(height: 20),

                    /// NAME
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        controller: nameController,
                        textAlign: TextAlign.center,
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Enter name';
                          }
                          return null;
                        },
                        decoration: _decoration('Customer Name'),
                      ),
                    ),
                    const SizedBox(height: 20),

                    /// PASSWORD
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        controller: passwordController,
                        textAlign: TextAlign.center,
                        obscureText: true,
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Enter password';
                          }
                          return null;
                        },
                        decoration: _decoration('Customer Password'),
                      ),
                    ),
                    const SizedBox(height: 20),

                    /// IMAGE PICKER
                    SizedBox(
                      height: 220,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        children: [
                          imagePickerBox(
                            'Tap to upload Customer Image',
                            (file) {
                              setState(() {
                                selectedImageFile = file;
                                selectedImagePath = file.path;
                              });
                            },
                            selectedImageFile,
                            loadedClient?.imageUrl,
                          ),
                        ],
                      ),
                    ),

                    /// UPDATE BUTTON
                    Padding(
                      padding: const EdgeInsets.all(30),
                      child: ElevatedButton(
                        onPressed: _updateCustomer,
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
                          'Update Customer',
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
            ),
          ),
        ],
      ),
    );
  }

  void _loadCustomer() {
    String email = emailController.text.trim();

    try {
      loadedClient = clientsList.firstWhere((c) => c.email == email);

      setState(() {
        nameController.text = loadedClient!.fullName;
        passwordController.text = loadedClient!.password;
        selectedImagePath = loadedClient!.imageUrl;
        selectedImageFile = loadedClient!.imageUrl.isNotEmpty
            ? File(loadedClient!.imageUrl)
            : null;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Customer loaded')));
    } catch (e) {
      loadedClient = null;
      nameController.clear();
      passwordController.clear();
      selectedImageFile = null;
      selectedImagePath = null;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Customer not found')));
    }
  }

  void _updateCustomer() {
    if (!_formKey.currentState!.validate()) return;
    if (loadedClient == null) return;

    int index = clientsList.indexWhere((c) => c.email == loadedClient!.email);

    setState(() {
      clientsList[index] = Client(
        email: loadedClient!.email,
        fullName: nameController.text.trim(),
        password: passwordController.text.trim(),
        imageUrl: selectedImagePath ?? '',
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Customer updated successfully')),
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white70),
      filled: true,
      fillColor: const Color.fromARGB(255, 162, 148, 148).withOpacity(0.1),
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
      contentPadding: const EdgeInsets.all(20),
    );
  }

  Widget imagePickerBox(
    String hint,
    Function(File) onPicked,
    File? imageFile,
    String? oldImagePath,
  ) {
    return GestureDetector(
      onTap: () async {
        final XFile? pickedFile = await ImagePicker().pickImage(
          source: ImageSource.gallery,
        );
        if (pickedFile != null) {
          onPicked(File(pickedFile.path));
        }
      },
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(15),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: imageFile != null
              ? Image.file(imageFile, fit: BoxFit.cover)
              : oldImagePath != null && oldImagePath.isNotEmpty
              ? Image.file(File(oldImagePath), fit: BoxFit.cover)
              : Center(child: Text(hint, textAlign: TextAlign.center)),
        ),
      ),
    );
  }
}

class ManagerProfile extends StatelessWidget {
  const ManagerProfile({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/managerback.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                ),
                Scaffold(
                  backgroundColor: Colors.transparent, // make it transparent

                  body: SafeArea(
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 40, 20, 30),
                            child: Text(
                              'Welcome Back WheelHouse !',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 0, 0, 0),
                                fontSize: 32,
                                fontStyle: FontStyle.italic,
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.normal,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),

                        Align(
                          alignment: Alignment.topCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 120,
                              left: 40,
                              right: 40,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(
                                'assets/images/brand.png',
                                height: 200,
                                fit: BoxFit.cover,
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
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
                                  vertical: 10,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      179,
                                      224,
                                      207,
                                      207,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'WheelHouse@gmail.com', // replace with your text
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Color.fromARGB(255, 0, 0, 0),
                                    ),
                                  ),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
                                  vertical: 10,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      179,
                                      224,
                                      207,
                                      207,
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: Row(
                                    children: const [
                                      Icon(Icons.lock, color: Colors.black),
                                      SizedBox(width: 10),
                                      Text(
                                        'Wheel1234', // replace with your text
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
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

class RemoveEmployee extends StatefulWidget {
  const RemoveEmployee({super.key});

  @override
  State<RemoveEmployee> createState() => _RemoveEmployeeState();
}

class _RemoveEmployeeState extends State<RemoveEmployee> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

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
              MaterialPageRoute(builder: (context) => const ManagerSign()),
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
          Positioned.fill(
            child: Image.asset(
              'assets/images/managerback.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      controller: nameController,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Name of the Employee',
                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          0,
                          0,
                          0,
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      controller: emailController,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Employee Email',
                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          0,
                          0,
                          0,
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
                  Padding(
                    padding: const EdgeInsets.all(30),
                    child: ElevatedButton(
                      onPressed: _removeEmployee,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 20,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Remove Employee',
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
          ),
        ],
      ),
    );
  }

  void _removeEmployee() {
    String email = emailController.text.trim();

    // البحث عن الموظف
    int index = employeesList.indexWhere((e) => e.email == email);

    if (index != -1) {
      setState(() {
        employeesList.removeAt(index);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Employee removed successfully')),
      );
      emailController.clear();
      nameController.clear();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Employee not found')));
    }
  }
}

class RemoveCustomer extends StatefulWidget {
  const RemoveCustomer({super.key});

  @override
  State<RemoveCustomer> createState() => _RemoveCustomerState();
}

class _RemoveCustomerState extends State<RemoveCustomer> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  Client? loadedClient;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 0, 0, 0),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ManagerSign()),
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
                color: Color.fromARGB(210, 0, 0, 0),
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
              'assets/images/managerback.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    /// EMAIL
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        controller: emailController,
                        textAlign: TextAlign.center,
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Enter customer email';
                          }
                          if (!v.contains('@')) {
                            return 'Invalid email';
                          }
                          return null;
                        },
                        decoration: _decoration('Customer Email'),
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// LOAD BUTTON
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 80),
                      child: ElevatedButton(
                        onPressed: _loadCustomer,
                        child: const Text('Load'),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// NAME (READ ONLY)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextField(
                        controller: nameController,
                        readOnly: true,
                        textAlign: TextAlign.center,
                        decoration: _decoration('Customer Name'),
                      ),
                    ),

                    const SizedBox(height: 40),

                    /// REMOVE BUTTON
                    Padding(
                      padding: const EdgeInsets.all(30),
                      child: ElevatedButton(
                        onPressed: loadedClient == null
                            ? null
                            : _removeCustomer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 20,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'Remove Customer',
                          style: TextStyle(
                            color: Color.fromARGB(255, 147, 145, 145),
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
            ),
          ),
        ],
      ),
    );
  }

  // ================= LOGIC =================

  void _loadCustomer() {
    if (!_formKey.currentState!.validate()) return;

    String email = emailController.text.trim();

    try {
      loadedClient = clientsList.firstWhere((c) => c.email == email);

      setState(() {
        nameController.text = loadedClient!.fullName;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Customer loaded')));
    } catch (e) {
      loadedClient = null;
      nameController.clear();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Customer not found')));
    }
  }

  void _removeCustomer() {
    if (loadedClient == null) return;

    setState(() {
      clientsList.removeWhere((c) => c.email == loadedClient!.email);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Customer removed successfully')),
    );

    emailController.clear();
    nameController.clear();
    loadedClient = null;
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color.fromARGB(255, 162, 148, 148).withOpacity(0.1),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.all(20),
    );
  }
}

class ManagerCars extends StatelessWidget {
  final String page;
  const ManagerCars({super.key, required this.page});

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
                                          const RollsRoyce(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'BMW') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const BMW(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Maserati') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Maserati(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Range Rover') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const RangeRover(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Ferrari') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Ferrari(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Lamborghini') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Lamborghini(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Bentley') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Bentley(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Porsche') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Porsche(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Mercedes') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Mercedes(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Aston Martin') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const AstonMartin(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Bugatti') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Bugatti(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'McLaren') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const McLaren(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Audi') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Audi(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Dodge') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Dodge(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Jaguar') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Jaguar(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Mustang') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Mustang(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Chevrolet') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Chevrolet(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Jeep') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Jeep(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Honda') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Honda(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Toyota') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Toyota(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Kia') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Kia(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Ford') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Ford(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Skoda') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Skoda(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Tesla') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Tesla(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Acura') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Acura(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Nissan') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Nissan(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Volkswagen') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Volkswagen(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Subaru') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Subaru(status: 'Manager'),
                                    ),
                                  );
                                } else if (carName == 'Lexus') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const Lexus(status: 'Manager'),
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

class ManageCustomer extends StatelessWidget {
  const ManageCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/managerback.png',
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 250,
                  height: 70, // incr
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                        0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => AddCustomer()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Add Customer',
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
                  width: 250,
                  height: 70, // incr
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                        0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => RemoveCustomer()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Remove Customer',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.remove, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                SizedBox(
                  width: 250,
                  height: 70, // incr
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                        0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => ViewCustomers()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'View Customer',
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
                  width: 250,
                  height: 70, // incr
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(
                        0xFFE6F0F8,
                      ), // muted navy, fits with light blue
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => UpdateCustomer()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Update Customer',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.update, color: Colors.black),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ViewCustomers extends StatefulWidget {
  const ViewCustomers({super.key});

  @override
  State<ViewCustomers> createState() => _ViewCustomersState();
}

class _ViewCustomersState extends State<ViewCustomers> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    // فلترة حسب البحث
    final filteredCustomers = clientsList.where((c) {
      return c.fullName.toLowerCase().contains(searchText.toLowerCase()) ||
          c.email.toLowerCase().contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: const Color.fromARGB(210, 136, 132, 132),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ManagerSign()),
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
          Positioned.fill(
            child: Image.asset(
              'assets/images/managerback.png',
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

          /// LIST OF CUSTOMERS
          Positioned(
            top: 90,
            left: 0,
            right: 0,
            bottom: 0,
            child: filteredCustomers.isEmpty
                ? const Center(
                    child: Text(
                      'No customers found',
                      style: TextStyle(
                        color: Color.fromARGB(255, 0, 0, 0),
                        fontSize: 18,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredCustomers.length,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemBuilder: (context, index) {
                      final customer = filteredCustomers[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 16.0,
                        ),
                        child: Row(
                          children: [
                            /// الصورة
                            customerImage(customer.imageUrl),

                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  customer.fullName,
                                  style: const TextStyle(
                                    color: Color.fromARGB(255, 0, 0, 0),
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  customer.email,
                                  style: const TextStyle(
                                    color: Color.fromARGB(199, 0, 0, 0),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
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

  /// HELPER TO SHOW IMAGE
  Widget customerImage(String? imagePath) {
    if (imagePath == null || imagePath.isEmpty) {
      // صورة افتراضية
      return Image.asset(
        'assets/images/user.png',
        width: 80,
        height: 60,
        fit: BoxFit.cover,
      );
    } else if (File(imagePath).existsSync()) {
      // صورة من الجهاز
      return Image.file(
        File(imagePath),
        width: 80,
        height: 60,
        fit: BoxFit.cover,
      );
    } else {
      // صورة من الـ assets (لو الرابط asset)
      return Image.asset(imagePath, width: 80, height: 60, fit: BoxFit.cover);
    }
  }
}

class ViewEmployee extends StatefulWidget {
  const ViewEmployee({super.key});

  @override
  State<ViewEmployee> createState() => _ViewEmployeeState();
}

class _ViewEmployeeState extends State<ViewEmployee> {
  List<mployee> displayedEmployees = [...employeesList];
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ManagerSign()),
            );
          },
        ),
        backgroundColor: Colors.black,
        title: const Text('WheelHouse'),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/managerback.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  displayedEmployees = employeesList
                      .where(
                        (e) => e.fullName.toLowerCase().contains(
                          value.toLowerCase(),
                        ),
                      )
                      .toList();
                });
              },
              decoration: InputDecoration(
                hintText: 'Search...',
                filled: true,
                fillColor: Colors.grey.withOpacity(0.5),
                prefixIcon: const Icon(Icons.search),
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
            child: ListView.builder(
              itemCount: displayedEmployees.length,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemBuilder: (context, index) {
                final employee = displayedEmployees[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 16.0,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 80,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color.fromARGB(
                            255,
                            0,
                            0,
                            0,
                          ).withOpacity(0.2),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: employee.imageUrl.isNotEmpty
                              ? File(employee.imageUrl).existsSync()
                                    ? Image.file(
                                        File(employee.imageUrl),
                                        fit: BoxFit.cover,
                                      )
                                    : Image.asset(
                                        employee.imageUrl,
                                        fit: BoxFit.cover,
                                      )
                              : Image.asset(
                                  'assets/images/user.png',
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              employee.fullName,
                              style: const TextStyle(
                                color: Color.fromARGB(255, 0, 0, 0),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              employee.email,
                              style: const TextStyle(
                                color: Color.fromARGB(199, 0, 0, 0),
                                fontSize: 14,
                              ),
                            ),
                          ],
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
}
