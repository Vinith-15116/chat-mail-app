import 'package:flutter/material.dart';
import '../data.dart';
import '../models/contact.dart';
import '../models/group.dart';

class AddGroupScreen extends StatefulWidget {
  const AddGroupScreen({super.key});

  @override
  State<AddGroupScreen> createState() => _AddGroupScreenState();
}

class _AddGroupScreenState extends State<AddGroupScreen> {
  String groupName = "";
  final List<Contact> selectedContacts = [];

  void saveGroup() {
    if (groupName.isEmpty || selectedContacts.isEmpty) return;

    groups.add(
      Group(
        groupName,
        selectedContacts.map((c) => c.name).toList(),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Group"),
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
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: "Group Name",
                  hintStyle: TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: Color(0xFF2A3942),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (v) => groupName = v,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (_, i) {
                  final c = contacts[i];
                  final isSelected = selectedContacts.contains(c);

                  return CheckboxListTile(
                    value: isSelected,
                    activeColor: const Color(0xFF25D366),
                    title: Text(
                      c.name,
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      c.email,
                      style: const TextStyle(color: Colors.white70),
                    ),
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          selectedContacts.add(c);
                        } else {
                          selectedContacts.remove(c);
                        }
                      });
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: saveGroup,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF25D366),
                  ),
                  child: const Text("Create Group"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}