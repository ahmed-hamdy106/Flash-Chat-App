import 'package:firebase_auth_platform_interface/src/auth_provider.dart' as firebase_auth_provider;
import 'package:flash_chat3/AuthProvider/AuthProvider.dart' as local_auth_provider;
import 'package:flash_chat3/Components/MessageBubble.dart';
import 'package:flash_chat3/Screens/LoginScreen/LoginScreen.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
class ChatScreen extends StatefulWidget {
  static const String routeName = "chat";

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _firestore = FirebaseFirestore.instance;
  final messageController = TextEditingController();
  bool isSending = false;

  @override
  Widget build(BuildContext context) {
    // Specify the AuthProvider from the local file with alias
    final authProvider = Provider.of<local_auth_provider.AuthProvider>(context);

    // Send message with async/await for better error handling
    Future<void> sendMessage() async {
      if (messageController.text.isNotEmpty) {
        setState(() {
          isSending = true; // Indicate that the message is being sent
        });
        try {
          await _firestore.collection('messages').add({
            'text': messageController.text,
            'sender': authProvider.user?.email,
            'timestamp': FieldValue.serverTimestamp(),
          });
          messageController.clear(); // Clear the input after sending
        } catch (e) {
          print('Error sending message: $e');
        } finally {
          setState(() {
            isSending = false; // Reset the sending state
          });
        }
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flash Chat'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authProvider.signOut();
              Navigator.pushReplacementNamed(context, LoginScreen.routeName);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: MessagesStream(
                firestore: _firestore,
                loggedInUser: authProvider.user,
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.lightBlueAccent, width: 2.0),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: InputDecoration(
                        hintText: 'Enter your message...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Colors.lightBlueAccent),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 20),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: isSending
                        ? const CircularProgressIndicator() // Show loading indicator when sending
                        : const Icon(Icons.send, color: Colors.lightBlueAccent),
                    onPressed: isSending ? null : sendMessage, // Disable button if sending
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

class MessagesStream extends StatelessWidget {
  final FirebaseFirestore firestore;
  final User? loggedInUser;

  const MessagesStream({
    Key? key,
    required this.firestore,
    required this.loggedInUser,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: firestore
          .collection('messages')
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(), // Show a loading indicator when no data
          );
        }

        final messages = snapshot.data!.docs;
        List<Widget> messageBubbles = [];

        for (var message in messages) {
          final messageText = message['text'];
          final messageSender = message['sender'];

          final currentUser = loggedInUser?.email;

          final messageBubble = MessageBubble(
            sender: messageSender,
            text: messageText,
            isMe: currentUser == messageSender, // Check if the message is from the current user
          );

          messageBubbles.add(messageBubble);
        }

        return ListView(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          reverse: true,
          children: messageBubbles,
        );
      },
    );
  }
}
