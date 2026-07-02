import 'package:flutter/material.dart';
import 'package:med_care/history_screen/call_screen.dart';
import 'package:med_care/history_screen/videocall_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}

// ================= CHAT SCREEN =================

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class Message {
  final String text;
  final bool isMe;

  Message({required this.text, required this.isMe});
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();

  List<Message> messages = [
    Message(
        text:
        "Hello Doctor, I'd like to schedule an appointment for a medical consultation",
        isMe: true),
    Message(
        text:
        "Hello! Of course, I'm glad to assist you. What health concerns are you experiencing?",
        isMe: false),
    Message(
        text:
        "I've been experiencing constant headaches over the past few days",
        isMe: true),
    Message(
        text:
        "I understand. Let's schedule your appointment. Do you have any specific time preferences?",
        isMe: false),
    Message(
        text: "I prefer Monday mornings, if possible.", isMe: true),
  ];

  // 🚀 SEND MESSAGE FUNCTION
  void sendMessage() {
    if (controller.text.trim().isEmpty) return;

    setState(() {
      messages.add(
        Message(text: controller.text, isMe: true),
      );
    });

    controller.clear();
  }

  // 💬 CHAT BUBBLE
  Widget chatBubble(String text, bool isMe) {
    return Align(
      alignment:
      isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        constraints: const BoxConstraints(maxWidth: 260),
        decoration: BoxDecoration(
          color:
          isMe ? const Color(0xFF2F3E8F) : Colors.grey.shade200,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft:
            isMe ? const Radius.circular(18) : Radius.zero,
            bottomRight:
            isMe ? Radius.zero : const Radius.circular(18),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isMe ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ✅ APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading:
        const Icon(Icons.arrow_back, color: Colors.black),
        titleSpacing: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage:
              AssetImage("assets/doc1.png"),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: const [
                Text(
                  "Dr. Giovanni Bianchi",
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                Text(
                  "General Surgery",
                  style: TextStyle(
                      fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: IconButton(
              icon: const Icon(Icons.videocam_outlined, color: Colors.black),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>VideocallScreen()));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Video Call Clicked")),

                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(
              icon: const Icon(Icons.call_outlined, color: Colors.black),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>CallScreen()));

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Call Clicked")),
                );
              },
            ),
          ),
        ],
      ),// ✅ BODY
      body: Column(
        children: [
          // 📅 TODAY
          const SizedBox(height: 10),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text("Today"),
            ),
          ),

          const SizedBox(height: 10),

          // 💬 CHAT LIST
          Expanded(
            child: ListView.builder(
              padding:
              const EdgeInsets.symmetric(horizontal: 10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return chatBubble(
                    messages[index].text,
                    messages[index].isMe);
              },
            ),
          ),

          // ✍️ INPUT BAR
          Container(
            margin: const EdgeInsets.all(10),
            padding:
            const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Type here...",
                      border: InputBorder.none,
                    ),
                  ),
                ),

                // SEND BUTTON
                IconButton(
                  icon: const Icon(Icons.send,
                      color: Colors.indigo),
                  onPressed: sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}