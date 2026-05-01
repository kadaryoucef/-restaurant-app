import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';

class ChatScreen extends StatefulWidget {
  final String title;
  const ChatScreen({super.key, required this.title});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Map<String, dynamic>> _messages = [
    {'text': 'مرحباً، أنا في الطريق إليك الآن', 'isMe': false, 'time': '10:05 AM'},
    {'text': 'شكراً لك، هل يمكنك ترك الطلب عند الباب؟', 'isMe': true, 'time': '10:06 AM'},
    {'text': 'بالتأكيد، سأقوم بذلك وأرسل لك صورة فور وصولي', 'isMe': false, 'time': '10:07 AM'},
  ];

  final TextEditingController _controller = TextEditingController();

  void _sendMessage() {
    if (_controller.text.isEmpty) return;
    setState(() {
      _messages.add({
        'text': _controller.text,
        'isMe': true,
        'time': DateFormat('hh:mm a').format(DateTime.now()),
      });
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return _buildMessageBubble(msg);
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Map<String, dynamic> msg) {
    final isMe = msg['isMe'] as bool;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isMe ? AppColors.primary : AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16).copyWith(
                bottomRight: isMe ? const Radius.circular(0) : const Radius.circular(16),
                bottomLeft: !isMe ? const Radius.circular(0) : const Radius.circular(16),
              ),
            ),
            child: Text(
              msg['text'] as String,
              style: TextStyle(color: isMe ? Colors.white : AppColors.onBackground),
            ),
          ),
          const SizedBox(height: 4),
          Text(msg['time'] as String, style: const TextStyle(fontSize: 10, color: AppColors.secondary)),
        ],
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.send, color: AppColors.primary),
              onPressed: _sendMessage,
            ),
            Expanded(
              child: TextField(
                controller: _controller,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: 'إكتب رسالتك...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(100), borderSide: BorderSide.none),
                  fillColor: AppColors.surfaceContainerLow,
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
