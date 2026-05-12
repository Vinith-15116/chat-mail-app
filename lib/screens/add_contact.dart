import 'package:flutter/material.dart';
import '../data.dart';
import '../models/contact.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {

  String name = "";
  String phone = "";
  String email = "";

  void saveContact() {
    if (name.isNotEmpty && phone.isNotEmpty && email.isNotEmpty) {
      contacts.add(Contact(name, phone, email));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // SAME BACKGROUND AS OTHER SCREENS
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF075E54),
              Color(0xFF128C7E),
              Color(0xFF1F2C34),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(
          child: Container(
            width: 350,
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: const Color(0xFF121B22),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white10),
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // ICON
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green.withOpacity(0.2),
                  ),
                  child: const Icon(
                    Icons.person_add,
                    color: Colors.green,
                    size: 30,
                  ),
                ),

                const SizedBox(height: 20),

                // TITLE
                const Text(
                  "ADD CONTACT",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                // 🔥 NAME FIELD
                _buildField("Enter Name", (v) => name = v),

                const SizedBox(height: 15),

                // 🔥 PHONE FIELD
                _buildField("Enter Phone", (v) => phone = v),

                const SizedBox(height: 15),

                // 🔥 EMAIL FIELD
                _buildField("Enter Email", (v) => email = v),

                const SizedBox(height: 25),

                // 🔥 SAVE BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF25D366),
                      padding:
                          const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: saveContact,
                    child: const Text(
                      "SAVE CONTACT",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.white60),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔧 REUSABLE FIELD
  Widget _buildField(String hint, Function(String) onChange) {
    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: const Color(0xFF1F2C34),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: onChange,
    );
  }
}