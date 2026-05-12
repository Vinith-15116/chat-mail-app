import 'package:flutter/material.dart';
import '../data.dart';
import '../models/contact.dart';
import '../models/message.dart';
import '../models/mail.dart';

class ChatScreen extends StatefulWidget {
  final Contact contact;

  const ChatScreen({super.key, required this.contact});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  String text = "";
  String mode = "Message";

  List<Message> get msgs =>
      chats[widget.contact.name] ?? [];

  void send() {
    if (text.isEmpty) return;

    final time = TimeOfDay.now().format(context);

    if (mode == "Message" || mode == "Both") {
      chats.putIfAbsent(widget.contact.name, () => []);
      chats[widget.contact.name]!
          .add(Message(text, time, true));
    }

    if (mode == "Mail" || mode == "Both") {
      sentMails.add(
        Mail(
          currentUserName,
          currentUserPhone,
          widget.contact.email,
          "Chat Message",
          text,
        ),
      );
    }

    text = "";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person),
            ),
            const SizedBox(width: 10),
            Text(widget.contact.name),
          ],
        ),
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

            // 💬 CHAT AREA
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: msgs.length,
                itemBuilder: (_, i) {
                  final m = msgs[i];

                  return Align(
                    alignment: m.isMe
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      padding: const EdgeInsets.all(12),
                      constraints:
                          const BoxConstraints(maxWidth: 260),
                      decoration: BoxDecoration(
                        color: m.isMe
                            ? const Color(0xFF25D366)
                            : const Color(0xFF2A3942),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.end,
                        children: [
                          Text(
                            m.text,
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            m.time,
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // 🔥 INPUT BAR
            Container(
              padding: const EdgeInsets.all(10),
              color: const Color(0xFF1F2C34),
              child: Row(
                children: [

                  Expanded(
                    child: TextField(
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Message",
                        hintStyle:
                            const TextStyle(color: Colors.white54),
                        filled: true,
                        fillColor: const Color(0xFF2A3942),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (v) => text = v,
                    ),
                  ),

                  const SizedBox(width: 10),

                  DropdownButton(
                    value: mode,
                    dropdownColor: const Color(0xFF1F2C34),
                    style: const TextStyle(color: Colors.white),
                    items: ["Message", "Mail", "Both"]
                        .map((e) => DropdownMenuItem(
                            value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) =>
                        setState(() => mode = v!),
                  ),

                  IconButton(
                    icon: const Icon(Icons.send,
                        color: Color(0xFF25D366)),
                    onPressed: send,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}