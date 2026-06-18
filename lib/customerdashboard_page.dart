import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerDashboardPage extends StatefulWidget {
  const CustomerDashboardPage({super.key});

  @override
  State<CustomerDashboardPage> createState() => _CustomerDashboardPageState();
}

class _CustomerDashboardPageState extends State<CustomerDashboardPage> {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text("User not logged in"),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xfff4f6f9),
      appBar: AppBar(
        title: const Text("Customer Portal"),
        backgroundColor: Colors.green,
        actions: [

          /// RESET PASSWORD
          IconButton(
            icon: const Icon(Icons.lock_reset),
            onPressed: () async {
              try {
                final email = user.email;
                if (email == null || email.isEmpty) {
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("No email associated with this account."),
                    ),
                  );
                  return;
                }

                await FirebaseAuth.instance
                    .sendPasswordResetEmail(email: email);

                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Password reset email sent."),
                  ),
                );
              } on FirebaseAuthException catch (e) {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.message ?? "Failed to send reset email."),
                  ),
                );
              } catch (e) {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Failed to send password reset email. Please try again."),
                  ),
                );
              }
            },
          ),

          /// LOGOUT
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              try {
                await FirebaseAuth.instance.signOut();
              } catch (e) {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Failed to sign out. Please try again."),
                  ),
                );
                return;
              }
              if (!mounted) return;
              Navigator.pop(context);
            },
          ),
        ],
      ),

      /// 🔥 BOOKINGS STREAM
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("bookings")
            .where("userId", isEqualTo: user.uid)
            .snapshots(),
        builder: (context, snapshot) {

          /// Loading State
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          /// Error State
          if (snapshot.hasError) {
            return Center(
              child: Text("Error: ${snapshot.error}"),
            );
          }

          /// No Data
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No bookings found."),
            );
          }

          final bookings = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bookings.length,
            itemBuilder: (context, index) {

              final booking = bookings[index];
              final data = booking.data() as Map<String, dynamic>;

              final String status = data["status"] ?? "Pending";
              final String paymentStatus = data["paymentStatus"] ?? "Unpaid";

              // Safe price conversion
              double price = 0;
              if (data["price"] != null) {
                if (data["price"] is int) {
                  price = (data["price"] as int).toDouble();
                } else if (data["price"] is double) {
                  price = data["price"];
                }
              }

              final double downPayment = price * 0.5;

              return Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                margin: const EdgeInsets.only(bottom: 15),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// Package Name
                      Text(
                        data["package"] ?? "",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text("Status: $status"),
                      Text("Price: ₱${price.toStringAsFixed(0)}"),
                      Text("Payment: $paymentStatus"),

                      const SizedBox(height: 12),

                      Row(
                        children: [

                          /// CANCEL BUTTON (Only if Pending)
                          if (status == "Pending")
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                              ),
                              onPressed: () async {
                                try {
                                  await FirebaseFirestore.instance
                                      .collection("bookings")
                                      .doc(booking.id)
                                      .update({
                                    "status": "Cancelled",
                                  });

                                  if (!mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Booking Cancelled"),
                                    ),
                                  );
                                } catch (e) {
                                  if (!mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Failed to cancel booking. Please try again."),
                                    ),
                                  );
                                }
                              },
                              child: const Text("Cancel"),
                            ),

                          const SizedBox(width: 10),

                          /// PAY 50% (Only if Approved & Unpaid)
                          if (status == "Approved" &&
                              paymentStatus == "Unpaid")
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                              onPressed: () async {
                                try {
                                  await FirebaseFirestore.instance
                                      .collection("bookings")
                                      .doc(booking.id)
                                      .update({
                                    "paymentStatus": "Downpayment Paid",
                                    "paidAmount": downPayment,
                                  });

                                  if (!mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        "50% Payment (\u20B1${downPayment.toStringAsFixed(0)}) Recorded",
                                      ),
                                    ),
                                  );
                                } catch (e) {
                                  if (!mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Failed to process payment. Please try again."),
                                    ),
                                  );
                                }
                              },
                              child: Text(
                                "Pay 50% (\u20B1${downPayment.toStringAsFixed(0)})",
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
