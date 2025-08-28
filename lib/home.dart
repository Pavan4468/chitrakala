import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat App',
      theme: ThemeData(
        primaryColor: const Color(0xFFF97316),
        scaffoldBackgroundColor: Colors.transparent,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black87),
          bodySmall: TextStyle(color: Colors.black54),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey[300],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          hintStyle: const TextStyle(color: Colors.black54),
        ),
      ),
      home: const ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Chatkatha',
          style: TextStyle(
            color: Color(0xFFF97316),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8.0),
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
             // border: Border.all(color: const Color(0xFFF97316), width: 1),
            ),
            child: Row(
              children: [
                const Icon(Icons.favorite, color: Color(0xFFF97316), size: 24),
                const SizedBox(width: 6),
                Text(
                  '160',
                  style: const TextStyle(
                    color: Color(0xFFF97316),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 16.0),
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              //border: Border.all(color: const Color(0xFFF97316), width: 1),
            ),
            child: Row(
              children: [
                const Icon(Icons.favorite, color: Colors.purple, size: 24),
                const SizedBox(width: 6),
                Text(
                  '10',
                  style: const TextStyle(
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
        elevation: 0,
      ),
      body: Container(
        color: const Color(0xFFF97316),
        child: Column(
          children: [
            // Tab-like Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: GestureDetector(
                onTap: () {
                  // Handle search tap
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.search, color: Colors.black),
                      SizedBox(width: 8),
                      Text(
                        'Search Chats',
                        style: TextStyle(color: Colors.black54, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Chat List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                children: [
                  ChatTile(
                    profileImage: 'https://randomuser.me/api/portraits/men/1.jpg',
                    userName: 'Alex Johnson',
                    message: 'Hey, I am going to reach in 5 minutes',
                    dotColor: Colors.black,
                    time: '2:30 PM',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const IndividualChatScreen(
                            userName: 'Alex Johnson',
                            profileImage: 'https://randomuser.me/api/portraits/men/1.jpg',
                          ),
                        ),
                      );
                    },
                  ),
                  ChatTile(
                    profileImage: 'https://randomuser.me/api/portraits/women/2.jpg',
                    userName: 'Sophia Lee',
                    message: 'On my way, see you soon!',
                    dotColor: Colors.green,
                    time: '2:28 PM',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const IndividualChatScreen(
                            userName: 'Sophia Lee',
                            profileImage: 'https://randomuser.me/api/portraits/women/2.jpg',
                          ),
                        ),
                      );
                    },
                  ),
                  ChatTile(
                    profileImage: 'https://randomuser.me/api/portraits/men/3.jpg',
                    userName: 'Michael Chen',
                    message: 'Can we meet at the cafe?',
                    dotColor: Colors.red,
                    time: '2:25 PM',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const IndividualChatScreen(
                            userName: 'Michael Chen',
                            profileImage: 'https://randomuser.me/api/portraits/men/3.jpg',
                          ),
                        ),
                      );
                    },
                  ),
                  ChatTile(
                    profileImage: 'https://randomuser.me/api/portraits/women/4.jpg',
                    userName: 'Emma Davis',
                    message: 'Got the tickets, ready?',
                    dotColor: Colors.black,
                    time: '2:20 PM',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const IndividualChatScreen(
                            userName: 'Emma Davis',
                            profileImage: 'https://randomuser.me/api/portraits/women/4.jpg',
                          ),
                        ),
                      );
                    },
                  ),
                  ChatTile(
                    profileImage: 'https://randomuser.me/api/portraits/men/5.jpg',
                    userName: 'James Wilson',
                    message: 'Let’s catch up later!',
                    dotColor: Colors.green,
                    time: '2:15 PM',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const IndividualChatScreen(
                            userName: 'James Wilson',
                            profileImage: 'https://randomuser.me/api/portraits/men/5.jpg',
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final String profileImage;
  final String userName;
  final String message;
  final Color dotColor;
  final String time;
  final VoidCallback onTap;

  const ChatTile({
    super.key,
    required this.profileImage,
    required this.userName,
    required this.message,
    required this.dotColor,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
        leading: CircleAvatar(
          radius: 28,
          backgroundImage: NetworkImage(profileImage),
        ),
        title: Text(
          userName,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
              margin: const EdgeInsets.only(right: 8),
            ),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.black54, fontSize: 14),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        trailing: Text(
          time,
          style: const TextStyle(color: Colors.black54, fontSize: 12),
        ),
        onTap: onTap,
      ),
    );
  }
}

