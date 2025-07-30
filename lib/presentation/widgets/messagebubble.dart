import 'package:flutter/material.dart';

class Messagebubble extends StatefulWidget {
  final String message;
  final String sender;
  final String time;
  final bool isSender;
  final bool isRead;
  final bool isMine;
  final bool isGroup;
  final bool isMe;
  final bool isOnline;
  final bool isTyping;
  final bool isTyping2;

  const Messagebubble({
    super.key,
    this.message = 'fuckududeeee',
    this.sender = '',
    this.time = '12:00',
    this.isSender = false,
    this.isRead = false,
    this.isMine = false,
    this.isGroup = false,
    this.isMe = false,
    this.isOnline = false,
    this.isTyping = false,
    this.isTyping2 = false,
  });

  @override
  State<Messagebubble> createState() => _MessagebubbleState();
}

class _MessagebubbleState extends State<Messagebubble> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: widget.isMine
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      crossAxisAlignment: widget.isMine
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.all(10),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: widget.isMine
                ? Colors.blueGrey
                : const Color.fromARGB(255, 98, 172, 209),
            borderRadius: BorderRadius.circular(10),
          ),

          child: IntrinsicWidth(
            child: Column(
              mainAxisAlignment: widget.isMine
                  ? MainAxisAlignment.end
                  : MainAxisAlignment.start,
              crossAxisAlignment: widget.isMine
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.end,
              children: [
                Text(
                  widget.message,
                  style: TextStyle(
                    fontSize: 20,
                    color: const Color.fromARGB(255, 82, 7, 2),
                  ),
                ),
                Text(
                  widget.time,
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
