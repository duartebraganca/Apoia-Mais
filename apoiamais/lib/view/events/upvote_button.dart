import 'package:flutter/material.dart';

class UpvoteButton extends StatefulWidget {
  final String eventId;
  final bool initialIsUpvoted;
  final Function(String eventId, bool isUpvoted) onToggle;

  const UpvoteButton({
    Key? key,
    required this.eventId,
    required this.initialIsUpvoted,
    required this.onToggle,
  }) : super(key: key);

  @override
  _UpvoteButtonState createState() => _UpvoteButtonState();
}

class _UpvoteButtonState extends State<UpvoteButton> {
  late bool isUpvoted;

  @override
  void initState() {
    super.initState();
    isUpvoted = widget.initialIsUpvoted;
  }

  void _handleToggle() {
    setState(() {
      isUpvoted = !isUpvoted;
    });

    // Notify the parent widget about the toggle
    widget.onToggle(widget.eventId, isUpvoted);
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        isUpvoted ? Icons.star : Icons.star_border,
        color: isUpvoted ? Colors.amber : Colors.grey,
      ),
      onPressed: _handleToggle,
    );
  }
}