class IndividualChatScreen extends StatefulWidget {
  final String userName;
  final String profileImage;

  const IndividualChatScreen({
    super.key,
    required this.userName,
    required this.profileImage,
  });

  @override
  State<IndividualChatScreen> createState() => _IndividualChatScreenState();
}

class _IndividualChatScreenState extends State<IndividualChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {'text': 'Hey, I am going to reach in 5 minutes', 'isSent': false, 'time': '2:30 PM', 'status': 'seen'},
    {'text': 'Awesome, see you soon!', 'isSent': true, 'time': '2:32 PM', 'status': 'seen'},
    {'text': 'On my way now!', 'isSent': false, 'time': '2:35 PM', 'status': 'delivered'},
    {'text': 'Great, I’m here already!', 'isSent': true, 'time': '2:37 PM', 'status': 'sent'},
  ];

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        _messages.add({
          'text': _messageController.text,
          'isSent': true,
          'time': DateTime.now().formatTime(),
          'status': 'sent',
        });
        _messageController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: SafeArea(
          child: Column(
            children: [
              // Chat Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                decoration: const BoxDecoration(
                  color: Color(0xFFF97316),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(widget.profileImage),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.userName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.call, color: Colors.white),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.videocam, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              // Banner Ad
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1529653762956-b0a27278529c?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fGklMjBwaG9uZXxlbnwwfHwwfHx8MA%3D%3D', // Replace with your ad image URL
                    width: double.infinity,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Chat Messages
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final message = _messages[index];
                    return ChatMessage(
                      text: message['text'],
                      isSent: message['isSent'],
                      time: message['time'],
                      status: message['status'],
                    );
                  },
                ),
              ),
              // Message Input
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                color: Colors.white,
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.camera_alt, color: Color(0xFFF97316)),
                      onPressed: () {},
                    ),
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        decoration: InputDecoration(
                          hintText: 'Message...',
                          filled: true,
                          fillColor: Colors.grey[200],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.send, color: Color(0xFFF97316)),
                      onPressed: _sendMessage,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChatMessage extends StatelessWidget {
  final String text;
  final bool isSent;
  final String time;
  final String status;

  const ChatMessage({
    super.key,
    required this.text,
    required this.isSent,
    required this.time,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4.0),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.7,
        ),
        decoration: BoxDecoration(
          color: isSent ? const Color(0xFFF97316) : Colors.grey[200],
          borderRadius: BorderRadius.circular(20).copyWith(
            topLeft: isSent ? const Radius.circular(20) : const Radius.circular(5),
            topRight: isSent ? const Radius.circular(5) : const Radius.circular(20),
          ),
        ),
        child: Column(
          crossAxisAlignment: isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: TextStyle(
                color: isSent ? Colors.white : Colors.black87,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    color: isSent ? Colors.white70 : Colors.black54,
                    fontSize: 12,
                  ),
                ),
                if (isSent) ...[
                  const SizedBox(width: 8),
                  _buildStatusIndicator(),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIndicator() {
    if (status == 'sent') {
      return Container(
        width: 8,
        height: 8,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
      );
    } else if (status == 'delivered') {
      return Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Color(0xFFF97316),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Color(0xFFF97316),
              shape: BoxShape.circle,
            ),
          ),
        ],
      );
    } else if (status == 'seen') {
      return Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Colors.yellow,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Colors.yellow,
              shape: BoxShape.circle,
            ),
          ),
        ],
      );
    }
    return const SizedBox.shrink();
  }
}

// Extension to format DateTime to time string
extension DateTimeExtension on DateTime {
  String formatTime() {
    final hour = this.hour % 12 == 0 ? 12 : this.hour % 12;
    final period = this.hour >= 12 ? 'PM' : 'AM';
    return '$hour:${minute.toString().padLeft(2, '0')} $period';
  }
}