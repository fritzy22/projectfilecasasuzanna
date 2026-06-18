import 'dart:math';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'logincustomer.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({super.key});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  String? selectedPackage;
  String? selectedDuration;
  DateTime? startDate;
  DateTime? endDate;

  bool isLoading = false;

  final List<String> packages = ["Staycation", "Premium", "Party Venue"];
  final Map<String, int> durations = {
    "24hrs": 24,
    "12hrs": 12,
    "5hrs": 5,
  };

  /// Submit Booking
  Future<void> submitBooking() async {
    if (!_formKey.currentState!.validate() ||
        startDate == null ||
        selectedPackage == null ||
        selectedDuration == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please complete all fields")),
      );
      return;
    }

    try {
      setState(() => isLoading = true);

      final temporaryPassword = _generateSecurePassword();

      UserCredential userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: temporaryPassword,
      );

      final user = userCredential.user;
      if (user == null) throw Exception("User creation failed");

      endDate = startDate!
          .add(Duration(hours: durations[selectedDuration]!));

      final fullName =
          "${firstNameController.text.trim()} ${lastNameController.text.trim()}";

      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .set({
        "name": fullName,
        "firstName": firstNameController.text.trim(),
        "lastName": lastNameController.text.trim(),
        "email": emailController.text.trim(),
        "phone": phoneController.text.trim(),
        "role": "customer",
        "createdAt": FieldValue.serverTimestamp(),
      });

      await FirebaseFirestore.instance.collection("bookings").add({
        "userId": user.uid,
        "name": fullName,
        "firstName": firstNameController.text.trim(),
        "lastName": lastNameController.text.trim(),
        "email": emailController.text.trim(),
        "phone": phoneController.text.trim(),
        "package": selectedPackage,
        "duration": selectedDuration,
        "startDate": Timestamp.fromDate(startDate!),
        "endDate": Timestamp.fromDate(endDate!),
        "status": "Pending",
        "paymentStatus": "Unpaid",
        "createdAt": FieldValue.serverTimestamp(),
      });

      await FirebaseAuth.instance
          .sendPasswordResetEmail(email: emailController.text.trim());

      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text("Account Created"),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Your account has been created."),
              SizedBox(height: 10),
              Text(
                "A password reset link has been sent to your email. "
                "Please set your own password before logging in.",
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.blue),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            )
          ],
        ),
      );

      await FirebaseAuth.instance.signOut();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginCustomerPage(),
        ),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Auth Error")),
      );
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("An unexpected error occurred. Please try again.")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  String _generateSecurePassword() {
    const length = 16;
    const lowercase = 'abcdefghijklmnopqrstuvwxyz';
    const uppercase = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const digits = '0123456789';
    const special = '!@#\$%^&*';
    const allChars = lowercase + uppercase + digits + special;

    final random = Random.secure();

    final mandatoryChars = [
      lowercase[random.nextInt(lowercase.length)],
      uppercase[random.nextInt(uppercase.length)],
      digits[random.nextInt(digits.length)],
      special[random.nextInt(special.length)],
    ];

    final remainingChars = List.generate(
      length - mandatoryChars.length,
      (_) => allChars[random.nextInt(allChars.length)],
    );

    final combined = [...mandatoryChars, ...remainingChars]..shuffle(random);
    return combined.join();
  }

  /// Pick Start Date
  Future<void> pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        startDate = picked;

        if (selectedDuration != null) {
          endDate =
              startDate!.add(Duration(hours: durations[selectedDuration]!));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f6f9),
      appBar: AppBar(
        title: const Text("Book Now"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 10,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const Text(
                    "Reservation Form",
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 25),

                  // First Name
                  TextFormField(
                    controller: firstNameController,
                    maxLength: 50,
                    decoration: const InputDecoration(
                      labelText: "First Name",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Enter first name";
                      }
                      if (!RegExp(r"^[a-zA-Z\s\-']+$").hasMatch(value.trim())) {
                        return "Name can only contain letters, spaces, hyphens, and apostrophes";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),

                  // Last Name
                  TextFormField(
                    controller: lastNameController,
                    maxLength: 50,
                    decoration: const InputDecoration(
                      labelText: "Last Name",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Enter last name";
                      }
                      if (!RegExp(r"^[a-zA-Z\s\-']+$").hasMatch(value.trim())) {
                        return "Name can only contain letters, spaces, hyphens, and apostrophes";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),

                  // Email
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: "Email (Username)",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Enter email";
                      }
                      final emailRegex = RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      );
                      if (!emailRegex.hasMatch(value.trim())) {
                        return "Enter a valid email address";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),

                  // Phone
                  TextFormField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    maxLength: 15,
                    decoration: const InputDecoration(
                      labelText: "Phone Number",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Enter phone number";
                      }
                      final phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');
                      if (!phoneRegex.hasMatch(value.trim())) {
                        return "Enter a valid phone number (7-15 digits)";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),

                  // Package
                  DropdownButtonFormField<String>(
                    value: selectedPackage,
                    items: packages
                        .map((e) =>
                            DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (val) =>
                        setState(() => selectedPackage = val),
                    decoration: const InputDecoration(
                      labelText: "Select Package",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Duration
                  DropdownButtonFormField<String>(
                    value: selectedDuration,
                    items: durations.keys
                        .map((e) =>
                            DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedDuration = val;
                        if (startDate != null) {
                          endDate = startDate!
                              .add(Duration(hours: durations[val]!));
                        }
                      });
                    },
                    decoration: const InputDecoration(
                      labelText: "Select Duration",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Start Date
                  GestureDetector(
                    onTap: pickStartDate,
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      width: double.infinity,
                      child: Text(
                        startDate == null
                            ? "Select Start Date"
                            : DateFormat('yyyy-MM-dd').format(startDate!),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  if (endDate != null)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        "End Date: ${DateFormat('yyyy-MM-dd HH:mm').format(endDate!)}",
                        style:
                            const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : submitBooking,
                      child: isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white)
                          : const Text("Submit Booking"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
