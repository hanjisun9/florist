import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController(); //ngambil dan ngatur teks dari TextField

  final List<Map<String, dynamic>> messages = [
    {'isMe': false, //pesan dari lawan bicara
      'text': 'Hello! How can I assist you today?'},
    {
      'isMe': true, //pesan dari kanan
      'text': 'Hi, I’d like to order a frame for my friend’s birthday.',
    },
    {
      'isMe': false,
      'text':
          'Of course! Do you have any preferred theme or color for the frame?',
    },
    {'isMe': true, 'text': 'Yes, she really loves Lego-style frames.'},
    {'isMe': false, 'text': 'Perfect! We can prepare that for you right away.'},
  ];

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return; //trim utk ngapus spasi di awal dan akhir teks
    //isEmpty mengecek teks itu kosong pa ga

    setState(() {
      messages.add({'isMe': true, 'text': _controller.text.trim()});
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7EFFF),
        elevation: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/images/jaemin.jpeg'),
            ),
            const SizedBox(width: 12),
            const Text(
              "Na Jaemin",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                fontFamily: "Rubik",
              ),
            ),
          ],
        ),
      ),

      // === BODY CHAT ===
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(  
              padding: const EdgeInsets.all(16),
              itemCount: messages.length, //jumlah pesan yang akan ditampilkan
              itemBuilder: (context, index) { //menampilkan pesan satu per satu
                final msg = messages[index];
                final isMe = msg['isMe'];

                return Align(
                  alignment: isMe
                      ? Alignment.centerRight 
                      : Alignment.centerLeft,
                  child: Container( //berbentuk bubble
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 14,
                    ),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.7, //lebar bubble chat maks 70%
                    ),
                    decoration: BoxDecoration(
                      color: isMe
                          ? Colors.white
                          : const Color(0xFFA888B5).withOpacity(0.2),
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: isMe
                            ? const Radius.circular(16)
                            : Radius.zero,
                        bottomRight: isMe
                            ? Radius.zero
                            : const Radius.circular(16),
                      ),
                      border: isMe
                          ? Border.all(color: Colors.grey.shade300)
                          : null,
                    ),
                    child: Text(
                      msg['text'],
                      style: TextStyle(color: Colors.black87, fontSize: 15),
                    ),
                  ),
                );
              },
            ),
          ),

          // === INPUT PESAN ===
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: TextField(
                          controller: _controller,
                          decoration: const InputDecoration(
                            hintText: "Type your message...",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _sendMessage,
                    child: const CircleAvatar(
                      backgroundColor: Color(0xFFA888B5),
                      child: Icon(Icons.send, color: Colors.white),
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
}
