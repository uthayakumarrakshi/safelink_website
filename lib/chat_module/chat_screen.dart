import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:first_app/chat_module/message_text_field.dart';
import 'package:first_app/chat_module/singleMessage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../utils/constants.dart';

// class ChatScreen extends StatefulWidget {
//   final String currentUserId;
//   final String friendId;
//   final String friendName;

//   const ChatScreen({
//     super.key,
//     required this.currentUserId,
//     required this.friendId,
//     required this.friendName,
//   });

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   final ScrollController _scrollController = ScrollController();
//   String? myName;
//   String? userType;

//   @override
//   void initState() {
//     super.initState();
//     _fetchUserData();
//   }

//   Future<void> _fetchUserData() async {
//     try {
//       final doc = await FirebaseFirestore.instance
//           .collection('users')
//           .doc(widget.currentUserId)
//           .get();

//       if (doc.exists) {
//         setState(() {
//           myName = doc['name'];
//           userType = doc['type'];
//         });
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: 'Error loading user data');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.pink,
//         title: Text(widget.friendName),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: StreamBuilder<QuerySnapshot>(
//               stream: FirebaseFirestore.instance
//                   .collection('users')
//                   .doc(widget.currentUserId)
//                   .collection('messages')
//                   .doc(widget.friendId)
//                   .collection('chats')
//                   .orderBy('date', descending: true)
//                   .snapshots(),
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return progressIndicator(context);
//                 }

//                 if (snapshot.hasError) {
//                   return Center(child: Text('Error: ${snapshot.error}'));
//                 }

//                 if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//                   return Center(
//                     child: Text(
//                       userType == "parent" 
//                           ? "Start chatting with your child" 
//                           : "Start chatting with your parent",
//                       style: const TextStyle(fontSize: 18),
//                     ),
//                   );
//                 }

//                 WidgetsBinding.instance.addPostFrameCallback((_) {
//                   if (_scrollController.hasClients) {
//                     _scrollController.jumpTo(0);
//                   }
//                 });

//                 return ListView.builder(
//                   controller: _scrollController,
//                   reverse: true,
//                   itemCount: snapshot.data!.docs.length,
//                   itemBuilder: (context, index) {
//                     final message = snapshot.data!.docs[index];
//                     final isMe = message['senderId'] == widget.currentUserId;

//                     return Dismissible(
//                       key: Key(message.id),
//                       direction: DismissDirection.endToStart,
//                       onDismissed: (_) => _deleteMessage(message.id),
//                       background: Container(
//                         color: Colors.red,
//                         alignment: Alignment.centerRight,
//                         padding: const EdgeInsets.only(right: 20),
//                         child: const Icon(Icons.delete, color: Colors.white),
//                       ),
//                       child: SingleMessage(
//                         message: message['message'],
//                         date: message['date'],
//                         isMe: isMe,
//                         friendName: widget.friendName,
//                         myName: myName ?? 'Me',
//                         type: message['type'],
//                       ),
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//           MessageTextField(
//             currentId: widget.currentUserId,
//             friendId: widget.friendId,
//           ),
//         ],
//       ),
//     );
//   }

//   Future<void> _deleteMessage(String messageId) async {
//     try {
//       // Delete from current user's chat
//       await FirebaseFirestore.instance
//           .collection('users')
//           .doc(widget.currentUserId)
//           .collection('messages')
//           .doc(widget.friendId)
//           .collection('chats')
//           .doc(messageId)
//           .delete();

//       // Delete from friend's chat
//       await FirebaseFirestore.instance
//           .collection('users')
//           .doc(widget.friendId)
//           .collection('messages')
//           .doc(widget.currentUserId)
//           .collection('chats')
//           .doc(messageId)
//           .delete();

//       Fluttertoast.showToast(msg: 'Message deleted');
//     } catch (e) {
//       Fluttertoast.showToast(msg: 'Failed to delete message');
//     }
//   }
// }




class ChatScreen extends StatefulWidget {
  final String currentUserId;
  final String friendId;
  final String friendName;

  const ChatScreen(
      {super.key,
      required this.currentUserId,
      required this.friendId,
      required this.friendName});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  String? type;
  String? myname;

  getStatus() async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(widget.currentUserId)
        .get()
        .then((value) {
      setState(() {
        type = value.data()!['type'];

        myname = value.data()!['name'];
      });
    });
  }

  @override
  void initState() {
    getStatus();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.pink,
          title: Text(widget.friendName),
        ),
        body: Column(
          children: [
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(widget.currentUserId)
                    .collection('messages')
                    .doc(widget.friendId)
                    .collection('chats')
                    .orderBy('date', descending: false)
                    .snapshots(),
                builder: (BuildContext context,
                    AsyncSnapshot<QuerySnapshot> snapshot) {
                  if (snapshot.hasData) {
                    if (snapshot.data!.docs.length < 1) {
                      return Center(
                        child: Text(
                          type == "parent"
                              ? "TALK WITH CHILD"
                              : "TALK WITH PARENT",
                          style: TextStyle(fontSize: 30),
                        ),
                      );
                    }
                    return Container(
                      child: ListView.builder(
                        itemCount: snapshot.data!.docs.length,
                        itemBuilder: (BuildContext context, int index) {
                          bool isMe = snapshot.data!.docs[index]['senderId'] ==
                              widget.currentUserId;
                          final data = snapshot.data!.docs[index];
                          return Dismissible(
                            key: UniqueKey(),
                            onDismissed: (direction) async {
                              await FirebaseFirestore.instance
                                  .collection('users')
                                  .doc(widget.currentUserId)
                                  .collection('messages')
                                  .doc(widget.friendId)
                                  .collection('chats')
                                  .doc(data.id)
                                  .delete();
                              await FirebaseFirestore.instance
                                  .collection('users')
                                  .doc(widget.friendId)
                                  .collection('messages')
                                  .doc(widget.currentUserId)
                                  .collection('chats')
                                  .doc(data.id)
                                  .delete()
                                  .then((value) => Fluttertoast.showToast(
                                      msg: 'message deleted successfully'));
                            },
                            child: SingleMessage(
                              message: data['message'],
                              date: data['date'],
                              isMe: isMe,
                              friendName: widget.friendName,
                              myName: myname,
                              type: data['type'],
                            ),
                          );
                        },
                      ),
                    );
                  }
                  return progressIndicator(context);
                },
              ),
            ),
            MessageTextField(
              currentId: widget.currentUserId,
              friendId: widget.friendId,
            ),
          ],
        ));
  }
}



