import 'package:flutter/material.dart';
import '../data.dart';
import '../models/contact.dart';
import '../models/group.dart';
import 'chat_screen.dart';
import 'add_contact.dart';
import 'add_group.dart';
import 'mail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Open normal contact chat
  void openChat(Contact c) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(contact: c),
      ),
    ).then((_) => setState(() {}));
  }

  // Open group chat
  void openGroup(Group g) {
    // Create a temporary contact object so ChatScreen can reuse same UI
    final groupContact = Contact(
      g.name,
      "Group",
      "${g.name.toLowerCase().replaceAll(' ', '_')}@group.chat",
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(contact: groupContact),
      ),
    ).then((_) => setState(() {}));
  }

  // Add contact screen
  void openAdd() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddContactScreen(),
      ),
    ).then((_) => setState(() {}));
  }

  // Add group screen
  void openAddGroup() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddGroupScreen(),
      ),
    ).then((_) => setState(() {}));
  }

  // Mail screen
  void openMail() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const MailScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Total items = contacts + groups
    final totalItems = contacts.length + groups.length;

    return Scaffold(
      // GRADIENT BACKGROUND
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
            // HEADER
            Container(
              padding: const EdgeInsets.only(
                top: 50,
                left: 16,
                right: 16,
                bottom: 10,
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "WhatsApp",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      // Mail button
                      IconButton(
                        icon: const Icon(
                          Icons.mail,
                          color: Colors.white,
                        ),
                        onPressed: openMail,
                      ),

                      // Add Group button
                      IconButton(
                        icon: const Icon(
                          Icons.group_add,
                          color: Colors.white,
                        ),
                        onPressed: openAddGroup,
                      ),

                      // Menu icon
                      const Icon(
                        Icons.more_vert,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // CONTACTS + GROUPS LIST
            Expanded(
              child: ListView.builder(
                itemCount: totalItems,
                itemBuilder: (_, i) {
                  final bool isGroup =
                      i >= contacts.length;

                  String title;
                  String subtitle;
                  String time = "";
                  VoidCallback onTap;
                  IconData leadingIcon;

                  if (!isGroup) {
                    // Normal Contact
                    final c = contacts[i];

                    title = c.name;
                    subtitle =
                        chats[c.name]?.isNotEmpty == true
                            ? chats[c.name]!.last.text
                            : "Tap to chat";
                    time =
                        chats[c.name]?.isNotEmpty == true
                            ? chats[c.name]!.last.time
                            : "";
                    onTap = () => openChat(c);
                    leadingIcon = Icons.person;
                  } else {
                    // Group
                    final g =
                        groups[i - contacts.length];

                    title = g.name;
                    subtitle =
                        chats[g.name]?.isNotEmpty == true
                            ? chats[g.name]!.last.text
                            : "${g.memberNames.length} members";
                    time =
                        chats[g.name]?.isNotEmpty == true
                            ? chats[g.name]!.last.time
                            : "";
                    onTap = () => openGroup(g);
                    leadingIcon = Icons.group;
                  }

                  return Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A3942),
                      borderRadius:
                          BorderRadius.circular(15),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.grey,
                        child: Icon(
                          leadingIcon,
                          color: Colors.white,
                        ),
                      ),
                      title: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      subtitle: Text(
                        subtitle,
                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                      trailing: Text(
                        time,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                      onTap: onTap,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // TWO FLOATING BUTTONS
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Add Group
          FloatingActionButton(
            heroTag: "group",
            backgroundColor:
                const Color(0xFF128C7E),
            onPressed: openAddGroup,
            child: const Icon(Icons.group_add),
          ),

          const SizedBox(height: 12),

          // Add Contact
          FloatingActionButton(
            heroTag: "contact",
            backgroundColor:
                const Color(0xFF25D366),
            onPressed: openAdd,
            child: const Icon(Icons.chat),
          ),
        ],
      ),
    );
  }
}