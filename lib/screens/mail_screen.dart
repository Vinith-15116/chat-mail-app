import 'package:flutter/material.dart';
import '../data.dart';
import '../models/mail.dart';

class MailScreen extends StatefulWidget {
  const MailScreen({super.key});

  @override
  State<MailScreen> createState() => _MailScreenState();
}

class _MailScreenState extends State<MailScreen> {

  String to = "";
  String subject = "";
  String body = "";

  void sendMail() {
    if (to.isEmpty || subject.isEmpty || body.isEmpty) return;

    sentMails.add(
      Mail(
        currentUserName,
        currentUserPhone,
        to,
        subject,
        body,
      ),
    );

    setState(() {
      to = "";
      subject = "";
      body = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: const Text("Mail")),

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

            // ✉️ FORM
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [

                  _buildField("To (Email)", (v) => to = v),
                  const SizedBox(height: 10),

                  _buildField("Subject", (v) => subject = v),
                  const SizedBox(height: 10),

                  _buildField("Message", (v) => body = v),
                  const SizedBox(height: 15),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color(0xFF25D366),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 12),
                    ),
                    onPressed: sendMail,
                    child: const Text("Send Mail"),
                  ),
                ],
              ),
            ),

            const Divider(color: Colors.white24),

            // 📥 MAIL LIST
            Expanded(
              child: ListView.builder(
                itemCount: sentMails.length,
                itemBuilder: (_, i) {
                  final m = sentMails[i];

                  return Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: const Color(0xFF2A3942),
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "From: ${m.fromName}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        Text("To: ${m.to}",
                            style: const TextStyle(
                                color: Colors.white70)),
                        Text("Subject: ${m.subject}",
                            style: const TextStyle(
                                color: Colors.white70)),
                        const SizedBox(height: 5),
                        Text(m.body,
                            style: const TextStyle(
                                color: Colors.white)),
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildField(String hint, Function(String) onChange) {
    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: const Color(0xFF2A3942),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: onChange,
    );
  }
}