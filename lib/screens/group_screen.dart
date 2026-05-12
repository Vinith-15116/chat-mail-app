import 'package:flutter/material.dart';
import '../data.dart';
import '../models/contact.dart';

class GroupScreen extends StatefulWidget {
  const GroupScreen({super.key});

  @override
  State<GroupScreen> createState() => _GroupScreenState();
}

class _GroupScreenState extends State<GroupScreen> {
  final Set<Contact> selectedContacts = {};

  void createGroup() {
    if (selectedContacts.isEmpty) return;

    final groupName =
        "Group ${DateTime.now().hour}:${DateTime.now().minute}";

    // Create a pseudo contact representing the group
    contacts.add(
      Contact(
        groupName,
        "Group",
        "${groupName.toLowerCase().replaceAll(' ', '_')}@group.chat",
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Group"),
      ),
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
        child: Column(
          children: [
            const SizedBox(height: 16),

            const Text(
              "Select Members",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (_, i) {
                  final contact = contacts[i];
                  final isSelected =
                      selectedContacts.contains(contact);

                  return Card(
                    color: const Color(0xFF1F2C34),
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: CheckboxListTile(
                      value: isSelected,
                      activeColor: const Color(0xFF25D366),
                      checkColor: Colors.white,
                      title: Text(
                        contact.name,
                        style: const TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        contact.phone,
                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                      secondary: const CircleAvatar(
                        backgroundColor: Colors.grey,
                        child: Icon(Icons.person),
                      ),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedContacts.add(contact);
                          } else {
                            selectedContacts.remove(contact);
                          }
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: createGroup,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF25D366),
                    padding:
                        const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Create Group",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}