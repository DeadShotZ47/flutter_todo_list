import 'package:flutter/material.dart';
import '../models/todo_model.dart';

class TodoItemTile extends StatefulWidget {
  final Todo todo;
  final ValueChanged<bool?> onToggle;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const TodoItemTile({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onDelete,
    required this.onTap,
  });

  @override
  State<TodoItemTile> createState() => _TodoItemTileState();
}

class _TodoItemTileState extends State<TodoItemTile> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _opacityAnimation;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(1.0, 0.0), // Slide to the right
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _opacityAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleToggle(bool? value) async {
    if (_isAnimating) return;

    setState(() {
      _isAnimating = true;
    });

    // Start animation
    await _controller.forward();
    
    // Call the original onToggle
    widget.onToggle(value);
    
    // Reset controller for next time (in case it's reused or when it appears in the other tab)
    if (mounted) {
      _controller.reset();
      setState(() {
        _isAnimating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _opacityAnimation,
        child: Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            onTap: widget.onTap,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: Checkbox(
              value: widget.todo.isDone,
              onChanged: _handleToggle,
              activeColor: const Color(0xFFB4E4FF), // Pastel Blue
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            ),
            title: Text(
              widget.todo.title,
              style: TextStyle(
                decoration: widget.todo.isDone ? TextDecoration.lineThrough : null,
                color: widget.todo.isDone ? Colors.grey : Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            subtitle: widget.todo.description.isNotEmpty
                ? Text(
                    widget.todo.description,
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  )
                : null,
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline, color: Color(0xFFFFB4B4)), // Pastel Red
              onPressed: widget.onDelete,
            ),
          ),
        ),
      ),
    );
  }
}
